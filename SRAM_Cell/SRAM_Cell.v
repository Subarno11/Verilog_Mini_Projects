module SRAM_Cell (
    input clk, rst_n, cs, wr_enb, oe,
    input [7:0] addr,
    output reg ready,
    inout [7:0] data 
);

    reg [7:0] mem[0:255]; //256 Locations each having 8 bits of data space
    integer i;
    //FSM states 
    parameter idle = 2'b00;
    parameter read = 2'b01;
    parameter write = 2'b10;
    parameter done = 2'b11;

    reg [1:0] ps, ns;

    reg [7:0] data_out;
    reg out_enb;

    assign data = out_enb ? data_out : 8'hz;
    //PS logic :
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            ps <= idle;
        end

        else begin
            ps <= ns;
        end
    end

    //NS Logic
    always @(*) begin
        ns = idle;

        case (ps)
            idle : begin
                if(cs && wr_enb && !oe) begin
                    ns = write;
                end
                else if(cs && !wr_enb && oe) begin
                    ns = read;
                end
                else 
                    ns = idle;
            end 

            read : ns = done;

            write : ns = done;

            done : ns = idle;
            default: ns = idle; 
        endcase
    end

    //Output Logic
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            data_out <= 0;
            out_enb <= 0;
            ready <= 0;
        end

        else begin
            case (ps)
                idle : begin
                    out_enb <= 0;
                    ready <= 0;
                end

                read : begin
                    out_enb <= 1;
                    ready <= 0;
                    data_out <= mem[addr]; 
                end

                write : begin
                    out_enb <= 0;
                    ready <= 0;
                    mem[addr] <= data;
                end

                done : begin
                    out_enb <= out_enb;
                    ready <= 1;
                end 
            endcase
        end
    end
endmodule