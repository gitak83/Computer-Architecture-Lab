module Unit_Detection_Hazard(
    input  [3:0] src1,
    input  [3:0] src2,
    input        Two_src,

    input  [3:0] EXE_Dest,
    input        EXE_WB_EN,

    input  [3:0] MEM_Dest,
    input        MEM_WB_EN,

    input Forwarding_EN,
    input EXE_MEM_R_EN,

    output       Hazard
);

    // Previous logic, preserved for reference:
    // assign Hazard = (Forwarding_EN & ~EXE_MEM_R_EN) ? 0 :
    //     ((src1 == EXE_Dest) && EXE_WB_EN) ||
    //     ((src2 == EXE_Dest) && EXE_WB_EN && Two_src) ||
    //
    //     ((src1 == MEM_Dest) && MEM_WB_EN) ||
    //     ((src2 == MEM_Dest) && MEM_WB_EN && Two_src);

    wire EXE_dependency, MEM_dependency;

    assign EXE_dependency = EXE_WB_EN &&
        ((src1 == EXE_Dest) || (Two_src && src2 == EXE_Dest));

    assign MEM_dependency = MEM_WB_EN &&
        ((src1 == MEM_Dest) || (Two_src && src2 == MEM_Dest));

    // With forwarding, only an EXE load-use dependency requires a stall.
    assign Hazard = Forwarding_EN
                    ? (EXE_MEM_R_EN && EXE_dependency)
                    : (EXE_dependency || MEM_dependency);

endmodule
