# verilog-uart

Synthesizable, parameterized **UART Transmitter and Receiver (8N1)** IP core in Verilog-2001, verified with a self-checking loopback testbench using Icarus Verilog.

## Modules
- `rtl/uart_tx.v` — Parameterized 8N1 UART transmitter (`CLK_FREQ`, `BAUD_RATE`)
- `rtl/uart_rx.v` — Mid-bit sampling UART receiver with 2-FF input synchronizer
- `tb/tb_uart.v` — Self-checking loopback testbench

## Simulation (Icarus Verilog)

```bash
iverilog -g2012 -Wall -o sim.vvp rtl/uart_tx.v rtl/uart_rx.v tb/tb_uart.v
vvp sim.vvp
```

## License
MIT
