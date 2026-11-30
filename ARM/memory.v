// Memory stage: data memory (Vivado Distributed Memory Generator, Single Port RAM,
// 32-bit wide, depth 1024, Non-Registered output, no .coe file) + pass-through signals
module MEM_Stage(
    input         clk, rst,
    input  [31:0] ALU_res,
    input  [31:0] Data,
    input         WB_EN,
    input         MEM_R_EN,
    input         MEM_W_EN,
    input  [3:0]  Dest,

    output [31:0] ALU_Res_o,
    output        WB_EN_o,
    output        MEM_R_EN_o,
    output [3:0]  Dest_o,
    output [31:0] MEM_data
);

    // n = log2(1024) = 10 address bits taken from the ALU result
    
    wire [9:0] memin;
    assign memin = ALU_res[9:0];

    dist_mem_gen_1 data_mem (
        .a(memin),
        .d(Data),
        .clk(clk),
        .we(MEM_W_EN),
        .spo(MEM_data)
    );

    assign ALU_Res_o  = ALU_res;
    assign WB_EN_o    = WB_EN;
    assign MEM_R_EN_o = MEM_R_EN;
    assign Dest_o     = Dest;

endmodule