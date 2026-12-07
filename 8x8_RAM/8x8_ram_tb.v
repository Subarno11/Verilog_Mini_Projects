module ram_8x8_tb (
);
    reg clk, rst, w_enb;
    reg [2:0] w_addr;
    reg [7:0] data_in;
    reg [2:0] rd_addr;

    wire [7:0] data_out;

    RAM_8x8 dut(clk, rst, w_enb, w_addr, data_in, rd_addr, data_out);

    initial begin
        {clk, rst, w_enb, w_addr, data_in, rd_addr} = 0;
    end

    // VCD waveform dump setup
    initial begin
        $dumpfile("ram_8x8.vcd");
        $dumpvars(0, ram_8x8_tb);
    end

    always #5 clk = ~clk;

    initial begin
        rst = 1;
        #10;
        rst = 0;
        w_enb = 1;
        w_addr = 3'b100;
        data_in = 5;
        #10;
        w_enb = 1;
        w_addr = 3'b101;
        data_in = 10;
        #10;

        w_enb = 0;
        rd_addr = 3'b100;
        #10;
        rd_addr = 3'b101;
        #10;
        $finish;    
    end

    initial begin
    $monitor("Time=%0t | rst=%b | w_enb=%b | w_addr=%d | data_in=%d | rd_addr=%d | data_out=%d",
              $time, rst, w_enb, w_addr, data_in, rd_addr, data_out);
    end
    
endmodule