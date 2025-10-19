module blinky(
	input clk,
	output reg led = 0 // initialisation
);
	always @(posedge clk) begin
		led <= ~led;
	end
endmodule
