module state_machine(
    input clk_1Hz,
    input btn1, btn2, btn3, btn_ov_cv, reset,
    input [15:0] sw,              // not used, kept for compatibility
    output reg [3:0] vote_count,
    output reg [1:0] the_state,
    output reg [1:0] the_winner,
    output reg enable_leds
    );

    // =========================
    // State encoding
    // =========================
    parameter IDLE   = 2'b00;
    parameter OPEN   = 2'b01;
    parameter CLOSED = 2'b10;
    parameter RESULT = 2'b11;

    // =========================
    // Candidate vote counters
    // =========================
    reg [3:0] count1 = 0, count2 = 0, count3 = 0;

    // =========================
    // State machine
    // =========================
    always @(posedge clk_1Hz or posedge reset) begin
        if (reset) begin
            the_state   <= IDLE;
            count1      <= 0;
            count2      <= 0;
            count3      <= 0;
            vote_count  <= 0;
            enable_leds <= 0;
            the_winner  <= 2'b00;
        end
        else begin
            case (the_state)

                // =====================
                // IDLE state
                // =====================
                IDLE: begin
                    enable_leds <= 0;
                    vote_count  <= 0;
                    if (btn_ov_cv)      // open voting
                        the_state <= OPEN;
                end

                // =====================
                // OPEN state
                // =====================
                OPEN: begin
                    enable_leds <= 1;

                    // ✅ Only count if exactly one button pressed
                    if ((btn1 + btn2 + btn3) == 1) begin
                        if (btn1) count1 <= count1 + 1;
                        else if (btn2) count2 <= count2 + 1;
                        else if (btn3) count3 <= count3 + 1;
                    end

                    vote_count <= count1 + count2 + count3;

                    // close voting when button pressed again
                    if (btn_ov_cv)
                        the_state <= CLOSED;
                end

                // =====================
                // CLOSED state
                // =====================
                CLOSED: begin
                    enable_leds <= 0;

                    // Determine winner
                    if (count1 > count2 && count1 > count3)
                        the_winner <= 2'b01;
                    else if (count2 > count1 && count2 > count3)
                        the_winner <= 2'b10;
                    else if (count3 > count1 && count3 > count2)
                        the_winner <= 2'b11;
                    else
                        the_winner <= 2'b00; // tie or no votes

                    // Move to RESULT state for display
                    the_state <= RESULT;
                end

                // =====================
                // RESULT state
                // =====================
                RESULT: begin
                    vote_count <= count1 + count2 + count3; // display total votes
                    // Remain here until btn_ov_cv pressed to start new round
                    if (btn_ov_cv) begin
                        // reset counters for next voting session
                        count1 <= 0;
                        count2 <= 0;
                        count3 <= 0;
                        vote_count <= 0;
                        the_winner <= 2'b00;
                        the_state <= IDLE;
                    end
                end

            endcase
        end
    end

endmodule