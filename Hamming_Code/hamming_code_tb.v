module hamming_code_tb();

    reg [3:0] data_in_tx;
    wire [6:0] data_out_tx;
    reg [6:0] channel_out; // Tx -> Channel -> Rx 
    wire [3:0] data_out_rx;
    wire [2:0] error_pos;
    HammingCode_Tx tx(data_in_tx, data_out_tx);
    HammingCode_Rx rx(channel_out, data_out_rx, error_pos);

    initial begin
        data_in_tx = 0;
    end

    initial begin
        $dumpfile("hamming_code.vcd");
        $dumpvars(0, hamming_code_tb);
    end

    initial begin
        //Clean Channel (No Error)
        data_in_tx = 4'b1101;
        #1;
        channel_out = data_out_tx;
        #1;
        $display("I/P data = %b | Tx Output = %b | Channel Output = %b | Error Pos = %b | Rx Output = %b", data_in_tx, data_out_tx, channel_out, error_pos, data_out_rx);
        #1;

        data_in_tx = 4'b1101;
        #1;
        channel_out = data_out_tx ^ (1<<5); //Flipping the 6th Bit position(from LSB) to generate error
        #1;
        $display("I/P data = %b | Tx Output = %b | Channel Output = %b | Error Pos = %b | Rx Output = %b", data_in_tx, data_out_tx, channel_out, error_pos, data_out_rx);
        #1;
        $finish;
    end
endmodule