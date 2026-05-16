#include <iostream>
#include <sstream>
#include <string>

#include "caqe_wrapper.h"

int main() {
    std::ostringstream qdimacs;

    // Formula:
    // exists x1 forall x2 . (x1 or x2) and (x1 or not x2)
    //
    // This QBF is true, because x1 = true satisfies both clauses
    // for every value of x2.

    qdimacs << "p cnf 2 2\n";
    qdimacs << "e 1 0\n";
    qdimacs << "a 2 0\n";
    qdimacs << "-1 2 0\n";
    qdimacs << "1 2 0\n";

    std::string qdimacs_string = qdimacs.str();

    int result = caqe_solve_qdimacs(qdimacs_string.c_str());

    if (result == CAQE_RESULT_SAT) {
        std::cout << "QBF is TRUE / SAT\n";
    } else if (result == CAQE_RESULT_UNSAT) {
        std::cout << "QBF is FALSE / UNSAT\n";
    } else {
        std::cout << "QBF result is UNKNOWN or an error occurred\n";
    }

    return 0;
}