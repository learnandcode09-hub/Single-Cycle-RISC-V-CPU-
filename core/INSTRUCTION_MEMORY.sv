module INSTRUCTION_MEMORY #(
									 parameter int NO_INSTRUCTION = 256,
									 parameter string INIT_FILE = "address"
									 )
									 (
									 input logic [31:0] ADDRESS,
									 output logic [31:0] INSTRUCTION
									 );

logic [31:0] memory [0:NO_INSTRUCTION-1];
localparam int SA = $clog2(NO_INSTRUCTION);

//initial $readmemh(INIT_FILE,memory);

always_comb INSTRUCTION = memory[ADDRESS[SA+1:2]];

endmodule