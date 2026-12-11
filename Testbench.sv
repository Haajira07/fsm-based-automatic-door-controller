
module autodoor_tb;

    // Testbench signals
    reg clk;
    reg reset;
    reg sensor;

    wire motor_open;
    wire motor_close;

    // DUT
    automatic_door_fsm dut (
        .clk(clk),
        .reset(reset),
        .sensor(sensor),
        .motor_open(motor_open),
        .motor_close(motor_close)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Test procedure
    initial begin

        clk = 0;
        reset = 1;
        sensor = 0;

        // Reset
        #10;
        reset = 0;

        // --------------------------------
        // Test 1: Door remains CLOSED
        // --------------------------------
        sensor = 0;
        #10;

        if (motor_open == 0 && motor_close == 0)
            $display("PASS: Door remains CLOSED");
        else
            $display("FAIL: CLOSED state");

        // --------------------------------
        // Test 2: Person detected
        // CLOSED -> OPENING
        // --------------------------------
        sensor = 1;
        #10;

        if (motor_open == 1 && motor_close == 0)
            $display("PASS: Door is OPENING");
        else
            $display("FAIL: OPENING state");

        // --------------------------------
        // Test 3: Door becomes OPEN
        // --------------------------------
        sensor = 1;
        #10;

        if (motor_open == 0 && motor_close == 0)
            $display("PASS: Door is OPEN");
        else
            $display("FAIL: OPEN state");

        // --------------------------------
        // Test 4: Person leaves
        // OPEN -> CLOSING
        // --------------------------------
        sensor = 0;
        #10;

        if (motor_open == 0 && motor_close == 1)
            $display("PASS: Door is CLOSING");
        else
            $display("FAIL: CLOSING state");

        // --------------------------------
        // Test 5: Door becomes CLOSED
        // --------------------------------
        sensor = 0;
        #10;

        if (motor_open == 0 && motor_close == 0)
            $display("PASS: Door is CLOSED");
        else
            $display("FAIL: CLOSED state");

        // --------------------------------
        // Test 6: Person detected while closing
        // CLOSING -> OPENING
        // --------------------------------
        sensor = 1;
        #10;

        if (motor_open == 1 && motor_close == 0)
            $display("PASS: Door reopens when sensor detects person");
        else
            $display("FAIL: Door did not reopen");

        $display("--------------------------------");
        $display("AutoDoor FSM Verification Complete");
        $display("--------------------------------");
      
        $finish;
      
    end
  

      initial begin
        $dumpfile("dump.vcd");
        $dumpvars;     
    end

  endmodule

