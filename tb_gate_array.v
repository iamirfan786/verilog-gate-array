`timescale 1ns/1ps
module tb_gate_array;
reg [3:0] in;
wire [3:0] out;

basic_gate_array uut(in, out);

initial begin
    $dumpfile("gate_array.vcd");
    $dumpvars(0, tb_gate_array);

    in = 4'b0000;
    #10 in = 4'b0001;
    #10 in = 4'b0011;
    #10 in = 4'b0101;
    #10 in = 4'b1111;
    #10 $finish;
end
endmodule
