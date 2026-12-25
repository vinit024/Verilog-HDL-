`timescale 1ns/1ps
module NAND_gate_tb;
reg a, b;
wire y;

NAND_gate uut (
    .a(a),
    .b(b),
    .y(y)
);

 initial begin

     $dumpfile("dump.vcd");
$dumpvars(0, NAND_gate_tb);

    $monitor("Time+%0t | a=%b | b=%b | y=%b",
         $time, a, b, y);

         a=0; b=0; #10;
         a=0; b=1; #10;
         a=1; b=0; #10;
         a=1; b=1; #10;

        $display("NAND GATE TEST COMPLETED");

        $finish;
 end
endmodule  