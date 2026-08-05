// IC Compiler II Version X-2025.06-SP1 Verilog Writer
// Generated on 5/27/2026 at 5:40:35
// Library Name: sync_fifo_lib
// Block Name: sync_fifo
// User Label: 
// Write Command: write_verilog ../results/sync_fifo.routed.v
module sync_fifo ( clk , rst_n , wr_en , rd_en , wr_data , rd_data , full , 
    empty ) ;
input  clk ;
input  rst_n ;
input  wr_en ;
input  rd_en ;
input  [7:0] wr_data ;
output [7:0] rd_data ;
output full ;
output empty ;

wire [3:0] count ;
wire [2:0] wr_ptr ;
wire [2:0] rd_ptr ;

DFFX1_RVT \count_reg[0] ( .D ( n86 ) , .CLK ( ZCTSNET_0 ) , .Q ( count[0] ) , 
    .QN ( n231 ) ) ;
DFFX1_RVT \count_reg[1] ( .D ( n87 ) , .CLK ( ZCTSNET_0 ) , .Q ( count[1] ) , 
    .QN ( n232 ) ) ;
DFFX1_RVT \count_reg[2] ( .D ( n88 ) , .CLK ( ZCTSNET_0 ) , .Q ( count[2] ) , 
    .QN ( n234 ) ) ;
DFFX1_RVT \count_reg[3] ( .D ( n89 ) , .CLK ( ZCTSNET_0 ) , .Q ( count[3] ) , 
    .QN ( n235 ) ) ;
