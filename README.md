# Pico SMP Demo

This project demonstrates using the
[light_tasking_rp2040](https://alire.ada.dev/crates/light_tasking_rp2040)
Ada runtime to run tasks on both cores of the Raspberry Pi Pico (RP2040) that
blinks the LED.

The demo consists of two tasks:
 * the first task on the first core periodically sends a request to the second
   task to toggle the LED state.
 * the second task on the second core manages and updates the LED state based
   on requests from the first task.

Inter-task communication occurs via a protected object to ensure thread-safety.

## Building

Building this project requires [Alire](https://alire.ada.dev/).

To build the project:
```sh
alr build
```

The ELF file will be generated in the `bin` directory.