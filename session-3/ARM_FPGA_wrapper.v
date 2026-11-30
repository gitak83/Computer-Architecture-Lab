// module ARM_FPGA_wrapper(
//     input clk,
//     input key1
// );

//     wire deb_out, rst;

//     debouncer deb_inst (
//         .SIGNAL_I(key1),
//         .CLK_I(clk),
//         .SIGNAL_O(deb_out)
//     );
//     assign rst = ~deb_out;

//     ARM ARM_inst (
//         .clk(clk),
//         .rst(rst)
//     );

//     ila_0 ila_inst (
//         .clk(clk),

//         .probe0(rst),                      // 1 bit  (DATA AND TRIGGER)
//         .probe1(ARM_inst.IF_pc),           // 32 bit
//         .probe2(ARM_inst.ID_pc),           // 32 bit
//         .probe3(ARM_inst.EXE_pc),          // 32 bit
//         .probe4(ARM_inst.MEM_pc),          // 32 bit
//         .probe5(ARM_inst.WB_pc),           // 32 bit
//         .probe6(ARM_inst.ID_instruction)   // 32 bit
//     );

// endmodule


module ARM_FPGA_wrapper(
    input clk,
    input key1
);

    wire deb_out, rst;

    debouncer deb_inst (
        .SIGNAL_I(key1),
        .CLK_I(clk),
        .SIGNAL_O(deb_out)
    );
    assign rst = ~deb_out;

    ARM ARM_inst (
        .clk(clk),
        .rst(rst)
    );

    // ila_0 ila_inst (
    //     .clk(clk),

    //     .probe0(rst),                      // 1 bit  (DATA AND TRIGGER)
    //     .probe1(ARM_inst.IF_pc),           // 32 bit
    //     .probe2(ARM_inst.ID_pc),           // 32 bit
    //     .probe3(ARM_inst.EXE_pc),          // 32 bit
    //     .probe4(ARM_inst.MEM_pc),          // 32 bit
    //     .probe5(ARM_inst.WB_pc),           // 32 bit
    //     .probe6(ARM_inst.ID_instruction)   // 32 bit
    // );

    ila_1 your_instance_name (
        .clk(clk), // input wire clk


        .probe0(rst), // input wire [0:0]  probe0  
        .probe1(rst), // input wire [0:0]  probe1 
        .probe2(ARM_inst.EXE_S), // input wire [0:0]  probe2 
        .probe3(ARM_inst.EXE_SR), // input wire [3:0]  probe3 
        .probe4(ARM_inst.EXE.stat_bits), // input wire [3:0]  probe4 
        .probe5(ARM_inst.EXE_MEM_W_EN), // input wire [0:0]  probe5 
        .probe6(ARM_inst.EXE_MEM_R_EN), // input wire [0:0]  probe6 
        .probe7(ARM_inst.EXE_MEM_W_EN), // input wire [0:0]  probe7 
        .probe8(ARM_inst.EXE_MEM_R_EN), // input wire [0:0]  probe8 
        .probe9(ARM_inst.EXE_ALU_res), // input wire [31:0]  probe9 
        .probe10(ARM_inst.MEM_ALU_res), // input wire [31:0]  probe10 
        .probe11(ARM_inst.MEM_Val_Rm), // input wire [31:0]  probe11 
        .probe12(ARM_inst.MEM_Dest), // input wire [3:0]  probe12 x
        .probe13(ARM_inst.MEM_WB_EN), // input wire [0:0]  probe13 
        .probe14(ARM_inst.MEM_R_EN_in), // input wire [0:0]  probe14 
        .probe15(ARM_inst.MEM_W_EN_in) // input wire [0:0]  probe15
);

endmodule