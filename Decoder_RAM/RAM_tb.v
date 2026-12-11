module RAM_tb();

    reg clk, rst, wr_enb, out_enb;
    reg [4:0] addr;
    reg [7:0] data_temp;

    wire [7:0] data;

    reg cs0, cs1, cs2, cs3;

    reg [7:0] mem_expected [0:31];

    RAM_Basic ram0(clk, rst, wr_enb, out_enb, cs0, addr, data);
    RAM_Basic ram1(clk, rst, wr_enb, out_enb, cs1, addr, data);
    RAM_Basic ram2(clk, rst, wr_enb, out_enb, cs2, addr, data);
    RAM_Basic ram3(clk, rst, wr_enb, out_enb, cs3, addr, data);

    // Chip Select Logic:
    always @(*) begin
        case(addr[4:3])
            2'b00: begin
                cs0 = 1;
                cs1 = 0;
                cs2 = 0;
                cs3 = 0;
            end

            2'b01: begin
                cs0 = 0;
                cs1 = 1;
                cs2 = 0;
                cs3 = 0;
            end

            2'b10: begin
                cs0 = 0;
                cs1 = 0;
                cs2 = 1;
                cs3 = 0;
            end

            2'b11: begin
                cs0 = 0;
                cs1 = 0;
                cs2 = 0;
                cs3 = 1;
            end

            default: begin
                cs0 = 0;
                cs1 = 0;
                cs2 = 0;
                cs3 = 0;
            end
        endcase
    end

    initial begin
        {clk, rst, wr_enb, out_enb, addr, data_temp} = 0;
    end

    initial begin
        $dumpfile("RAM_decoder.vcd");
        $dumpvars(0, RAM_tb);
    end

    always #5 clk = ~clk;

    initial begin
        @(negedge clk) begin
            rst = 1;
        end

        @(negedge clk) begin
            rst = 0;
        end

        @(negedge clk) begin
            wr_enb = 1;
            addr = 5'b00000;
            data_temp = 15;
            mem_expected[0] = 15;
        end

        @(negedge clk) begin
            wr_enb = 1;
            addr = 5'b01001;
            data_temp = 5;
            mem_expected[9] = 5;
        end

        @(negedge clk) begin
            wr_enb = 0;
            addr = 5'b01001;
            out_enb = 1;

            @(posedge clk);
            #1;

            if(data !== mem_expected[9])
                $display("TEST FAILED: Expected=%0d, Actual=%0d",
                          mem_expected[9], data);
            else
                $display("TEST PASSED: Data=%0d", data);

            #20;
            $finish;
        end
    end

    assign data = (wr_enb) ? data_temp : 8'bz;

endmodule
