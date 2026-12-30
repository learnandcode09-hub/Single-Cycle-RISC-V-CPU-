module ALU (
    input  logic [31:0] A,
    input  logic [31:0] B,
    input  logic [3:0]  ALU_CONTROL,
	 
    output logic [31:0] RESULT
);

    always_comb begin
        case (ALU_CONTROL)
		  
            4'B0000: RESULT = A + B;
            4'B0001: RESULT = A - B;
            4'B0010: RESULT = ($signed(A) < $signed(B)) ? 32'd1 : 32'd0;
            4'B0011: RESULT = (A < B) ? 32'd1 : 32'd0;
            4'B0100: RESULT = A ^ B;
            4'B0101: RESULT = A | B;
            4'B0110: RESULT = A & B;
            4'B0111: RESULT = A << B[4:0];
            4'B1000: RESULT = A >> B[4:0];
            4'B1001: RESULT = $signed(A) >>> B[4:0];
            4'B1010: RESULT = B;
            default: RESULT = 32'd0;
				
        endcase
    end

endmodule
