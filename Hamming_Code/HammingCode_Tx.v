module HammingCode_Tx (
    input      [3:0] data_in,
    output reg [6:0] data_out
);
    reg p1, p2, p3;
    reg d1, d2, d3, d4;

    always @(*) begin
        {d4, d3, d2, d1} = data_in;

        p1 = d1 ^ d2 ^ d4;
        p2 = d1 ^ d3 ^ d4;
        p3 = d2 ^ d3 ^ d4;

        data_out = {d4, d3, d2, p3, d1, p2, p1};
    end
endmodule