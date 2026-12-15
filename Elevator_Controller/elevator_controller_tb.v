module elevator_controller_tb();

    reg clk, rst;
    reg [3:0] floor_req;
    reg emergency_stop;
    wire move_up, move_down, motor_stop;
    wire [1:0] current_floor;

    Elevator_Controller dut (
        .clk(clk),
        .rst(rst),
        .floor_req(floor_req),
        .emergency_stop(emergency_stop),
        .move_up(move_up),
        .move_down(move_down),
        .motor_stop(motor_stop),
        .current_floor(current_floor)
    );

    initial begin
        $dumpfile("elevator_controller.vcd");
        $dumpvars(0, elevator_controller_tb);
    end

    initial begin
        clk = 0;
        rst = 1;
        floor_req = 4'b0000;
        emergency_stop = 0;
    end

    always #5 clk = ~clk; // 10 ns clock period

    initial begin
        // Assert reset for 2 clock cycles
        #12;
        rst = 0;

        // Request Floor 2 from Floor 0 (needs ~2 clock cycles to reach 2)
        #8;
        floor_req = 4'b0100;
        #30;
        floor_req = 4'b0000;

        // Request Ground Floor (0) from Floor 2
        #20;
        floor_req = 4'b0001;
        #30;
        floor_req = 4'b0000;

        // Multiple requests: Floor 1 and Floor 3 (Floor 1 has higher priority)
        #20;
        floor_req = 4'b1010;
        #30;
        floor_req = 4'b0000;

        // Trigger emergency stop while requesting Floor 3
        #20;
        floor_req = 4'b1000;
        #10;
        emergency_stop = 1;
        #20;
        emergency_stop = 0;
        #40;
        floor_req = 4'b0000;

        #30;
        $finish;
    end

    initial begin
        $monitor("t=%0t rst=%b emg=%b req=%b | ps=%b floor=%d | up=%b dn=%b stop=%b",
                 $time, rst, emergency_stop, floor_req, dut.ps, current_floor,
                 move_up, move_down, motor_stop);
    end

endmodule