module mod_a(
    input clk, rst,
    input [7:0] data_in, 
    output reg wr_enb,   
    output reg [7:0] data_out 
);

    always @(posedge clk) begin
        if(rst) begin
            data_out <= 0;
            wr_enb <= 0;
        end

        else begin
            data_out <= data_in;
            wr_enb <= 1;
        end
    end
endmodule