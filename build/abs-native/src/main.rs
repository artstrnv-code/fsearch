#![allow(bad_asm_style)]

use std::{arch::global_asm, ffi::c_void, process};

use apl_native_runtime::NativeContext;

global_asm!(include_str!("../program.s"));

extern "C" {
    fn apl_program_entry(context: *mut c_void) -> i32;
}

fn main() {
    let mut context = NativeContext::from_process().unwrap_or_else(|error| {
        eprintln!("APL input error: {error}");
        process::exit(1);
    });
    let status = unsafe { apl_program_entry((&mut context as *mut NativeContext).cast()) };
    process::exit(status);
}
