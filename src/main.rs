#![no_std]
#![no_main]

mod pchar;

use core::panic::PanicInfo;
use pchar::print_str;

#[panic_handler]
fn panic(_info: &PanicInfo) -> ! {
    loop {}
}

#[no_mangle]
pub extern "C" fn main() -> i32 {
    let hello = b"Hello, world!\n\0";

    unsafe {
        print_str(hello.as_ptr());
    }

    0
}