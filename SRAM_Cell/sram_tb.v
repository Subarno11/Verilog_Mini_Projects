module sram_tb();

    reg clk, rst_n, cs, wr_enb, oe;
    reg [7:0] addr;
    wire ready;
    wire [7:0] data;

    reg [7:0] data_in;

    assign data = (wr_enb && cs) ? data_in : 8'hz;

    SRAM_Cell dut(clk, rst_n, cs, wr_enb, oe, addr, ready, data);

    initial begin
        {clk,cs, wr_enb, oe, addr} = 0;
        rst_n = 1;
    end

    initial begin
        $dumpfile("sram.vcd");
        $dumpvars(0, sram_tb);
    end 

    always #5 clk = ~clk;

initial begin
    rst_n = 0;
    #10;
    rst_n = 1;

    // WRITE operation 1
    cs = 1;
    wr_enb = 1;
    oe = 0;
    addr = 2;
    data_in = 5;
    #30;

    // WRITE operation 2
    addr = 3;
    data_in = 10;
    #30;

    // READ operation 1
    wr_enb = 0;
    oe = 1;
    addr = 2;
    #30;
    $display("Address = %d, Data = %d, Ready = %b", addr, data, ready);

    // READ operation 2
    addr = 3;
    #30;
    $display("Address = %d, Data = %d, Ready = %b", addr, data, ready);

    cs = 0;
    oe = 0;

    $finish;
end

endmodule