#![no_main]

extern "C" {
    fn pchar(c: u8);
}

pub fn print_str(mut string: *const u8) {
    unsafe {
        while *string != 0 {
            pchar(*string);
            string = string.add(1);
        }
    }
}