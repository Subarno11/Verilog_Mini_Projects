module HammingCode_Rx(
    input [6:0] data_in ,
    output reg [3:0] data_out,
    output reg [2:0] error_pos   // 0 = no error, 1..7 = 1-based bit position
);
    
    reg p1, p2, p3; //3 Parity Bits of the Rx
    reg d1, d2, d3, d4, d5, d6, d7;
    reg [2:0] parity_val;
    reg [6:0] corr_in;

    always @(*) begin
        {d7 , d6, d5, d4, d3 ,d2, d1} = data_in;

        p1 = d1 ^ d3 ^ d5 ^ d7;
        p2 = d2 ^ d3 ^ d6 ^ d7;
        p3 = d4 ^ d5 ^ d6 ^ d7;

        parity_val = {p3, p2, p1};
        error_pos = parity_val;
        
        corr_in = data_in;

        if(parity_val != 0)
            corr_in[parity_val - 1] = ~corr_in[parity_val - 1];
        
        data_out = {corr_in[6], corr_in[5], corr_in[4], corr_in[2]};
    end

endmodule