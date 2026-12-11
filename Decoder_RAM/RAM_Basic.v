    module RAM_Basic(
        input clk, rst, wr_enb, out_enb, cs,
        input [4:0] addr, //[2:0] bits for RAM internal location selection and [4:3] RAM CS bits
        inout [7:0] data
    );

        reg [7:0] mem[7:0];
        reg [7:0] temp_data;

        // Debug signals for waveform viewing
        wire [7:0] mem_0 = mem[0];
        wire [7:0] mem_1 = mem[1];
        wire [7:0] mem_2 = mem[2];
        wire [7:0] mem_3 = mem[3];
        wire [7:0] mem_4 = mem[4];
        wire [7:0] mem_5 = mem[5];
        wire [7:0] mem_6 = mem[6];
        wire [7:0] mem_7 = mem[7];

        always @(posedge clk) begin
            if(rst) begin
                for (integer  i = 0; i < 8 ; i  = i+1 ) begin
                    mem[i] <= 0;
                end
            end

            else if(wr_enb && cs) begin
                mem[addr[2:0]] <= data;
            end

            else if (!wr_enb && cs) begin
                temp_data <= mem[addr[2:0]];
            end
        end

        assign data = (!wr_enb && cs && out_enb ) ? temp_data : 8'bz;
    endmodule