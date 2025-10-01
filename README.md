# Pico SMP Demo

This project demonstrates using the symmetric multiprocessing (SMP) Ada runtime
(`light-tasking-rpi-pico-smp`)
to run tasks on both cores of the Raspberry Pi Pico (RP2040) to blink the LED
on the Pico.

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