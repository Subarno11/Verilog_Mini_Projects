module top_mod(
    input clk, rst, 
    input [7:0] data_in_top,
    output [7:0] data_out_top
);

    wire [7:0] data_out_temp;
    wire wr_enb, rd_enb;
    wire full ,empty;
    wire [7:0] data_out_fifo;

    mod_a mod1(clk, rst, data_in_top, wr_enb, data_out_temp);

    FIFO_8x8 fifo(clk, rst, wr_enb, rd_enb, data_out_temp, empty, full, data_out_fifo);

    mod_b mod2(clk, rst, data_out_fifo, rd_enb, data_out_top);
endmodule