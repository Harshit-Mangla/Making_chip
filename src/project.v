/*
 * Copyright (c) 2024 Your Name
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_example (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // always 1 when the design is powered
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);

  // Half Adder Inputs:
  // ui_in[0] = Input A
  // ui_in[1] = Input B
  wire a = ui_in[0];
  wire b = ui_in[1];

  // Half Adder Logic:
  wire sum   = a ^ b;
  wire carry = a & b;

  // Map outputs to dedicated output pins:
  // uo_out[0] = Sum
  // uo_out[1] = Carry
  assign uo_out[0]   = sum;
  assign uo_out[1]   = carry;
  assign uo_out[7:2] = 6'b000000;

  // Tie unused bidirectional IOs to 0 (configured as inputs)
  assign uio_out = 8'b00000000;
  assign uio_oe  = 8'b00000000;

  // Suppress unused signal warnings during synthesis
  wire _unused = &{ena, clk, rst_n, ui_in[7:2], uio_in, 1'b0};

endmodule
