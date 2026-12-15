module Elevator_Controller (
    input clk, rst,
    input [3:0] floor_req,
    input emergency_stop,
    output reg move_up, move_down, motor_stop,
    output reg [1:0] current_floor
);

    

    parameter idle =  2'b00;
    parameter move_up_state = 2'b01;
    parameter move_down_state = 2'b10;
    parameter emergency_state = 2'b11;

    reg [1:0] ps, ns;
    reg [1:0] target_floor;

    //reg [3:0] timer;
    //reg floor_trns_done = 0;

    //Priority Logic 
    always @(*) begin
        target_floor = current_floor;

        if(floor_req[0])
            target_floor = 2'b00;
        else if(floor_req[1])
            target_floor = 2'b01;
        else if(floor_req[2])
            target_floor = 2'b10;
        else if(floor_req[3])
            target_floor = 2'b11;
    end

    //PS logic 
    always @(posedge clk) begin
        if(rst)
            ps <= idle;
        else
            ps <= ns;
    end

    //Lift Movement Logic
    always @(posedge clk) begin
        if(rst)
            current_floor <= 2'b00;
        
        else if(ps == move_up_state && target_floor > current_floor) begin
            current_floor <= current_floor + 1'b1;
        end
        else if(ps == move_down_state && target_floor < current_floor)
            current_floor <= current_floor - 1'b1;

        else if(ps == emergency_state)
            current_floor <= current_floor; 
    end

    //Movement Timer
    // always @(posedge clk) begin
    //     floor_trns_done = 0;
    //     if(rst)
    //         timer <= 0;
    //     else if(ps == move_up_state || ps == move_down_state) begin
    //         timer <= timer + 1'b1;
    //         if(timer == 9) begin
    //             timer <= 0;
    //             floor_trns_done <= 1'b1;
    //         end

    //     end

    //     else 
    //         timer <= 0;
    // end

    //NS logic 
    always @(*) begin
        ns = ps;
        if(emergency_stop)
            ns = emergency_state;
        
        else begin
                case (ps)
                idle : begin
                    if(target_floor > current_floor)
                        ns = move_up_state;
                    else if(target_floor < current_floor)
                        ns = move_down_state;
                end

                move_up_state : begin
                    if(target_floor == current_floor)
                        ns = idle;
                    else 
                        ns = move_up_state; 
                end

                move_down_state : begin
                    if(target_floor == current_floor)
                        ns = idle;
                    else
                        ns = move_down_state; 
                end 

                emergency_state : begin
                    if(!emergency_stop)
                        ns = idle;
                    else 
                        ns = emergency_state; 
                end
                default: ns = idle;

            endcase
        end

    end

    //Output Logic 
    always @(*) begin
        move_up = 1'b0;
        move_down = 1'b0;
        motor_stop = 1'b0;

        case (ps)
            move_up_state : move_up = 1'b1;
            move_down_state : move_down = 1'b1;
            idle : motor_stop = 1'b1;
            emergency_state : motor_stop = 1'b1;
        endcase
    end
endmodule