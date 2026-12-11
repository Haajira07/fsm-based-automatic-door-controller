
module automatic_door_fsm (
    input wire clk,
    input wire reset,
    input wire sensor,

    output reg motor_open,
    output reg motor_close
);

    // State declaration
    parameter CLOSED = 2'b00;
    parameter OPENING = 2'b01;
    parameter OPEN = 2'b10;
    parameter CLOSING = 2'b11;

    reg [1:0] current_state, next_state;

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= CLOSED;
        else
            current_state <= next_state;
    end

    // Next-state logic
    always @(*) begin
        case (current_state)

            CLOSED: begin
                if (sensor)
                    next_state = OPENING;
                else
                    next_state = CLOSED;
            end

            OPENING: begin
                next_state = OPEN;
            end

            OPEN: begin
                if (sensor)
                    next_state = OPEN;
                else
                    next_state = CLOSING;
            end

            CLOSING: begin
                if (sensor)
                    next_state = OPENING;
                else
                    next_state = CLOSED;
            end

            default:
                next_state = CLOSED;

        endcase
    end

    // Output logic
    always @(*) begin

        motor_open = 1'b0;
        motor_close = 1'b0;

        case (current_state)

            CLOSED: begin
                motor_open = 1'b0;
                motor_close = 1'b0;
            end

            OPENING: begin
                motor_open = 1'b1;
                motor_close = 1'b0;
            end

            OPEN: begin
                motor_open = 1'b0;
                motor_close = 1'b0;
            end

            CLOSING: begin
                motor_open = 1'b0;
                motor_close = 1'b1;
            end

        endcase
    end

endmodule




