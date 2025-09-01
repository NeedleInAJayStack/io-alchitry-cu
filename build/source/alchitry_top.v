module alchitry_top (
	clk,
	rst_n,
	led,
	usb_rx,
	usb_tx
);
	input wire clk;
	input wire rst_n;
	output reg [7:0] led;
	input wire usb_rx;
	output reg usb_tx;
	reg rst;
	localparam _MP_STAGES_643614163 = 3'h4;
	reg M_reset_cond_in;
	wire M_reset_cond_out;
	reset_conditioner #(.STAGES(_MP_STAGES_643614163)) reset_cond(
		.clk(clk),
		.in(M_reset_cond_in),
		.out(M_reset_cond_out)
	);
	reg [7:0] D_data_d;
	reg [7:0] D_data_q = 0;
	localparam _MP_CLK_FREQ_899785360 = 27'h5f5e100;
	localparam _MP_BAUD_899785360 = 20'hf4240;
	reg M_rx_rx;
	wire [7:0] M_rx_data;
	wire M_rx_new_data;
	uart_rx #(
		.CLK_FREQ(_MP_CLK_FREQ_899785360),
		.BAUD(_MP_BAUD_899785360)
	) rx(
		.clk(clk),
		.rst(rst),
		.rx(M_rx_rx),
		.data(M_rx_data),
		.new_data(M_rx_new_data)
	);
	localparam _MP_CLK_FREQ_1079477928 = 27'h5f5e100;
	localparam _MP_BAUD_1079477928 = 20'hf4240;
	wire M_tx_tx;
	reg M_tx_block;
	wire M_tx_busy;
	reg [7:0] M_tx_data;
	reg M_tx_new_data;
	uart_tx #(
		.CLK_FREQ(_MP_CLK_FREQ_1079477928),
		.BAUD(_MP_BAUD_1079477928)
	) tx(
		.clk(clk),
		.rst(rst),
		.tx(M_tx_tx),
		.block(M_tx_block),
		.busy(M_tx_busy),
		.data(M_tx_data),
		.new_data(M_tx_new_data)
	);
	always @(*) begin
		D_data_d = D_data_q;
		M_reset_cond_in = ~rst_n;
		rst = M_reset_cond_out;
		led = 8'h00;
		M_rx_rx = usb_rx;
		usb_tx = M_tx_tx;
		M_tx_new_data = M_rx_new_data;
		M_tx_data = M_rx_data;
		M_tx_block = 1'h0;
		if (M_rx_new_data)
			D_data_d = M_rx_data;
		led = D_data_q;
	end
	always @(posedge clk) D_data_q <= D_data_d;
endmodule
