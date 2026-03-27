`timescale 1ns/1ps
module tb_simple_neuron;

reg signed [7:0]x0,x1,w0,w1,bias;
wire signed [7:0]out;

reg clk,rst;

simple_neuron uut(.clk(clk),.rst(rst),.x0(x0),.x1(x1),.w0(w0),.w1(w1),.bias(bias),.out(out));
always #5 clk=~clk;

initial begin
	$dumpfile("sim/simple_neuron.vcd");
	$dumpvars(0,tb_simple_neuron);
	clk=0;rst=1;
	#10 rst = 0;

    // Case 1
    x0 = 2; x1 = 3;
    w0 = 1; w1 = 2;
    bias = 1;   // 2*1 + 3*2 + 1 = 9
    #10;

    // Case 2 (negative → ReLU = 0)
    x0 = -2; x1 = 1;
    w0 = 1; w1 = -3;
    bias = 0;   // -2 + (-3) = -5 → 0
    #10;

    // Case 3
    x0 = 4; x1 = 1;
    w0 = 2; w1 = 2;
    bias = -3;  // 8 + 2 - 3 = 7
    #10;

    $finish;
end

endmodule
