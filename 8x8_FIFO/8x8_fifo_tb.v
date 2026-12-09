module fifo_8x8_tb();
    reg clk, rst;
    reg [7:0] data_in;
    wire [7:0] data_out;

    top_mod dut(clk, rst, data_in, data_out);

    initial begin
        {clk, rst, data_in} = 0;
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
        data_in = 5;
        #10;
        data_in = 10;
        #10;
        data_in = 15;
        #100;
        $finish; 
    end
endmodule