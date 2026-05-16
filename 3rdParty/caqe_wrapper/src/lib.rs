use std::ffi::CStr;
use std::os::raw::{c_char, c_int};
use std::panic::{catch_unwind, AssertUnwindSafe};

use caqe::parse::qdimacs;
use caqe::{CaqeSolver, Solver, SolverOptions, SolverResult};

const CAQE_SAT: c_int = 10;
const CAQE_UNSAT: c_int = 20;
const CAQE_UNKNOWN: c_int = 30;

#[no_mangle]
pub extern "C" fn caqe_solve_qdimacs(input: *const c_char) -> c_int {
    let result = catch_unwind(AssertUnwindSafe(|| solve_qdimacs_impl(input)));

    match result {
        Ok(code) => code,
        Err(_) => CAQE_UNKNOWN,
    }
}

fn solve_qdimacs_impl(input: *const c_char) -> c_int {
    if input.is_null() {
        return CAQE_UNKNOWN;
    }

    let c_str = unsafe { CStr::from_ptr(input) };

    let qdimacs_str = match c_str.to_str() {
        Ok(s) => s,
        Err(_) => return CAQE_UNKNOWN,
    };

    let mut matrix = match qdimacs::parse(qdimacs_str) {
        Ok(m) => m,
        Err(_) => return CAQE_UNKNOWN,
    };

    if matrix.conflict() {
        return CAQE_UNSAT;
    }

    let options = SolverOptions::default();

    let mut solver = CaqeSolver::new_with_options(&mut matrix, options);
    let result = solver.solve();

    match result {
        SolverResult::Satisfiable => CAQE_SAT,
        SolverResult::Unsatisfiable => CAQE_UNSAT,
        SolverResult::Unknown => CAQE_UNKNOWN,
    }
}