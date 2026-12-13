module Forwarding_Unit (
    input            Forwarding_EN,
    input      [3:0] src1, src2, MEM_Dest, WB_Dest,
    input            MEM_WB_EN, WB_WB_EN,
    output reg [1:0] Sel_src1, Sel_src2
);
    always @(*) begin
        Sel_src1 = 2'b00;
        Sel_src2 = 2'b00;
        
        if (Forwarding_EN) begin
            if      (MEM_WB_EN && MEM_Dest == src1) Sel_src1 = 2'b01;
            else if (WB_WB_EN  && WB_Dest  == src1) Sel_src1 = 2'b10;

            if      (MEM_WB_EN && MEM_Dest == src2) Sel_src2 = 2'b01;
            else if (WB_WB_EN  && WB_Dest  == src2) Sel_src2 = 2'b10;
        end
    end
endmodule
