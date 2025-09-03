module gate_cell(a, b, y);
input a, b;
output y;
nand n1(y, a, b);
endmodule

module basic_gate_array(in, out);
input [3:0] in;
output [3:0] out;
wire g1, g2, g3, g4;

gate_cell c1(in[0], in[1], g1);
gate_cell c2(in[2], in[3], g2);
gate_cell c3(g1, g2, g3);
gate_cell c4(g2, in[0], g4);

assign out[0] = g1;
assign out[1] = g2;
assign out[2] = g3;
assign out[3] = g4;
endmodule
