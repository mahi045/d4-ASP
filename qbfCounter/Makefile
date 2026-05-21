EXEC ?= counter

BUILD_DIR ?= build
SRC_DIRS ?= src

SRCS := $(shell find $(SRC_DIRS) -name *.cpp)
OBJS := $(SRCS:%=$(BUILD_DIR)/%.o)
DEPS := $(OBJS:.o=.d)

CPPFLAGS ?= -MMD -MP -fpermissive
# on Copernico:
# module load gcc gcc-runtime 
#LIBS := -Wl,-R../build/  ../build/libd4.a ../3rdParty/depqbf/libqdpll.a /hpc/groups/users-ai/local/lib/libboost_container.a  /hpc/groups/users-ai/local/lib/libboost_program_options.a -L/hpc/groups/users-ai/local/lib -L/hpc/apps/spack/opt/spack/linux-rocky9-zen4/gcc-11.3.1/gmp-6.2.1-hphd2vf3j2poaad6ryxh5df4ao5psuxw/lib  -lz /hpc/apps/spack/opt/spack/linux-rocky9-zen4/gcc-11.3.1/gmp-6.2.1-hphd2vf3j2poaad6ryxh5df4ao5psuxw/lib/libgmpxx.a /hpc/apps/spack/opt/spack/linux-rocky9-zen4/gcc-11.3.1/gmp-6.2.1-hphd2vf3j2poaad6ryxh5df4ao5psuxw/lib/libgmp.a 

#Originali
#LIBS := -Wl,-R../build/  ../build/libd4.a ../3rdParty/depqbf/libqdpll.a  -L/hpc/groups/users-ai/local/lib -L/hpc/apps/spack/opt/spack/linux-rocky9-zen4/gcc-11.3.1/gmp-6.2.1-hphd2vf3j2poaad6ryxh5df4ao5psuxw/lib  -lz /hpc/apps/spack/opt/spack/linux-rocky9-zen4/gcc-11.3.1/gmp-6.2.1-hphd2vf3j2poaad6ryxh5df4ao5psuxw/lib/libgmpxx.a /hpc/apps/spack/opt/spack/linux-rocky9-zen4/gcc-11.3.1/gmp-6.2.1-hphd2vf3j2poaad6ryxh5df4ao5psuxw/lib/libgmp.a 
#INCLUDES := -I../ -I/hpc/groups/users-ai/local/include -I/hpc/apps/spack/opt/spack/linux-rocky9-zen4/gcc-11.3.1/gmp-6.2.1-hphd2vf3j2poaad6ryxh5df4ao5psuxw/include

# new with boost support
# INCLUDES := -I../ -I/hpc/groups/users-ai/local/include -I/hpc/apps/spack/opt/spack/linux-rocky9-zen4/gcc-11.3.1/gmp-6.2.1-hphd2vf3j2poaad6ryxh5df4ao5psuxw/include -I/hpc/apps/spack-new/spack/opt/spack/linux-zen4/boost-1.88.0-6hkm7nmj23vzzdosfgzeoxo4rcor6gte/include
# LIBS := -Wl,-R../build/ -L/hpc/apps/spack-new/spack/opt/spack/linux-zen4/boost-1.88.0-6hkm7nmj23vzzdosfgzeoxo4rcor6gte/lib -lboost_program_options ../build/libd4.a ../3rdParty/depqbf/libqdpll.a -L/hpc/groups/users-ai/local/lib -L/hpc/apps/spack/opt/spack/linux-rocky9-zen4/gcc-11.3.1/gmp-6.2.1-hphd2vf3j2poaad6ryxh5df4ao5psuxw/lib -lz -pthread /hpc/apps/spack/opt/spack/linux-rocky9-zen4/gcc-11.3.1/gmp-6.2.1-hphd2vf3j2poaad6ryxh5df4ao5psuxw/lib/libgmpxx.a /hpc/apps/spack/opt/spack/linux-rocky9-zen4/gcc-11.3.1/gmp-6.2.1-hphd2vf3j2poaad6ryxh5df4ao5psuxw/lib/libgmp.a
INCLUDES := -I../ -I/hpc/groups/users-ai/local/include -I/hpc/apps/spack/opt/spack/linux-rocky9-zen4/gcc-11.3.1/gmp-6.2.1-hphd2vf3j2poaad6ryxh5df4ao5psuxw/include -I/hpc/apps/spack-new/spack/opt/spack/linux-zen4/boost-1.88.0-6hkm7nmj23vzzdosfgzeoxo4rcor6gte/include
LIBS := -Wl,-R../build/ /hpc/apps/spack-new/spack/opt/spack/linux-zen4/boost-1.88.0-6hkm7nmj23vzzdosfgzeoxo4rcor6gte/lib/libboost_program_options.a ../build/libd4.a ../3rdParty/depqbf/libqdpll.a -L/hpc/groups/users-ai/local/lib -lz -pthread /hpc/apps/spack/opt/spack/linux-rocky9-zen4/gcc-11.3.1/gmp-6.2.1-hphd2vf3j2poaad6ryxh5df4ao5psuxw/lib/libgmpxx.a /hpc/apps/spack/opt/spack/linux-rocky9-zen4/gcc-11.3.1/gmp-6.2.1-hphd2vf3j2poaad6ryxh5df4ao5psuxw/lib/libgmp.a

s: $(BUILD_DIR)/$(EXEC)
p: $(BUILD_DIR)/$(EXEC)_profile
d: $(BUILD_DIR)/$(EXEC)_debug
rs: $(BUILD_DIR)/$(EXEC)_static

$(BUILD_DIR)/$(EXEC): CFLAGS += -O3
$(BUILD_DIR)/$(EXEC)_profile: CFLAGS += -O2 -pg
$(BUILD_DIR)/$(EXEC)_debug: CFLAGS += -O2 -g
$(BUILD_DIR)/$(EXEC)_static: CFLAGS += -O3 -DNDEBUG

$(BUILD_DIR)/$(EXEC):	LDFLAGS += 
$(BUILD_DIR)/$(EXEC)_profile:	LDFLAGS += -pg
$(BUILD_DIR)/$(EXEC)_debug:	LDFLAGS += -g
$(BUILD_DIR)/$(EXEC)_static:	LDFLAGS += -static


$(BUILD_DIR)/$(EXEC) $(BUILD_DIR)/$(EXEC)_profile $(BUILD_DIR)/$(EXEC)_debug $(BUILD_DIR)/$(EXEC)_static: $(OBJS) ../build/libd4.a
	@echo Linking: "$@ ( $(foreach f,$^,$(subst $(BUILD_DIR)/$(SRC_DIRS),,$f)) )"	
	$(CXX) $(OBJS) -o $@ $(LDFLAGS) $(INCLUDES) $(LIBS)
	
$(BUILD_DIR)/%.cpp.o: %.cpp
	@echo Compiling: $<
	@$(MKDIR_P) $(dir $@)
	$(CXX) $(CPPFLAGS) $(CFLAGS) -c $< -o $@ $(INCLUDES)


.PHONY: clean 

clean:
	$(RM) -r $(BUILD_DIR)

-include $(DEPS)

MKDIR_P ?= mkdir -p
