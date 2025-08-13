module safecrackcustom_fsm(input  logic       clk,
		       input  logic       rst,
		       input  logic [3:0] btn,
		       output logic       mistake_1,
		       output logic       mistake_2,
		       output logic       mistake_3,
		       output logic       correct_1,
		       output logic       correct_2,
		       output logic       correct_3,
		       output logic	  time_out);
    typedef enum logic [16:0] {
        D0 = 17'b00000000000000001,
        D1 = 17'b00000000000000010,
        D2 = 17'b00000000000000100,
        S0 = 17'b00000000000001000,
        S01 = 17'b00000000000010000,
        S02 = 17'b00000000000100000,
        S03 = 17'b00000000001000000,
        S1 = 17'b00000000010000000,
        S11 = 17'b00000000100000000,
        S12 = 17'b00000001000000000,
        S13 = 17'b00000010000000000,
        S2 = 17'b00000100000000000,
        S21 = 17'b00001000000000000,
        S22 = 17'b00010000000000000,
        S23 = 17'b00100000000000000,
        S3 = 17'b01000000000000000,
        TO = 17'b10000000000000000
        
    } State;
	
    State currentState, nextState;

    logic [3:0] passcode[2:0];

    integer counter;

    always_ff @(posedge clk) begin
        if (rst) begin
            currentState <= D0;
				end
        else begin
				currentState <= nextState;
				case (currentState)
					D0: passcode[0] <= btn;
					D1: passcode[1] <= btn;
					D2: passcode[2] <= btn;
				endcase
        end
    end
	
	always_ff @(posedge clk) begin
        counter = (currentState != nextState) ? 0 : counter + 1;
		  if (rst) begin
		  counter = 0;
		  end
    end
	
	 
    always_comb begin
        nextState = D0;
        case (currentState)
            D0:    nextState = (passcode[0] != 4'b1111) ? D1 : D0;
						 
			
            D1: if (counter > 50000000) begin
					nextState = (passcode[1] != 4'b1111) ? D2 : D1;
					end
					else nextState = D1;
            D2: if (counter > 50000000) begin
					nextState = (passcode[2] != 4'b1111) ? S0 : D2;
					end
					else nextState = D2;
				S0: if (counter > 50000000) begin
						if (btn != 4'b1111) begin
						nextState = (btn == passcode[0]) ? S1 : S01;
						end
						else nextState = S0;
					end
					else nextState = S0;
            S01: if (counter > 50000000) begin
						if (btn != 4'b1111) begin
						nextState = (btn == passcode[0]) ? S11 : S02;
						end
						else nextState = S01;
					end
					else nextState = S01;
            S02: if (counter > 50000000) begin
						if (btn != 4'b1111) begin
						nextState = (btn == passcode[0]) ? S12 : S03;
						end
						else nextState = S02;
					end
					else nextState = S02;
            S03: if (counter > 50000000) begin
						if (btn != 4'b1111) begin
						nextState = (btn == passcode[0]) ? S13 : TO;
						end
						else nextState = S03;
					end
					else nextState = S03;
            S1: if (counter > 50000000) begin
						if (btn != 4'b1111) begin
						nextState = (btn == passcode[1]) ? S2 : S01;
						end
						else nextState = S1;
					end
					else nextState = S1;
            S11: if (counter > 50000000) begin
						if (btn != 4'b1111) begin
						nextState = (btn == passcode[1]) ? S21 : S02;
						end
						else nextState = S11;
					end
					else nextState = S11;
            S12: if (counter > 50000000) begin
						if (btn != 4'b1111) begin
						nextState = (btn == passcode[1]) ? S22 : S03;
						end
						else nextState = S12;
					end
					else nextState = S12;
            S13: if (counter > 50000000) begin
						if (btn != 4'b1111) begin
						nextState = (btn == passcode[1]) ? S23 : TO;
						end
						else nextState = S13;
					end
					else nextState = S13;
            S2: if (counter > 50000000) begin
						if (btn != 4'b1111) begin
						nextState = (btn == passcode[2]) ? S3 : S01;
						end
						else nextState = S2;
					end
					else nextState = S2;
            S21: if (counter > 50000000) begin
						if (btn != 4'b1111) begin
						nextState = (btn == passcode[2]) ? S3 : S02;
						end
						else nextState = S21;
					end
					else nextState = S21;
            S22: if (counter > 50000000) begin
						if (btn != 4'b1111) begin
						nextState = (btn == passcode[2]) ? S3 : S03;
						end
						else nextState = S22;
					end
					else nextState = S22;
            S23: if (counter > 50000000) begin
						if (btn != 4'b1111) begin
						nextState = (btn == passcode[2]) ? S3 : TO;
						end
						else nextState = S23;
					end
					else nextState = S23;
					
            S3:    nextState = S3;
            TO:    nextState = (counter > 500000000) ? S0 : TO;
         endcase
    end

    always_comb begin
        mistake_1 = (currentState == S01 || currentState == S02 || currentState == S03 || currentState == S11 || currentState == S12 || currentState == S13 || currentState == S21 || currentState == S22|| currentState == S23|| currentState == TO);
        mistake_2 = (currentState == S02 || currentState == S03 || currentState == S12 || currentState == S13 || currentState == S22|| currentState == S23|| currentState == TO);
        mistake_3 = (currentState == S03 || currentState == S13 || currentState == S23|| currentState == TO);
        correct_1 = (currentState == S1 || currentState == S11 || currentState == S12 || currentState == S13 || currentState == S2 || currentState == S22 || currentState == S23 || currentState == S3);
        correct_2 = (currentState == S2 || currentState == S22 || currentState == S23 || currentState == S3);
        correct_3 = (currentState == S3);
	time_out = (currentState == TO);
     end
endmodule

