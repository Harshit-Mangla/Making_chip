## How it works

This project implements a 1-bit combinational half adder. It takes two single-bit inputs (`ui_in[0]` and `ui_in[1]`) and computes the Sum (`ui_in[0] ^ ui_in[1]`) on `uo_out[0]` and the Carry (`ui_in[0] & ui_in[1]`) on `uo_out[1]`.

## How to test

Drive `ui_in[0]` and `ui_in[1]` through all four input combinations (`00`, `01`, `10`, `11`) and verify that `uo_out[0]` (Sum) and `uo_out[1]` (Carry) match the half-adder truth table.

## External hardware

None
