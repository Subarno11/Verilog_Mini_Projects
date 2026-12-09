module FIFO_8x8 (
input clk, rst, wr_enb, rd_enb,
input [7:0] data_in,
output empty, full,
output reg [7:0] data_out
);
    reg [7:0] mem[7:0];
    reg [2:0] wr_ptr = 0;
    reg [2:0] rd_ptr = 0;

    always @(posedge clk or posedge rst) begin
        if(rst) begin
            for (integer i = 0; i < 8 ; i = i+1) begin
                mem[i] <= 0;
                wr_ptr <= 0;
                rd_ptr <= 0;
                data_out <= 0;
            end
        end

        if(wr_enb && full == 0) begin
            mem[wr_ptr] <= data_in;
            wr_ptr <= wr_ptr + 1'b1; 
        end

        if(rd_enb && empty == 0) begin
            data_out <= mem[rd_ptr];
            rd_ptr <= rd_ptr + 1'b1;
        end
    end

    assign full = ((wr_ptr + 1'b1 ) == rd_ptr) ? 1'b1 : 1'b0;
    assign empty = (wr_ptr == rd_ptr);

endmodule