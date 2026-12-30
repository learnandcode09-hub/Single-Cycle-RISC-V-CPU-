module REGISTER_FILE(
    input  logic        clk,

    input  logic        we,
    input  logic [4:0]  rs1,
    input  logic [4:0]  rs2,
    input  logic [4:0]  waddr,
    input  logic [31:0] wdata,
	 
    output logic [31:0] rdata1,
    output logic [31:0] rdata2
);

    logic [31:0] regs [31:0];

    assign rdata1 = (rs1 == 5'd0) ? 32'd0 : regs[rs1];
    assign rdata2 = (rs2 == 5'd0) ? 32'd0 : regs[rs2];

    always_ff @(posedge clk) begin
	 
		 if (we && waddr != 5'd0)
			  regs[waddr] <= wdata;
	 end

endmodule




