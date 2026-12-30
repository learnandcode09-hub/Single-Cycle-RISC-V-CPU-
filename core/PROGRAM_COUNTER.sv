module PROGRAM_COUNTER(
								input logic        CLK,
								input logic 		 RESET,
								input logic [1:0]  PC_SEL,
								input logic [31:0] IMM_EXT,
								input logic [31:0] ALU_RESULT,

								output logic [31:0] PC,
								output logic [31:0] PC_PLUS_4
);

logic [31:0] PC_NEXT;
logic [31:0] PC_TARGET;

assign PC_PLUS_4 = PC + 32'd4;
assign PC_TARGET = PC + IMM_EXT;

always_comb begin

	case(PC_SEL)
	
		2'b00:PC_NEXT = PC_PLUS_4;
		2'b01:PC_NEXT = PC_TARGET;
		2'b10:PC_NEXT = {ALU_RESULT[31:1] , 1'b0};
		default:PC_NEXT = PC_PLUS_4;
		
	endcase
	
end

always_ff@(posedge CLK)
begin

	if (RESET)
		PC <= 32'b0;
	else 
		PC <= PC_NEXT;

end

endmodule
