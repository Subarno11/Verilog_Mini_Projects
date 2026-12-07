module RAM_8x8(
    input clk, rst, w_enb,
    input [2:0] w_addr,
    input [7:0] data_in,
    input [2:0] rd_addr,
    output reg [7:0] data_out
);

    // Creating internal Memory Array
    reg [7:0] mem [7:0];

    // Write and Read Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for(integer i = 0; i < 8; i = i+1) begin
                mem[i] <= 0;
            end
        end

        else begin
            // Write Logic
            if (w_enb) begin
                mem[w_addr] <= data_in;
            end

            // Read Logic
            else begin
                data_out <= mem[rd_addr];
            end
        end
    end

endmodule