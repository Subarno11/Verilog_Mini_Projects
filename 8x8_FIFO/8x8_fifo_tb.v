module fifo_8x8_tb();
    reg clk, rst, wr_enb, rd_enb;
    reg [7:0] data_in;
    wire full, empty;
    wire [7:0] data_out;

    FIFO_8x8 dut(clk, rst, wr_enb, rd_enb, data_in, empty, full, data_out);

    initial begin
        {clk, rst, wr_enb, rd_enb, data_in} = 0;
    end

    always #5 clk = ~clk;

    initial begin
        $dumpfile("fifo_8x8.vcd");
        $dumpvars(0, fifo_8x8_tb);
    end

    initial begin
        rst = 1;
        #10;
        rst = 0;
        wr_enb = 1;
        data_in = 5;
        #10;
        wr_enb = 1;
        data_in = 10;
        #10;
        wr_enb = 0;
        #10;
        rd_enb = 1;
        #10;
        $finish; 
    end
endmodule