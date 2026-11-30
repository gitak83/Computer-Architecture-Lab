module MEM_Stage_Reg (
    input  clk, rst,
    input  WB_EN,
    input  MEM_R_EN,
    input  [31:0] MEM_DATA,
    input  [31:0] ALU_Res,
    input  [3:0]  Dest,

    output reg [31:0] MEM_DATA_o,
    output reg [31:0] ALU_RES_o,
    output reg [3:0]  WB_Dest,
    output reg WB_WB_En,
    output reg MEM_R_EN_o
);

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            MEM_DATA_o <= 31'b0; ALU_RES_o <= 1'b0; WB_Dest <= 4'b0;
            WB_WB_En <= 1'b0; MEM_R_EN_o <= 1'b0;
        end else begin 
            MEM_DATA_o <= MEM_DATA; ALU_RES_o <= ALU_Res; WB_Dest <= Dest;
            WB_WB_En <= WB_EN; MEM_R_EN_o <= MEM_R_EN;    
        end

    end
    
endmodule