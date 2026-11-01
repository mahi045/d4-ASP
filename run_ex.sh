python d4_ASP.py -c mc -i preferred.Small-result-b2.apx # correct res=2
python d4_ASP.py -c mc -i stratcomp.stratcomp-250.a.out #16005373
python d4_ASP.py -c mc -i qbf.qbf_init1.out # 32716
python d4_ASP.py -c mc -i qbf.qbf_init9.out # 8346882
python d4_ASP.py -c mc -i Snf1_pathway.bnet.lp # 10096027719780900754667077632
python d4_ASP.py -c mc -i ex1.lp # 1
python d4_ASP.py -c mc -i ex1pc_parsed.lp # 10
python d4_ASP.py -c mc -i example_qbf2.lp # 0
python d4_ASP.py -c mc -i ex1pc_lo_test.lp # 4 
python d4_ASP.py -c mc -i ex1pc_lo_test.lp -e ganak # 4
python d4_ASP.py -i t3_188.phen-3.pert-50.mts_.lp -c pmc
python d4_ASP.py -i t3_109.phen-3.pert-50.mts.lp -c pmc # 4.0
python d4_ASP.py -i t3_109.phen-3.pert-50.mts.lp -c pmc -e ganak # 4.0
python d4_ASP.py -i ex1pc_parsed_project.lp -c pmc # 2
python d4_ASP.py -i ex1pc_parsed_project.lp -c pmc -e ganak # 2

python d4_ASP.py -i ex1pc_parsed_project_all.lp -c pmc # 5
python d4_ASP.py -i ex1pc.lp -q "q0" # up(q0)=0.88 lp(q0)=0.4
python d4_ASP.py -i ex1pc.lp -q "q0" -incons # up(q0)=0.88 lp(q0)=0.4
python d4_ASP.py -i ex1pc.lp -q "q0" -e ganak # up(q0)=0.88 lp(q0)=0.4
python d4_ASP.py -i ex1pc.lp -q "q0" -e ganak -incons # up(q0)=0.88 lp(q0)=0.4
python d4_ASP.py -i ex1pc.lp -q "q0" -l # 0.4
python d4_ASP.py -i ex1pc.lp -q "q0" -l -incons # 0.4 
python d4_ASP.py -i ex1pc.lp -q "q0" -u # 0.88
python d4_ASP.py -i ex1pc.lp -q "q0" -l -e ganak # 0.4
python d4_ASP.py -i ex1pc.lp -q "q0" -l -e ganak -incons # 0.4
python d4_ASP.py -i ex1pc.lp -q "q0" -u -e ganak # 0.88
python d4_ASP.py -i t3_007.phen-3.pert-50.mts.lp_pmc.lp -c pmc # 9
python d4_ASP.py -i t3_029.phen-3.pert-50.mts.lp_pmc.lp -c pmc # 729
python d4_ASP.py -i t3_029.phen-3.pert-50.mts.lp_pmc.lp -c pmc -e ganak # 729
d4 qcnf_t3_029.phen-3.pert-50.mts_pc.lp.qcnf -mc -fpv=qcnf_t3_029.phen-3.pert-50.mts_pc.lp.qcnf.d4.projection
d4 -fpv=qcnf_t3_029.phen-3.pert-50.mts_pc.lp.qcnf.d4.projection qcnf_t3_029.phen-3.pert-50.mts_pc.lp.qcnf -mc 
d4 -fpv=qcnf_t3_029.phen-3.pert-50.mts_pc.lp.qcnf.d4.projection temp.qcnf -mc 