DFFX1_RVT \rd_ptr_reg[0] ( .D ( n85 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( rd_ptr[0] ) ) ;
DFFX1_RVT \rd_ptr_reg[1] ( .D ( n84 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( rd_ptr[1] ) ) ;
DFFX1_RVT \rd_ptr_reg[2] ( .D ( n83 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( rd_ptr[2] ) , .QN ( n238 ) ) ;
DFFX1_RVT \wr_ptr_reg[0] ( .D ( n82 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( wr_ptr[0] ) , .QN ( n236 ) ) ;
DFFX1_RVT \wr_ptr_reg[1] ( .D ( n81 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( wr_ptr[1] ) , .QN ( n233 ) ) ;
DFFX1_RVT \wr_ptr_reg[2] ( .D ( n80 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( wr_ptr[2] ) , .QN ( n237 ) ) ;
DFFX1_RVT \mem_reg[0][7] ( .D ( n98 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[0][7] ) ) ;
DFFX1_RVT \mem_reg[0][6] ( .D ( n104 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem[0][6] ) ) ;
DFFX1_RVT \mem_reg[0][5] ( .D ( n103 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[0][5] ) ) ;
DFFX1_RVT \mem_reg[0][4] ( .D ( n102 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[0][4] ) ) ;
DFFX1_RVT \mem_reg[0][3] ( .D ( n101 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[0][3] ) ) ;
DFFX1_RVT \mem_reg[0][2] ( .D ( n100 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem[0][2] ) ) ;
DFFX1_RVT \mem_reg[0][1] ( .D ( n99 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[0][1] ) ) ;
DFFX1_RVT \mem_reg[0][0] ( .D ( n105 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem[0][0] ) ) ;
DFFX1_RVT \mem_reg[1][7] ( .D ( n106 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem[1][7] ) ) ;
DFFX1_RVT \mem_reg[1][6] ( .D ( n112 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem[1][6] ) ) ;
DFFX1_RVT \mem_reg[1][5] ( .D ( n111 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[1][5] ) ) ;
DFFX1_RVT \mem_reg[1][4] ( .D ( n110 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[1][4] ) ) ;
DFFX1_RVT \mem_reg[1][3] ( .D ( n109 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[1][3] ) ) ;
DFFX1_RVT \mem_reg[1][2] ( .D ( n108 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem[1][2] ) ) ;
DFFX1_RVT \mem_reg[1][1] ( .D ( n107 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[1][1] ) ) ;
DFFX1_RVT \mem_reg[1][0] ( .D ( n113 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem[1][0] ) ) ;
DFFX1_RVT \mem_reg[2][7] ( .D ( n114 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[2][7] ) ) ;
DFFX1_RVT \mem_reg[2][6] ( .D ( n120 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem[2][6] ) ) ;
DFFX1_RVT \mem_reg[2][5] ( .D ( n119 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[2][5] ) ) ;
DFFX1_RVT \mem_reg[2][4] ( .D ( n118 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem[2][4] ) ) ;
DFFX1_RVT \mem_reg[2][3] ( .D ( n117 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem[2][3] ) ) ;
DFFX1_RVT \mem_reg[2][2] ( .D ( n116 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem[2][2] ) ) ;
DFFX1_RVT \mem_reg[2][1] ( .D ( n115 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem[2][1] ) ) ;
DFFX1_RVT \mem_reg[2][0] ( .D ( n121 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem[2][0] ) ) ;
DFFX1_RVT \mem_reg[3][7] ( .D ( n122 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem[3][7] ) ) ;
DFFX1_RVT \mem_reg[3][6] ( .D ( n128 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem[3][6] ) ) ;
DFFX1_RVT \mem_reg[3][5] ( .D ( n127 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[3][5] ) ) ;
DFFX1_RVT \mem_reg[3][4] ( .D ( n126 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem[3][4] ) ) ;
DFFX1_RVT \mem_reg[3][3] ( .D ( n125 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[3][3] ) ) ;
DFFX1_RVT \mem_reg[3][2] ( .D ( n124 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem[3][2] ) ) ;
DFFX1_RVT \mem_reg[3][1] ( .D ( n123 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem[3][1] ) ) ;
DFFX1_RVT \mem_reg[3][0] ( .D ( n129 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( \mem[3][0] ) ) ;
DFFX1_RVT \mem_reg[4][7] ( .D ( n130 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[4][7] ) ) ;
DFFX1_RVT \mem_reg[4][6] ( .D ( n136 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[4][6] ) ) ;
DFFX1_RVT \mem_reg[4][5] ( .D ( n135 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[4][5] ) ) ;
DFFX1_RVT \mem_reg[4][4] ( .D ( n134 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[4][4] ) ) ;
DFFX1_RVT \mem_reg[4][3] ( .D ( n133 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[4][3] ) ) ;
DFFX1_RVT \mem_reg[4][2] ( .D ( n132 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[4][2] ) ) ;
DFFX1_RVT \mem_reg[4][1] ( .D ( n131 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[4][1] ) ) ;
DFFX1_RVT \mem_reg[4][0] ( .D ( n137 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[4][0] ) ) ;
DFFX1_RVT \mem_reg[5][7] ( .D ( n138 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[5][7] ) ) ;
DFFX1_RVT \mem_reg[5][6] ( .D ( n144 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[5][6] ) ) ;
DFFX1_RVT \mem_reg[5][5] ( .D ( n143 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[5][5] ) ) ;
DFFX1_RVT \mem_reg[5][4] ( .D ( n142 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[5][4] ) ) ;
DFFX1_RVT \mem_reg[5][3] ( .D ( n141 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[5][3] ) ) ;
DFFX1_RVT \mem_reg[5][2] ( .D ( n140 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[5][2] ) ) ;
DFFX1_RVT \mem_reg[5][1] ( .D ( n139 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[5][1] ) ) ;
DFFX1_RVT \mem_reg[5][0] ( .D ( n145 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[5][0] ) ) ;
DFFX1_RVT \mem_reg[6][7] ( .D ( n146 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[6][7] ) ) ;
DFFX1_RVT \mem_reg[6][6] ( .D ( n152 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[6][6] ) ) ;
DFFX1_RVT \mem_reg[6][5] ( .D ( n151 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[6][5] ) ) ;
DFFX1_RVT \mem_reg[6][4] ( .D ( n150 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[6][4] ) ) ;
DFFX1_RVT \mem_reg[6][3] ( .D ( n149 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[6][3] ) ) ;
DFFX1_RVT \mem_reg[6][2] ( .D ( n148 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[6][2] ) ) ;
DFFX1_RVT \mem_reg[6][1] ( .D ( n147 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[6][1] ) ) ;
DFFX1_RVT \mem_reg[6][0] ( .D ( n153 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[6][0] ) ) ;
DFFX1_RVT \mem_reg[7][7] ( .D ( n154 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[7][7] ) ) ;
DFFX1_RVT \rd_data_reg[7] ( .D ( n90 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( rd_data[7] ) ) ;
DFFX1_RVT \mem_reg[7][6] ( .D ( n160 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[7][6] ) ) ;
DFFX1_RVT \rd_data_reg[6] ( .D ( n91 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( rd_data[6] ) ) ;
DFFX1_RVT \mem_reg[7][5] ( .D ( n159 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[7][5] ) ) ;
DFFX1_RVT \rd_data_reg[5] ( .D ( n92 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( rd_data[5] ) ) ;
DFFX1_RVT \mem_reg[7][4] ( .D ( n158 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[7][4] ) ) ;
DFFX1_RVT \rd_data_reg[4] ( .D ( n93 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( rd_data[4] ) ) ;
DFFX1_RVT \mem_reg[7][3] ( .D ( n157 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[7][3] ) ) ;
DFFX1_RVT \rd_data_reg[3] ( .D ( n94 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( rd_data[3] ) ) ;
DFFX1_RVT \mem_reg[7][2] ( .D ( n156 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[7][2] ) ) ;
DFFX1_RVT \rd_data_reg[2] ( .D ( n95 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( rd_data[2] ) ) ;
DFFX1_RVT \mem_reg[7][1] ( .D ( n155 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[7][1] ) ) ;
DFFX1_RVT \rd_data_reg[1] ( .D ( n96 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( rd_data[1] ) ) ;
DFFX1_RVT \mem_reg[7][0] ( .D ( n161 ) , .CLK ( ctosc_gls_0 ) , 
    .Q ( \mem[7][0] ) ) ;
DFFX1_RVT \rd_data_reg[0] ( .D ( n97 ) , .CLK ( ZCTSNET_0 ) , 
    .Q ( rd_data[0] ) ) ;
INVX8_RVT U166 ( .A ( rd_ptr[0] ) , .Y ( n214 ) ) ;
INVX0_RVT U167 ( .A ( rd_en ) , .Y ( n200 ) ) ;
INVX0_RVT HFSINV_229_1 ( .A ( n165 ) , .Y ( HFSNET_1 ) ) ;
INVX2_RVT HFSINV_281_5 ( .A ( n169 ) , .Y ( HFSNET_5 ) ) ;
INVX2_RVT HFSINV_142_15 ( .A ( n180 ) , .Y ( HFSNET_15 ) ) ;
NAND3X0_RVT U171 ( .A1 ( n234 ) , .A2 ( n231 ) , .A3 ( n232 ) , .Y ( n202 ) ) ;
INVX0_RVT U172 ( .A ( n202 ) , .Y ( n206 ) ) ;
NAND2X0_RVT U173 ( .A1 ( n206 ) , .A2 ( count[3] ) , .Y ( n164 ) ) ;
INVX0_RVT U174 ( .A ( n164 ) , .Y ( full ) ) ;
NAND2X0_RVT U175 ( .A1 ( n206 ) , .A2 ( n235 ) , .Y ( n182 ) ) ;
INVX0_RVT U176 ( .A ( n182 ) , .Y ( empty ) ) ;
NAND2X0_RVT U177 ( .A1 ( wr_en ) , .A2 ( n164 ) , .Y ( n225 ) ) ;
INVX0_RVT U178 ( .A ( n225 ) , .Y ( n226 ) ) ;
NAND3X0_RVT U179 ( .A1 ( n226 ) , .A2 ( wr_ptr[0] ) , .A3 ( wr_ptr[1] ) , 
    .Y ( n229 ) ) ;
INVX0_RVT U180 ( .A ( n229 ) , .Y ( n230 ) ) ;
NAND3X0_RVT U181 ( .A1 ( rst_n ) , .A2 ( wr_ptr[2] ) , .A3 ( n230 ) , 
    .Y ( n165 ) ) ;
AO22X1_RVT U182 ( .A1 ( HFSNET_1 ) , .A2 ( wr_data[0] ) , .A3 ( HFSNET_2 ) , 
    .A4 ( \mem[7][0] ) , .Y ( n161 ) ) ;
AO22X1_RVT U183 ( .A1 ( HFSNET_1 ) , .A2 ( wr_data[6] ) , .A3 ( HFSNET_2 ) , 
    .A4 ( \mem[7][6] ) , .Y ( n160 ) ) ;
AO22X1_RVT U184 ( .A1 ( HFSNET_1 ) , .A2 ( wr_data[5] ) , .A3 ( HFSNET_2 ) , 
    .A4 ( \mem[7][5] ) , .Y ( n159 ) ) ;
AO22X1_RVT U185 ( .A1 ( HFSNET_1 ) , .A2 ( wr_data[4] ) , .A3 ( HFSNET_2 ) , 
    .A4 ( \mem[7][4] ) , .Y ( n158 ) ) ;
AO22X1_RVT U186 ( .A1 ( HFSNET_1 ) , .A2 ( wr_data[3] ) , .A3 ( HFSNET_2 ) , 
    .A4 ( \mem[7][3] ) , .Y ( n157 ) ) ;
AO22X1_RVT U187 ( .A1 ( HFSNET_1 ) , .A2 ( wr_data[2] ) , .A3 ( HFSNET_2 ) , 
    .A4 ( \mem[7][2] ) , .Y ( n156 ) ) ;
AO22X1_RVT U188 ( .A1 ( HFSNET_1 ) , .A2 ( wr_data[1] ) , .A3 ( HFSNET_2 ) , 
    .A4 ( \mem[7][1] ) , .Y ( n155 ) ) ;
AO22X1_RVT U189 ( .A1 ( HFSNET_1 ) , .A2 ( wr_data[7] ) , .A3 ( HFSNET_2 ) , 
    .A4 ( \mem[7][7] ) , .Y ( n154 ) ) ;
NAND2X0_RVT ctmTdsLR_1_175 ( .A1 ( tmp_net12 ) , .A2 ( tmp_net13 ) , 
    .Y ( n83 ) ) ;
NAND3X0_RVT U191 ( .A1 ( wr_ptr[1] ) , .A2 ( wr_ptr[2] ) , .A3 ( n179 ) , 
    .Y ( n167 ) ) ;
INVX0_RVT HFSINV_224_3 ( .A ( n167 ) , .Y ( HFSNET_3 ) ) ;
AO22X1_RVT U193 ( .A1 ( HFSNET_3 ) , .A2 ( wr_data[0] ) , .A3 ( HFSNET_4 ) , 
    .A4 ( \mem[6][0] ) , .Y ( n153 ) ) ;
AO22X1_RVT U194 ( .A1 ( HFSNET_3 ) , .A2 ( wr_data[6] ) , .A3 ( HFSNET_4 ) , 
    .A4 ( \mem[6][6] ) , .Y ( n152 ) ) ;
AO22X1_RVT U195 ( .A1 ( HFSNET_3 ) , .A2 ( wr_data[5] ) , .A3 ( HFSNET_4 ) , 
    .A4 ( \mem[6][5] ) , .Y ( n151 ) ) ;
AO22X1_RVT U196 ( .A1 ( HFSNET_3 ) , .A2 ( wr_data[4] ) , .A3 ( HFSNET_4 ) , 
    .A4 ( \mem[6][4] ) , .Y ( n150 ) ) ;
AO22X1_RVT U197 ( .A1 ( HFSNET_3 ) , .A2 ( wr_data[3] ) , .A3 ( HFSNET_4 ) , 
    .A4 ( \mem[6][3] ) , .Y ( n149 ) ) ;
AO22X1_RVT U198 ( .A1 ( HFSNET_3 ) , .A2 ( wr_data[2] ) , .A3 ( HFSNET_4 ) , 
    .A4 ( \mem[6][2] ) , .Y ( n148 ) ) ;
AO22X1_RVT U199 ( .A1 ( HFSNET_3 ) , .A2 ( wr_data[1] ) , .A3 ( HFSNET_4 ) , 
    .A4 ( \mem[6][1] ) , .Y ( n147 ) ) ;
AO22X1_RVT U200 ( .A1 ( HFSNET_3 ) , .A2 ( wr_data[7] ) , .A3 ( HFSNET_4 ) , 
    .A4 ( \mem[6][7] ) , .Y ( n146 ) ) ;
NAND3X0_RVT ctmTdsLR_2_176 ( .A1 ( tmp_net11 ) , .A2 ( rst_n ) , 
    .A3 ( rd_ptr[2] ) , .Y ( tmp_net12 ) ) ;
NAND2X0_RVT U202 ( .A1 ( wr_ptr[2] ) , .A2 ( n228 ) , .Y ( n169 ) ) ;
AO22X1_RVT U203 ( .A1 ( HFSNET_5 ) , .A2 ( wr_data[0] ) , .A3 ( HFSNET_6 ) , 
    .A4 ( \mem[5][0] ) , .Y ( n145 ) ) ;
AO22X1_RVT U204 ( .A1 ( HFSNET_5 ) , .A2 ( wr_data[6] ) , .A3 ( HFSNET_6 ) , 
    .A4 ( \mem[5][6] ) , .Y ( n144 ) ) ;
AO22X1_RVT U205 ( .A1 ( HFSNET_5 ) , .A2 ( wr_data[5] ) , .A3 ( HFSNET_6 ) , 
    .A4 ( \mem[5][5] ) , .Y ( n143 ) ) ;
AO22X1_RVT U206 ( .A1 ( HFSNET_5 ) , .A2 ( wr_data[4] ) , .A3 ( HFSNET_6 ) , 
    .A4 ( \mem[5][4] ) , .Y ( n142 ) ) ;
AO22X1_RVT U207 ( .A1 ( HFSNET_5 ) , .A2 ( wr_data[3] ) , .A3 ( HFSNET_6 ) , 
    .A4 ( \mem[5][3] ) , .Y ( n141 ) ) ;
AO22X1_RVT U208 ( .A1 ( HFSNET_5 ) , .A2 ( wr_data[2] ) , .A3 ( HFSNET_6 ) , 
    .A4 ( \mem[5][2] ) , .Y ( n140 ) ) ;
AO22X1_RVT U209 ( .A1 ( HFSNET_5 ) , .A2 ( wr_data[1] ) , .A3 ( HFSNET_6 ) , 
    .A4 ( \mem[5][1] ) , .Y ( n139 ) ) ;
AO22X1_RVT U210 ( .A1 ( HFSNET_5 ) , .A2 ( wr_data[7] ) , .A3 ( HFSNET_6 ) , 
    .A4 ( \mem[5][7] ) , .Y ( n138 ) ) ;
NAND3X0_RVT U211 ( .A1 ( n179 ) , .A2 ( wr_ptr[2] ) , .A3 ( n233 ) , 
    .Y ( n171 ) ) ;
INVX2_RVT HFSINV_314_7 ( .A ( n171 ) , .Y ( HFSNET_7 ) ) ;
AO22X1_RVT U213 ( .A1 ( HFSNET_7 ) , .A2 ( wr_data[0] ) , .A3 ( HFSNET_8 ) , 
    .A4 ( \mem[4][0] ) , .Y ( n137 ) ) ;
AO22X1_RVT U214 ( .A1 ( HFSNET_7 ) , .A2 ( wr_data[6] ) , .A3 ( HFSNET_8 ) , 
    .A4 ( \mem[4][6] ) , .Y ( n136 ) ) ;
AO22X1_RVT U215 ( .A1 ( HFSNET_7 ) , .A2 ( wr_data[5] ) , .A3 ( HFSNET_8 ) , 
    .A4 ( \mem[4][5] ) , .Y ( n135 ) ) ;
AO22X1_RVT U216 ( .A1 ( HFSNET_7 ) , .A2 ( wr_data[4] ) , .A3 ( HFSNET_8 ) , 
    .A4 ( \mem[4][4] ) , .Y ( n134 ) ) ;
AO22X1_RVT U217 ( .A1 ( HFSNET_7 ) , .A2 ( wr_data[3] ) , .A3 ( HFSNET_8 ) , 
    .A4 ( \mem[4][3] ) , .Y ( n133 ) ) ;
AO22X1_RVT U218 ( .A1 ( HFSNET_7 ) , .A2 ( wr_data[2] ) , .A3 ( HFSNET_8 ) , 
    .A4 ( \mem[4][2] ) , .Y ( n132 ) ) ;
AO22X1_RVT U219 ( .A1 ( HFSNET_7 ) , .A2 ( wr_data[1] ) , .A3 ( HFSNET_8 ) , 
    .A4 ( \mem[4][1] ) , .Y ( n131 ) ) ;
AO22X1_RVT U220 ( .A1 ( HFSNET_7 ) , .A2 ( wr_data[7] ) , .A3 ( HFSNET_8 ) , 
    .A4 ( \mem[4][7] ) , .Y ( n130 ) ) ;
NAND3X0_RVT U221 ( .A1 ( n237 ) , .A2 ( rst_n ) , .A3 ( n230 ) , .Y ( n173 ) ) ;
INVX2_RVT HFSINV_809_9 ( .A ( n173 ) , .Y ( HFSNET_9 ) ) ;
AO22X1_RVT U223 ( .A1 ( HFSNET_9 ) , .A2 ( wr_data[0] ) , .A3 ( HFSNET_10 ) , 
    .A4 ( \mem[3][0] ) , .Y ( n129 ) ) ;
AO22X1_RVT U224 ( .A1 ( HFSNET_9 ) , .A2 ( wr_data[6] ) , .A3 ( HFSNET_10 ) , 
    .A4 ( \mem[3][6] ) , .Y ( n128 ) ) ;
AO22X1_RVT U225 ( .A1 ( HFSNET_9 ) , .A2 ( wr_data[5] ) , .A3 ( HFSNET_10 ) , 
    .A4 ( \mem[3][5] ) , .Y ( n127 ) ) ;
AO22X1_RVT U226 ( .A1 ( HFSNET_9 ) , .A2 ( wr_data[4] ) , .A3 ( HFSNET_10 ) , 
    .A4 ( \mem[3][4] ) , .Y ( n126 ) ) ;
AO22X1_RVT U227 ( .A1 ( HFSNET_9 ) , .A2 ( wr_data[3] ) , .A3 ( HFSNET_10 ) , 
    .A4 ( \mem[3][3] ) , .Y ( n125 ) ) ;
AO22X1_RVT U228 ( .A1 ( HFSNET_9 ) , .A2 ( wr_data[2] ) , .A3 ( HFSNET_10 ) , 
    .A4 ( \mem[3][2] ) , .Y ( n124 ) ) ;
AO22X1_RVT U229 ( .A1 ( HFSNET_9 ) , .A2 ( wr_data[1] ) , .A3 ( HFSNET_10 ) , 
    .A4 ( \mem[3][1] ) , .Y ( n123 ) ) ;
AO22X1_RVT U230 ( .A1 ( HFSNET_9 ) , .A2 ( wr_data[7] ) , .A3 ( HFSNET_10 ) , 
    .A4 ( \mem[3][7] ) , .Y ( n122 ) ) ;
NAND3X0_RVT U231 ( .A1 ( n179 ) , .A2 ( wr_ptr[1] ) , .A3 ( n237 ) , 
    .Y ( n175 ) ) ;
INVX2_RVT HFSINV_658_11 ( .A ( n175 ) , .Y ( HFSNET_11 ) ) ;
AO22X1_RVT U233 ( .A1 ( HFSNET_11 ) , .A2 ( wr_data[0] ) , .A3 ( HFSNET_12 ) , 
    .A4 ( \mem[2][0] ) , .Y ( n121 ) ) ;
AO22X1_RVT U234 ( .A1 ( HFSNET_11 ) , .A2 ( wr_data[6] ) , .A3 ( HFSNET_12 ) , 
    .A4 ( \mem[2][6] ) , .Y ( n120 ) ) ;
AO22X1_RVT U235 ( .A1 ( HFSNET_11 ) , .A2 ( wr_data[5] ) , .A3 ( HFSNET_12 ) , 
    .A4 ( \mem[2][5] ) , .Y ( n119 ) ) ;
AO22X1_RVT U236 ( .A1 ( HFSNET_11 ) , .A2 ( wr_data[4] ) , .A3 ( HFSNET_12 ) , 
    .A4 ( \mem[2][4] ) , .Y ( n118 ) ) ;
AO22X1_RVT U237 ( .A1 ( HFSNET_11 ) , .A2 ( wr_data[3] ) , .A3 ( HFSNET_12 ) , 
    .A4 ( \mem[2][3] ) , .Y ( n117 ) ) ;
AO22X1_RVT U238 ( .A1 ( HFSNET_11 ) , .A2 ( wr_data[2] ) , .A3 ( HFSNET_12 ) , 
    .A4 ( \mem[2][2] ) , .Y ( n116 ) ) ;
AO22X1_RVT U239 ( .A1 ( HFSNET_11 ) , .A2 ( wr_data[1] ) , .A3 ( HFSNET_12 ) , 
    .A4 ( \mem[2][1] ) , .Y ( n115 ) ) ;
AO22X1_RVT U240 ( .A1 ( HFSNET_11 ) , .A2 ( wr_data[7] ) , .A3 ( HFSNET_12 ) , 
    .A4 ( \mem[2][7] ) , .Y ( n114 ) ) ;
NAND2X0_RVT U241 ( .A1 ( n228 ) , .A2 ( n237 ) , .Y ( n177 ) ) ;
INVX2_RVT HFSINV_756_13 ( .A ( n177 ) , .Y ( HFSNET_13 ) ) ;
AO22X1_RVT U243 ( .A1 ( HFSNET_13 ) , .A2 ( wr_data[0] ) , .A3 ( HFSNET_14 ) , 
    .A4 ( \mem[1][0] ) , .Y ( n113 ) ) ;
AO22X1_RVT U244 ( .A1 ( HFSNET_13 ) , .A2 ( wr_data[6] ) , .A3 ( HFSNET_14 ) , 
    .A4 ( \mem[1][6] ) , .Y ( n112 ) ) ;
AO22X1_RVT U245 ( .A1 ( HFSNET_13 ) , .A2 ( wr_data[5] ) , .A3 ( HFSNET_14 ) , 
    .A4 ( \mem[1][5] ) , .Y ( n111 ) ) ;
AO22X1_RVT U246 ( .A1 ( HFSNET_13 ) , .A2 ( wr_data[4] ) , .A3 ( HFSNET_14 ) , 
    .A4 ( \mem[1][4] ) , .Y ( n110 ) ) ;
AO22X1_RVT U247 ( .A1 ( HFSNET_13 ) , .A2 ( wr_data[3] ) , .A3 ( HFSNET_14 ) , 
    .A4 ( \mem[1][3] ) , .Y ( n109 ) ) ;
AO22X1_RVT U248 ( .A1 ( HFSNET_13 ) , .A2 ( wr_data[2] ) , .A3 ( HFSNET_14 ) , 
    .A4 ( \mem[1][2] ) , .Y ( n108 ) ) ;
AO22X1_RVT U249 ( .A1 ( HFSNET_13 ) , .A2 ( wr_data[1] ) , .A3 ( HFSNET_14 ) , 
    .A4 ( \mem[1][1] ) , .Y ( n107 ) ) ;
AO22X1_RVT U250 ( .A1 ( HFSNET_13 ) , .A2 ( wr_data[7] ) , .A3 ( HFSNET_14 ) , 
    .A4 ( \mem[1][7] ) , .Y ( n106 ) ) ;
NAND3X0_RVT U251 ( .A1 ( n179 ) , .A2 ( n233 ) , .A3 ( n237 ) , .Y ( n180 ) ) ;
AO22X1_RVT U252 ( .A1 ( HFSNET_15 ) , .A2 ( wr_data[0] ) , .A3 ( HFSNET_16 ) , 
    .A4 ( \mem[0][0] ) , .Y ( n105 ) ) ;
AO22X1_RVT U253 ( .A1 ( HFSNET_15 ) , .A2 ( wr_data[6] ) , .A3 ( HFSNET_16 ) , 
    .A4 ( \mem[0][6] ) , .Y ( n104 ) ) ;
AO22X1_RVT U254 ( .A1 ( HFSNET_15 ) , .A2 ( wr_data[5] ) , .A3 ( HFSNET_16 ) , 
    .A4 ( \mem[0][5] ) , .Y ( n103 ) ) ;
AO22X1_RVT U255 ( .A1 ( HFSNET_15 ) , .A2 ( wr_data[4] ) , .A3 ( HFSNET_16 ) , 
    .A4 ( \mem[0][4] ) , .Y ( n102 ) ) ;
AO22X1_RVT U256 ( .A1 ( HFSNET_15 ) , .A2 ( wr_data[3] ) , .A3 ( HFSNET_16 ) , 
    .A4 ( \mem[0][3] ) , .Y ( n101 ) ) ;
AO22X1_RVT U257 ( .A1 ( HFSNET_15 ) , .A2 ( wr_data[2] ) , .A3 ( HFSNET_16 ) , 
    .A4 ( \mem[0][2] ) , .Y ( n100 ) ) ;
AO22X1_RVT U258 ( .A1 ( HFSNET_15 ) , .A2 ( wr_data[1] ) , .A3 ( HFSNET_16 ) , 
    .A4 ( \mem[0][1] ) , .Y ( n99 ) ) ;
AO22X1_RVT U259 ( .A1 ( HFSNET_15 ) , .A2 ( wr_data[7] ) , .A3 ( HFSNET_16 ) , 
    .A4 ( \mem[0][7] ) , .Y ( n98 ) ) ;
NBUFFX8_RVT HFSBUF_751_17 ( .A ( rd_ptr[1] ) , .Y ( HFSNET_17 ) ) ;
MUX41X1_RVT U261 ( .A1 ( \mem[1][0] ) , .A3 ( \mem[3][0] ) , 
    .A2 ( \mem[0][0] ) , .A4 ( \mem[2][0] ) , .S0 ( HFSNET_17 ) , 
    .S1 ( n214 ) , .Y ( n184 ) ) ;
INVX2_RVT ctmTdsLR_1_167 ( .A ( tmp_net5 ) , .Y ( n223 ) ) ;
INVX0_RVT ctmTdsLR_1_171 ( .A ( tmp_net7 ) , .Y ( n179 ) ) ;
MUX41X1_RVT U264 ( .A1 ( \mem[5][0] ) , .A3 ( \mem[7][0] ) , 
    .A2 ( \mem[4][0] ) , .A4 ( \mem[6][0] ) , .S0 ( HFSNET_17 ) , 
    .S1 ( n214 ) , .Y ( n183 ) ) ;
AO221X1_RVT ctmTdsLR_1_160 ( .A1 ( n215 ) , .A2 ( HFSNET_17 ) , .A3 ( n216 ) , 
    .A4 ( n217 ) , .A5 ( tmp_net2 ) , .Y ( n84 ) ) ;
NAND2X0_RVT U266 ( .A1 ( rd_en ) , .A2 ( n182 ) , .Y ( n220 ) ) ;
NAND3X0_RVT ctmTdsLR_2_172 ( .A1 ( rst_n ) , .A2 ( n226 ) , .A3 ( n236 ) , 
    .Y ( tmp_net7 ) ) ;
AO222X1_RVT U268 ( .A1 ( n184 ) , .A2 ( n223 ) , .A3 ( n183 ) , .A4 ( n197 ) , 
    .A5 ( rd_data[0] ) , .A6 ( HFSNET_0 ) , .Y ( n97 ) ) ;
MUX41X1_RVT U269 ( .A1 ( \mem[1][1] ) , .A3 ( \mem[3][1] ) , 
    .A2 ( \mem[0][1] ) , .A4 ( \mem[2][1] ) , .S0 ( HFSNET_17 ) , 
    .S1 ( n214 ) , .Y ( n186 ) ) ;
MUX41X1_RVT U270 ( .A1 ( \mem[5][1] ) , .A3 ( \mem[7][1] ) , 
    .A2 ( \mem[4][1] ) , .A4 ( \mem[6][1] ) , .S0 ( HFSNET_17 ) , 
    .S1 ( n214 ) , .Y ( n185 ) ) ;
AO222X1_RVT U271 ( .A1 ( n186 ) , .A2 ( n223 ) , .A3 ( n185 ) , .A4 ( n197 ) , 
    .A5 ( rd_data[1] ) , .A6 ( HFSNET_0 ) , .Y ( n96 ) ) ;
MUX41X1_RVT U272 ( .A1 ( \mem[1][2] ) , .A3 ( \mem[3][2] ) , 
    .A2 ( \mem[0][2] ) , .A4 ( \mem[2][2] ) , .S0 ( HFSNET_17 ) , 
    .S1 ( n214 ) , .Y ( n188 ) ) ;
MUX41X1_RVT U273 ( .A1 ( \mem[5][2] ) , .A3 ( \mem[7][2] ) , 
    .A2 ( \mem[4][2] ) , .A4 ( \mem[6][2] ) , .S0 ( HFSNET_17 ) , 
    .S1 ( n214 ) , .Y ( n187 ) ) ;
AO222X1_RVT U274 ( .A1 ( n188 ) , .A2 ( n223 ) , .A3 ( n187 ) , .A4 ( n197 ) , 
    .A5 ( rd_data[2] ) , .A6 ( HFSNET_0 ) , .Y ( n95 ) ) ;
MUX41X1_RVT U275 ( .A1 ( \mem[1][3] ) , .A3 ( \mem[3][3] ) , 
    .A2 ( \mem[0][3] ) , .A4 ( \mem[2][3] ) , .S0 ( HFSNET_17 ) , 
    .S1 ( n214 ) , .Y ( n190 ) ) ;
MUX41X1_RVT U276 ( .A1 ( \mem[5][3] ) , .A3 ( \mem[7][3] ) , 
    .A2 ( \mem[4][3] ) , .A4 ( \mem[6][3] ) , .S0 ( HFSNET_17 ) , 
    .S1 ( n214 ) , .Y ( n189 ) ) ;
AO222X1_RVT U277 ( .A1 ( n190 ) , .A2 ( n223 ) , .A3 ( n189 ) , .A4 ( n197 ) , 
    .A5 ( rd_data[3] ) , .A6 ( HFSNET_0 ) , .Y ( n94 ) ) ;
MUX41X1_RVT U278 ( .A1 ( \mem[1][4] ) , .A3 ( \mem[3][4] ) , 
    .A2 ( \mem[0][4] ) , .A4 ( \mem[2][4] ) , .S0 ( HFSNET_17 ) , 
    .S1 ( n214 ) , .Y ( n192 ) ) ;
MUX41X1_RVT U279 ( .A1 ( \mem[5][4] ) , .A3 ( \mem[7][4] ) , 
    .A2 ( \mem[4][4] ) , .A4 ( \mem[6][4] ) , .S0 ( HFSNET_17 ) , 
    .S1 ( n214 ) , .Y ( n191 ) ) ;
AO222X1_RVT U280 ( .A1 ( n192 ) , .A2 ( n223 ) , .A3 ( n191 ) , .A4 ( n197 ) , 
    .A5 ( rd_data[4] ) , .A6 ( HFSNET_0 ) , .Y ( n93 ) ) ;
MUX41X1_RVT U281 ( .A1 ( \mem[1][5] ) , .A3 ( \mem[3][5] ) , 
    .A2 ( \mem[0][5] ) , .A4 ( \mem[2][5] ) , .S0 ( HFSNET_17 ) , 
    .S1 ( n214 ) , .Y ( n194 ) ) ;
MUX41X1_RVT U282 ( .A1 ( \mem[5][5] ) , .A3 ( \mem[7][5] ) , 
    .A2 ( \mem[4][5] ) , .A4 ( \mem[6][5] ) , .S0 ( HFSNET_17 ) , 
    .S1 ( n214 ) , .Y ( n193 ) ) ;
AO222X1_RVT U283 ( .A1 ( n194 ) , .A2 ( n223 ) , .A3 ( n193 ) , .A4 ( n197 ) , 
    .A5 ( rd_data[5] ) , .A6 ( HFSNET_0 ) , .Y ( n92 ) ) ;
MUX41X1_RVT U284 ( .A1 ( \mem[1][6] ) , .A3 ( \mem[3][6] ) , 
    .A2 ( \mem[0][6] ) , .A4 ( \mem[2][6] ) , .S0 ( HFSNET_17 ) , 
    .S1 ( n214 ) , .Y ( n196 ) ) ;
MUX41X1_RVT U285 ( .A1 ( \mem[5][6] ) , .A3 ( \mem[7][6] ) , 
    .A2 ( \mem[4][6] ) , .A4 ( \mem[6][6] ) , .S0 ( HFSNET_17 ) , 
    .S1 ( n214 ) , .Y ( n195 ) ) ;
AO222X1_RVT U286 ( .A1 ( n196 ) , .A2 ( n223 ) , .A3 ( n195 ) , .A4 ( n197 ) , 
    .A5 ( rd_data[6] ) , .A6 ( HFSNET_0 ) , .Y ( n91 ) ) ;
MUX41X1_RVT U287 ( .A1 ( \mem[1][7] ) , .A3 ( \mem[3][7] ) , 
    .A2 ( \mem[0][7] ) , .A4 ( \mem[2][7] ) , .S0 ( HFSNET_17 ) , 
    .S1 ( n214 ) , .Y ( n199 ) ) ;
MUX41X1_RVT U288 ( .A1 ( \mem[5][7] ) , .A3 ( \mem[7][7] ) , 
    .A2 ( \mem[4][7] ) , .A4 ( \mem[6][7] ) , .S0 ( HFSNET_17 ) , 
    .S1 ( n214 ) , .Y ( n198 ) ) ;
AO222X1_RVT U289 ( .A1 ( n199 ) , .A2 ( n223 ) , .A3 ( n198 ) , .A4 ( n197 ) , 
    .A5 ( rd_data[7] ) , .A6 ( HFSNET_0 ) , .Y ( n90 ) ) ;
INVX2_RVT ctmTdsLR_1_165 ( .A ( tmp_net4 ) , .Y ( n217 ) ) ;
AO22X1_RVT U291 ( .A1 ( n226 ) , .A2 ( n217 ) , .A3 ( n225 ) , .A4 ( n215 ) , 
    .Y ( n212 ) ) ;
INVX0_RVT U292 ( .A ( n212 ) , .Y ( n213 ) ) ;
NAND4X0_RVT U293 ( .A1 ( count[0] ) , .A2 ( count[2] ) , .A3 ( count[1] ) , 
    .A4 ( n200 ) , .Y ( n201 ) ) ;
NAND3X0_RVT U294 ( .A1 ( n202 ) , .A2 ( rst_n ) , .A3 ( n201 ) , .Y ( n203 ) ) ;
NAND2X0_RVT U295 ( .A1 ( n213 ) , .A2 ( n203 ) , .Y ( n204 ) ) ;
OA222X1_RVT U296 ( .A1 ( count[3] ) , .A2 ( count[2] ) , .A3 ( count[3] ) , 
    .A4 ( n205 ) , .A5 ( n235 ) , .A6 ( n204 ) , .Y ( n89 ) ) ;
AO21X1_RVT U297 ( .A1 ( count[0] ) , .A2 ( n217 ) , .A3 ( n212 ) , 
    .Y ( n209 ) ) ;
OA222X1_RVT U298 ( .A1 ( n232 ) , .A2 ( rst_n ) , .A3 ( n232 ) , 
    .A4 ( n231 ) , .A5 ( n215 ) , .A6 ( count[1] ) , .Y ( n208 ) ) ;
AO22X1_RVT U299 ( .A1 ( n217 ) , .A2 ( n206 ) , .A3 ( n205 ) , .A4 ( n234 ) , 
    .Y ( n207 ) ) ;
AO221X1_RVT U300 ( .A1 ( count[2] ) , .A2 ( n209 ) , .A3 ( count[2] ) , 
    .A4 ( n208 ) , .A5 ( n207 ) , .Y ( n88 ) ) ;
AO21X1_RVT U301 ( .A1 ( n215 ) , .A2 ( n231 ) , .A3 ( n209 ) , .Y ( n211 ) ) ;
OA221X1_RVT U302 ( .A1 ( count[0] ) , .A2 ( n217 ) , .A3 ( n231 ) , 
    .A4 ( n215 ) , .A5 ( n213 ) , .Y ( n210 ) ) ;
AO22X1_RVT U303 ( .A1 ( count[1] ) , .A2 ( n211 ) , .A3 ( n232 ) , 
    .A4 ( n210 ) , .Y ( n87 ) ) ;
OA222X1_RVT U304 ( .A1 ( count[0] ) , .A2 ( rst_n ) , .A3 ( count[0] ) , 
    .A4 ( n213 ) , .A5 ( n212 ) , .A6 ( n231 ) , .Y ( n86 ) ) ;
AO22X1_RVT U305 ( .A1 ( rd_ptr[0] ) , .A2 ( HFSNET_0 ) , .A3 ( n214 ) , 
    .A4 ( n217 ) , .Y ( n85 ) ) ;
NAND3X0_RVT ctmTdsLR_2_166 ( .A1 ( rst_n ) , .A2 ( rd_en ) , .A3 ( n182 ) , 
    .Y ( tmp_net4 ) ) ;
NOR2X0_RVT U307 ( .A1 ( n214 ) , .A2 ( HFSNET_17 ) , .Y ( n216 ) ) ;
NAND2X0_RVT ctmTdsLR_2_168 ( .A1 ( n217 ) , .A2 ( n238 ) , .Y ( tmp_net5 ) ) ;
NAND2X0_RVT U309 ( .A1 ( HFSNET_17 ) , .A2 ( rd_ptr[0] ) , .Y ( n221 ) ) ;
INVX0_RVT gre_a_INV_59_inst_182 ( .A ( n221 ) , .Y ( gre_a_INV_59_0 ) ) ;
OA221X1_RVT U313 ( .A1 ( wr_ptr[0] ) , .A2 ( n226 ) , .A3 ( n236 ) , 
    .A4 ( n225 ) , .A5 ( rst_n ) , .Y ( n82 ) ) ;
NAND2X0_RVT U314 ( .A1 ( n226 ) , .A2 ( wr_ptr[0] ) , .Y ( n227 ) ) ;
OA221X1_RVT U315 ( .A1 ( n228 ) , .A2 ( n227 ) , .A3 ( n228 ) , 
    .A4 ( wr_ptr[1] ) , .A5 ( rst_n ) , .Y ( n81 ) ) ;
OA221X1_RVT U316 ( .A1 ( n230 ) , .A2 ( wr_ptr[2] ) , .A3 ( n229 ) , 
    .A4 ( n237 ) , .A5 ( rst_n ) , .Y ( n80 ) ) ;
NBUFFX2_RVT HFSBUF_284_0 ( .A ( n215 ) , .Y ( HFSNET_0 ) ) ;
NBUFFX2_RVT HFSBUF_701_2 ( .A ( n165 ) , .Y ( HFSNET_2 ) ) ;
NBUFFX2_RVT HFSBUF_707_4 ( .A ( n167 ) , .Y ( HFSNET_4 ) ) ;
NBUFFX2_RVT HFSBUF_774_6 ( .A ( n169 ) , .Y ( HFSNET_6 ) ) ;
NBUFFX2_RVT HFSBUF_703_8 ( .A ( n171 ) , .Y ( HFSNET_8 ) ) ;
NBUFFX2_RVT HFSBUF_773_10 ( .A ( n173 ) , .Y ( HFSNET_10 ) ) ;
NBUFFX2_RVT HFSBUF_632_12 ( .A ( n175 ) , .Y ( HFSNET_12 ) ) ;
NBUFFX2_RVT HFSBUF_728_14 ( .A ( n177 ) , .Y ( HFSNET_14 ) ) ;
NBUFFX2_RVT HFSBUF_523_16 ( .A ( n180 ) , .Y ( HFSNET_16 ) ) ;
NBUFFX4_RVT ZCTSBUF_1743_18 ( .A ( clk ) , .Y ( ZCTSNET_0 ) ) ;
NBUFFX8_RVT ctosc_gls_inst_123 ( .A ( clk ) , .Y ( ctosc_gls_0 ) ) ;
INVX2_RVT ctmTdsLR_1_158 ( .A ( tmp_net0 ) , .Y ( n197 ) ) ;
NAND2X0_RVT ctmTdsLR_2_159 ( .A1 ( n217 ) , .A2 ( rd_ptr[2] ) , 
    .Y ( tmp_net0 ) ) ;
INVX0_RVT ctmTdsLR_2_161 ( .A ( tmp_net1 ) , .Y ( tmp_net2 ) ) ;
NAND3X0_RVT ctmTdsLR_3_162 ( .A1 ( rst_n ) , .A2 ( n214 ) , 
    .A3 ( HFSNET_17 ) , .Y ( tmp_net1 ) ) ;
INVX0_RVT ctmTdsLR_1_163 ( .A ( tmp_net3 ) , .Y ( n205 ) ) ;
NAND4X0_RVT ctmTdsLR_2_164 ( .A1 ( n215 ) , .A2 ( n226 ) , .A3 ( count[0] ) , 
    .A4 ( count[1] ) , .Y ( tmp_net3 ) ) ;
INVX0_RVT ctmTdsLR_1_169 ( .A ( tmp_net6 ) , .Y ( n215 ) ) ;
NAND2X0_RVT ctmTdsLR_2_170 ( .A1 ( rst_n ) , .A2 ( n220 ) , .Y ( tmp_net6 ) ) ;
INVX0_RVT ctmTdsLR_1_173 ( .A ( tmp_net8 ) , .Y ( n228 ) ) ;
NAND4X0_RVT ctmTdsLR_2_174 ( .A1 ( rst_n ) , .A2 ( n226 ) , 
    .A3 ( wr_ptr[0] ) , .A4 ( n233 ) , .Y ( tmp_net8 ) ) ;
NAND2X0_RVT ctmTdsLR_3_177 ( .A1 ( gre_a_INV_59_0 ) , .A2 ( tmp_net10 ) , 
    .Y ( tmp_net11 ) ) ;
INVX0_RVT ctmTdsLR_5_179 ( .A ( n220 ) , .Y ( tmp_net10 ) ) ;
NAND2X0_RVT ctmTdsLR_6_180 ( .A1 ( n223 ) , .A2 ( gre_a_INV_59_0 ) , 
    .Y ( tmp_net13 ) ) ;
endmodule


