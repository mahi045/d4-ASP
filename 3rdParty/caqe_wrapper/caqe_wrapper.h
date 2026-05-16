#ifndef CAQE_WRAPPER_H
#define CAQE_WRAPPER_H

#ifdef __cplusplus
extern "C" {
#endif

#define CAQE_RESULT_SAT 10
#define CAQE_RESULT_UNSAT 20
#define CAQE_RESULT_UNKNOWN 30

int caqe_solve_qdimacs(const char* qdimacs);

#ifdef __cplusplus
}
#endif

#endif