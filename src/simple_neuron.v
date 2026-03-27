module simple_neuron #(parameter DATAWIDTH=8)(
	input clk,rst,
	input signed [DATAWIDTH-1:0]x0,x1,
	input signed [DATAWIDTH-1:0]w0,w1,
	input signed [DATAWIDTH-1:0]bias,
	output reg signed [DATAWIDTH-1:0]out);
reg signed[2*DATAWIDTH-1:0]sum;
always @(posedge clk)begin
	if(rst)begin
		sum<=0;
		out<=0;
	end else begin
		sum<=(x0*w0)+(x1*w1)+bias;
	//Relu activation
	if(sum<0)
		out<=0;
	else
		out<=sum[DATAWIDTH-1:0];
	end
end
endmodule
	
