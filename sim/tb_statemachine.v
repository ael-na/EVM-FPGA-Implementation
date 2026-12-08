
`timescale 1ns / 1ps

module tb_state_machine;

    reg clk_1Hz;
    reg btn1, btn2, btn3;
    reg btn_ov_cv;
    reg reset;
    reg [15:0] sw;

    wire [3:0] vote_count;
    wire [1:0] the_state;
    wire [1:0] the_winner;
    wire enable_leds;

    // Instantiate the FSM
    state_machine uut (
        .clk_1Hz(clk_1Hz),
        .btn1(btn1),
        .btn2(btn2),
        .btn3(btn3),
        .btn_ov_cv(btn_ov_cv),
        .reset(reset),
        .sw(sw),
        .vote_count(vote_count),
        .the_state(the_state),
        .the_winner(the_winner),
        .enable_leds(enable_leds)
    );

    // Simulation clock
    initial clk_1Hz = 0;
    always #5 clk_1Hz = ~clk_1Hz;

    // Apply one voting button press
    task cast_vote;
        input integer candidate;
        begin
            @(negedge clk_1Hz);

            case (candidate)
                1: btn1 = 1;
                2: btn2 = 1;
                3: btn3 = 1;
            endcase

            @(negedge clk_1Hz);

            btn1 = 0;
            btn2 = 0;
            btn3 = 0;
        end
    endtask

    // Open or close voting
    task toggle_voting;
        begin
            @(negedge clk_1Hz);
            btn_ov_cv = 1;

            @(negedge clk_1Hz);
            btn_ov_cv = 0;
        end
    endtask

    initial begin

        // Initialize inputs
        btn1 = 0;
        btn2 = 0;
        btn3 = 0;
        btn_ov_cv = 0;
        reset = 0;
        sw = 0;

        // Reset the system
        #2 reset = 1;
        #10 reset = 0;

        $display("System Reset Completed");

        // Open voting
        toggle_voting;
        #1;
        $display("Voting Opened. State = %b", the_state);

        // Test simultaneous button presses
        @(negedge clk_1Hz);
        btn1 = 1;
        btn2 = 1;
        btn3 = 1;

        @(negedge clk_1Hz);
        btn1 = 0;
        btn2 = 0;
        btn3 = 0;

        // Cast votes: Candidate 1 gets 2 votes
        cast_vote(1);
        cast_vote(1);
        cast_vote(2);

        @(posedge clk_1Hz);
        #1;

        $display("Candidate 1 Votes = %d", uut.count1);
        $display("Candidate 2 Votes = %d", uut.count2);
        $display("Candidate 3 Votes = %d", uut.count3);
        $display("Total Votes = %d", vote_count);

        toggle_voting;
        #1;
        $display("Voting Closed. State = %b", the_state);

        @(posedge clk_1Hz);
        #1;

        $display("Winner Code = %b", the_winner);
        $display("Final Total Votes = %d", vote_count);
      
        if (uut.count1 == 2 &&
            uut.count2 == 1 &&
            uut.count3 == 0 &&
            the_winner == 2'b01)
            $display("TEST PASSED: Candidate 1 wins!");
        else
            $display("TEST FAILED!");

        #20;
        $finish;

    end

endmodule
