`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/20/2026 01:52:04 PM
// Design Name: 
// Module Name: design_1_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module design_1_tb;
    reg [7:0] A, B;
    wire [8:0] S;
    adder_ip dut (.A(A), .B(B), .S(S));
    initial begin
        $dumpfile("design_1_tb.vcd");
        $dumpvars(0, design_1_tb);
    end
    initial begin
 A = 0; B = 0;
 #10;
 A = 8'd5; B = 8'd7; #10;
 A = 8'd100; B = 8'd28; #10;
 A = 8'd255; B = 8'd255; #10;
 repeat (10) begin
 A = $urandom_range(0,255);
 B = $urandom_range(0,255);
 #10;
 end
 #50 $finish;
 end
 // Optional live print
 initial $monitor("t=%0t ns A=%0d B=%0d S=%0d", $time, A, B, S);
endmodule
