//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
//Date        : Fri Nov 20 14:50:22 2026
//Host        : FSC45AB1E5C7EA running 64-bit major release  (build 9200)
//Command     : generate_target design_1_wrapper.bd
//Design      : design_1_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module design_1_wrapper
   (A,
    B,
    S);
  input [7:0]A;
  input [7:0]B;
  output [8:0]S;

  wire [7:0]A;
  wire [7:0]B;
  wire [8:0]S;

  design_1 design_1_i
       (.A(A),
        .B(B),
        .S(S));
endmodule

`timescale 1ns / 1ps
module adder_ip(
    input  [7:0] A,
    input  [7:0] B,
    output [8:0] S
    );

    design_1_wrapper u_adder (
        .A (A),
        .B (B),
        .S (S)
    );

endmodule
