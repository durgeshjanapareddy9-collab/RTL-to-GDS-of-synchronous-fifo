/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : X-2025.06-SP2
// Date      : Wed May 27 02:49:19 2026
/////////////////////////////////////////////////////////////


module sync_fifo ( clk, rst_n, wr_en, rd_en, wr_data, rd_data, full, empty );
  input [7:0] wr_data;
  output [7:0] rd_data;
  input clk, rst_n, wr_en, rd_en;
  output full, empty;
  wire   \mem[0][7] , \mem[0][6] , \mem[0][5] , \mem[0][4] , \mem[0][3] ,
         \mem[0][2] , \mem[0][1] , \mem[0][0] , \mem[1][7] , \mem[1][6] ,
         \mem[1][5] , \mem[1][4] , \mem[1][3] , \mem[1][2] , \mem[1][1] ,
         \mem[1][0] , \mem[2][7] , \mem[2][6] , \mem[2][5] , \mem[2][4] ,
         \mem[2][3] , \mem[2][2] , \mem[2][1] , \mem[2][0] , \mem[3][7] ,
         \mem[3][6] , \mem[3][5] , \mem[3][4] , \mem[3][3] , \mem[3][2] ,
         \mem[3][1] , \mem[3][0] , \mem[4][7] , \mem[4][6] , \mem[4][5] ,
         \mem[4][4] , \mem[4][3] , \mem[4][2] , \mem[4][1] , \mem[4][0] ,
         \mem[5][7] , \mem[5][6] , \mem[5][5] , \mem[5][4] , \mem[5][3] ,
         \mem[5][2] , \mem[5][1] , \mem[5][0] , \mem[6][7] , \mem[6][6] ,
         \mem[6][5] , \mem[6][4] , \mem[6][3] , \mem[6][2] , \mem[6][1] ,
         \mem[6][0] , \mem[7][7] , \mem[7][6] , \mem[7][5] , \mem[7][4] ,
         \mem[7][3] , \mem[7][2] , \mem[7][1] , \mem[7][0] , n80, n81, n82,
         n83, n84, n85, n86, n87, n88, n89, n90, n91, n92, n93, n94, n95, n96,
         n97, n98, n99, n100, n101, n102, n103, n104, n105, n106, n107, n108,
         n109, n110, n111, n112, n113, n114, n115, n116, n117, n118, n119,
         n120, n121, n122, n123, n124, n125, n126, n127, n128, n129, n130,
         n131, n132, n133, n134, n135, n136, n137, n138, n139, n140, n141,
         n142, n143, n144, n145, n146, n147, n148, n149, n150, n151, n152,
         n153, n154, n155, n156, n157, n158, n159, n160, n161, n164, n165,
         n166, n167, n168, n169, n170, n171, n172, n173, n174, n175, n176,
         n177, n178, n179, n180, n181, n182, n183, n184, n185, n186, n187,
         n188, n189, n190, n191, n192, n193, n194, n195, n196, n197, n198,
         n199, n200, n201, n202, n203, n204, n205, n206, n207, n208, n209,
         n210, n211, n212, n213, n214, n215, n216, n217, n218, n219, n220,
         n221, n222, n223, n224, n225, n226, n227, n228, n229, n230, n231,
         n232, n233, n234, n235, n236, n237, n238;
  wire   [3:0] count;
  wire   [2:0] wr_ptr;
  wire   [2:0] rd_ptr;

  DFFX1_RVT \count_reg[0]  ( .D(n86), .CLK(clk), .Q(count[0]), .QN(n231) );
  DFFX1_RVT \count_reg[1]  ( .D(n87), .CLK(clk), .Q(count[1]), .QN(n232) );
  DFFX1_RVT \count_reg[2]  ( .D(n88), .CLK(clk), .Q(count[2]), .QN(n234) );
  DFFX1_RVT \count_reg[3]  ( .D(n89), .CLK(clk), .Q(count[3]), .QN(n235) );
  DFFX1_RVT \rd_ptr_reg[0]  ( .D(n85), .CLK(clk), .Q(rd_ptr[0]) );
  DFFX1_RVT \rd_ptr_reg[1]  ( .D(n84), .CLK(clk), .Q(rd_ptr[1]) );
  DFFX1_RVT \rd_ptr_reg[2]  ( .D(n83), .CLK(clk), .Q(rd_ptr[2]), .QN(n238) );
  DFFX1_RVT \wr_ptr_reg[0]  ( .D(n82), .CLK(clk), .Q(wr_ptr[0]), .QN(n236) );
  DFFX1_RVT \wr_ptr_reg[1]  ( .D(n81), .CLK(clk), .Q(wr_ptr[1]), .QN(n233) );
  DFFX1_RVT \wr_ptr_reg[2]  ( .D(n80), .CLK(clk), .Q(wr_ptr[2]), .QN(n237) );
  DFFX1_RVT \mem_reg[0][7]  ( .D(n98), .CLK(clk), .Q(\mem[0][7] ) );
  DFFX1_RVT \mem_reg[0][6]  ( .D(n104), .CLK(clk), .Q(\mem[0][6] ) );
  DFFX1_RVT \mem_reg[0][5]  ( .D(n103), .CLK(clk), .Q(\mem[0][5] ) );
  DFFX1_RVT \mem_reg[0][4]  ( .D(n102), .CLK(clk), .Q(\mem[0][4] ) );
  DFFX1_RVT \mem_reg[0][3]  ( .D(n101), .CLK(clk), .Q(\mem[0][3] ) );
  DFFX1_RVT \mem_reg[0][2]  ( .D(n100), .CLK(clk), .Q(\mem[0][2] ) );
  DFFX1_RVT \mem_reg[0][1]  ( .D(n99), .CLK(clk), .Q(\mem[0][1] ) );
  DFFX1_RVT \mem_reg[0][0]  ( .D(n105), .CLK(clk), .Q(\mem[0][0] ) );
  DFFX1_RVT \mem_reg[1][7]  ( .D(n106), .CLK(clk), .Q(\mem[1][7] ) );
  DFFX1_RVT \mem_reg[1][6]  ( .D(n112), .CLK(clk), .Q(\mem[1][6] ) );
  DFFX1_RVT \mem_reg[1][5]  ( .D(n111), .CLK(clk), .Q(\mem[1][5] ) );
  DFFX1_RVT \mem_reg[1][4]  ( .D(n110), .CLK(clk), .Q(\mem[1][4] ) );
  DFFX1_RVT \mem_reg[1][3]  ( .D(n109), .CLK(clk), .Q(\mem[1][3] ) );
  DFFX1_RVT \mem_reg[1][2]  ( .D(n108), .CLK(clk), .Q(\mem[1][2] ) );
  DFFX1_RVT \mem_reg[1][1]  ( .D(n107), .CLK(clk), .Q(\mem[1][1] ) );
  DFFX1_RVT \mem_reg[1][0]  ( .D(n113), .CLK(clk), .Q(\mem[1][0] ) );
  DFFX1_RVT \mem_reg[2][7]  ( .D(n114), .CLK(clk), .Q(\mem[2][7] ) );
  DFFX1_RVT \mem_reg[2][6]  ( .D(n120), .CLK(clk), .Q(\mem[2][6] ) );
  DFFX1_RVT \mem_reg[2][5]  ( .D(n119), .CLK(clk), .Q(\mem[2][5] ) );
  DFFX1_RVT \mem_reg[2][4]  ( .D(n118), .CLK(clk), .Q(\mem[2][4] ) );
  DFFX1_RVT \mem_reg[2][3]  ( .D(n117), .CLK(clk), .Q(\mem[2][3] ) );
  DFFX1_RVT \mem_reg[2][2]  ( .D(n116), .CLK(clk), .Q(\mem[2][2] ) );
  DFFX1_RVT \mem_reg[2][1]  ( .D(n115), .CLK(clk), .Q(\mem[2][1] ) );
  DFFX1_RVT \mem_reg[2][0]  ( .D(n121), .CLK(clk), .Q(\mem[2][0] ) );
  DFFX1_RVT \mem_reg[3][7]  ( .D(n122), .CLK(clk), .Q(\mem[3][7] ) );
  DFFX1_RVT \mem_reg[3][6]  ( .D(n128), .CLK(clk), .Q(\mem[3][6] ) );
  DFFX1_RVT \mem_reg[3][5]  ( .D(n127), .CLK(clk), .Q(\mem[3][5] ) );
  DFFX1_RVT \mem_reg[3][4]  ( .D(n126), .CLK(clk), .Q(\mem[3][4] ) );
  DFFX1_RVT \mem_reg[3][3]  ( .D(n125), .CLK(clk), .Q(\mem[3][3] ) );
  DFFX1_RVT \mem_reg[3][2]  ( .D(n124), .CLK(clk), .Q(\mem[3][2] ) );
  DFFX1_RVT \mem_reg[3][1]  ( .D(n123), .CLK(clk), .Q(\mem[3][1] ) );
  DFFX1_RVT \mem_reg[3][0]  ( .D(n129), .CLK(clk), .Q(\mem[3][0] ) );
  DFFX1_RVT \mem_reg[4][7]  ( .D(n130), .CLK(clk), .Q(\mem[4][7] ) );
  DFFX1_RVT \mem_reg[4][6]  ( .D(n136), .CLK(clk), .Q(\mem[4][6] ) );
  DFFX1_RVT \mem_reg[4][5]  ( .D(n135), .CLK(clk), .Q(\mem[4][5] ) );
  DFFX1_RVT \mem_reg[4][4]  ( .D(n134), .CLK(clk), .Q(\mem[4][4] ) );
  DFFX1_RVT \mem_reg[4][3]  ( .D(n133), .CLK(clk), .Q(\mem[4][3] ) );
  DFFX1_RVT \mem_reg[4][2]  ( .D(n132), .CLK(clk), .Q(\mem[4][2] ) );
  DFFX1_RVT \mem_reg[4][1]  ( .D(n131), .CLK(clk), .Q(\mem[4][1] ) );
  DFFX1_RVT \mem_reg[4][0]  ( .D(n137), .CLK(clk), .Q(\mem[4][0] ) );
  DFFX1_RVT \mem_reg[5][7]  ( .D(n138), .CLK(clk), .Q(\mem[5][7] ) );
  DFFX1_RVT \mem_reg[5][6]  ( .D(n144), .CLK(clk), .Q(\mem[5][6] ) );
  DFFX1_RVT \mem_reg[5][5]  ( .D(n143), .CLK(clk), .Q(\mem[5][5] ) );
  DFFX1_RVT \mem_reg[5][4]  ( .D(n142), .CLK(clk), .Q(\mem[5][4] ) );
  DFFX1_RVT \mem_reg[5][3]  ( .D(n141), .CLK(clk), .Q(\mem[5][3] ) );
  DFFX1_RVT \mem_reg[5][2]  ( .D(n140), .CLK(clk), .Q(\mem[5][2] ) );
  DFFX1_RVT \mem_reg[5][1]  ( .D(n139), .CLK(clk), .Q(\mem[5][1] ) );
  DFFX1_RVT \mem_reg[5][0]  ( .D(n145), .CLK(clk), .Q(\mem[5][0] ) );
  DFFX1_RVT \mem_reg[6][7]  ( .D(n146), .CLK(clk), .Q(\mem[6][7] ) );
  DFFX1_RVT \mem_reg[6][6]  ( .D(n152), .CLK(clk), .Q(\mem[6][6] ) );
  DFFX1_RVT \mem_reg[6][5]  ( .D(n151), .CLK(clk), .Q(\mem[6][5] ) );
  DFFX1_RVT \mem_reg[6][4]  ( .D(n150), .CLK(clk), .Q(\mem[6][4] ) );
  DFFX1_RVT \mem_reg[6][3]  ( .D(n149), .CLK(clk), .Q(\mem[6][3] ) );
  DFFX1_RVT \mem_reg[6][2]  ( .D(n148), .CLK(clk), .Q(\mem[6][2] ) );
  DFFX1_RVT \mem_reg[6][1]  ( .D(n147), .CLK(clk), .Q(\mem[6][1] ) );
  DFFX1_RVT \mem_reg[6][0]  ( .D(n153), .CLK(clk), .Q(\mem[6][0] ) );
  DFFX1_RVT \mem_reg[7][7]  ( .D(n154), .CLK(clk), .Q(\mem[7][7] ) );
  DFFX1_RVT \rd_data_reg[7]  ( .D(n90), .CLK(clk), .Q(rd_data[7]) );
  DFFX1_RVT \mem_reg[7][6]  ( .D(n160), .CLK(clk), .Q(\mem[7][6] ) );
  DFFX1_RVT \rd_data_reg[6]  ( .D(n91), .CLK(clk), .Q(rd_data[6]) );
  DFFX1_RVT \mem_reg[7][5]  ( .D(n159), .CLK(clk), .Q(\mem[7][5] ) );
  DFFX1_RVT \rd_data_reg[5]  ( .D(n92), .CLK(clk), .Q(rd_data[5]) );
  DFFX1_RVT \mem_reg[7][4]  ( .D(n158), .CLK(clk), .Q(\mem[7][4] ) );
  DFFX1_RVT \rd_data_reg[4]  ( .D(n93), .CLK(clk), .Q(rd_data[4]) );
  DFFX1_RVT \mem_reg[7][3]  ( .D(n157), .CLK(clk), .Q(\mem[7][3] ) );
  DFFX1_RVT \rd_data_reg[3]  ( .D(n94), .CLK(clk), .Q(rd_data[3]) );
  DFFX1_RVT \mem_reg[7][2]  ( .D(n156), .CLK(clk), .Q(\mem[7][2] ) );
  DFFX1_RVT \rd_data_reg[2]  ( .D(n95), .CLK(clk), .Q(rd_data[2]) );
  DFFX1_RVT \mem_reg[7][1]  ( .D(n155), .CLK(clk), .Q(\mem[7][1] ) );
  DFFX1_RVT \rd_data_reg[1]  ( .D(n96), .CLK(clk), .Q(rd_data[1]) );
  DFFX1_RVT \mem_reg[7][0]  ( .D(n161), .CLK(clk), .Q(\mem[7][0] ) );
  DFFX1_RVT \rd_data_reg[0]  ( .D(n97), .CLK(clk), .Q(rd_data[0]) );
  INVX8_RVT U166 ( .A(rd_ptr[0]), .Y(n214) );
  INVX0_RVT U167 ( .A(rd_en), .Y(n200) );
  INVX0_RVT U168 ( .A(n165), .Y(n166) );
  INVX0_RVT U169 ( .A(n169), .Y(n170) );
  INVX0_RVT U170 ( .A(n180), .Y(n181) );
  NAND3X0_RVT U171 ( .A1(n234), .A2(n231), .A3(n232), .Y(n202) );
  INVX0_RVT U172 ( .A(n202), .Y(n206) );
  NAND2X0_RVT U173 ( .A1(n206), .A2(count[3]), .Y(n164) );
  INVX0_RVT U174 ( .A(n164), .Y(full) );
  NAND2X0_RVT U175 ( .A1(n206), .A2(n235), .Y(n182) );
  INVX0_RVT U176 ( .A(n182), .Y(empty) );
  NAND2X0_RVT U177 ( .A1(wr_en), .A2(n164), .Y(n225) );
  INVX0_RVT U178 ( .A(n225), .Y(n226) );
  NAND3X0_RVT U179 ( .A1(n226), .A2(wr_ptr[0]), .A3(wr_ptr[1]), .Y(n229) );
  INVX0_RVT U180 ( .A(n229), .Y(n230) );
  NAND3X0_RVT U181 ( .A1(rst_n), .A2(n230), .A3(wr_ptr[2]), .Y(n165) );
  AO22X1_RVT U182 ( .A1(n166), .A2(wr_data[0]), .A3(n165), .A4(\mem[7][0] ), 
        .Y(n161) );
  AO22X1_RVT U183 ( .A1(n166), .A2(wr_data[6]), .A3(n165), .A4(\mem[7][6] ), 
        .Y(n160) );
  AO22X1_RVT U184 ( .A1(n166), .A2(wr_data[5]), .A3(n165), .A4(\mem[7][5] ), 
        .Y(n159) );
  AO22X1_RVT U185 ( .A1(n166), .A2(wr_data[4]), .A3(n165), .A4(\mem[7][4] ), 
        .Y(n158) );
  AO22X1_RVT U186 ( .A1(n166), .A2(wr_data[3]), .A3(n165), .A4(\mem[7][3] ), 
        .Y(n157) );
  AO22X1_RVT U187 ( .A1(n166), .A2(wr_data[2]), .A3(n165), .A4(\mem[7][2] ), 
        .Y(n156) );
  AO22X1_RVT U188 ( .A1(n166), .A2(wr_data[1]), .A3(n165), .A4(\mem[7][1] ), 
        .Y(n155) );
  AO22X1_RVT U189 ( .A1(n166), .A2(wr_data[7]), .A3(n165), .A4(\mem[7][7] ), 
        .Y(n154) );
  AND3X1_RVT U190 ( .A1(rst_n), .A2(n226), .A3(n236), .Y(n179) );
  NAND3X0_RVT U191 ( .A1(wr_ptr[1]), .A2(wr_ptr[2]), .A3(n179), .Y(n167) );
  INVX0_RVT U192 ( .A(n167), .Y(n168) );
  AO22X1_RVT U193 ( .A1(n168), .A2(wr_data[0]), .A3(n167), .A4(\mem[6][0] ), 
        .Y(n153) );
  AO22X1_RVT U194 ( .A1(n168), .A2(wr_data[6]), .A3(n167), .A4(\mem[6][6] ), 
        .Y(n152) );
  AO22X1_RVT U195 ( .A1(n168), .A2(wr_data[5]), .A3(n167), .A4(\mem[6][5] ), 
        .Y(n151) );
  AO22X1_RVT U196 ( .A1(n168), .A2(wr_data[4]), .A3(n167), .A4(\mem[6][4] ), 
        .Y(n150) );
  AO22X1_RVT U197 ( .A1(n168), .A2(wr_data[3]), .A3(n167), .A4(\mem[6][3] ), 
        .Y(n149) );
  AO22X1_RVT U198 ( .A1(n168), .A2(wr_data[2]), .A3(n167), .A4(\mem[6][2] ), 
        .Y(n148) );
  AO22X1_RVT U199 ( .A1(n168), .A2(wr_data[1]), .A3(n167), .A4(\mem[6][1] ), 
        .Y(n147) );
  AO22X1_RVT U200 ( .A1(n168), .A2(wr_data[7]), .A3(n167), .A4(\mem[6][7] ), 
        .Y(n146) );
  AND4X1_RVT U201 ( .A1(rst_n), .A2(n226), .A3(wr_ptr[0]), .A4(n233), .Y(n228)
         );
  NAND2X0_RVT U202 ( .A1(wr_ptr[2]), .A2(n228), .Y(n169) );
  AO22X1_RVT U203 ( .A1(n170), .A2(wr_data[0]), .A3(n169), .A4(\mem[5][0] ), 
        .Y(n145) );
  AO22X1_RVT U204 ( .A1(n170), .A2(wr_data[6]), .A3(n169), .A4(\mem[5][6] ), 
        .Y(n144) );
  AO22X1_RVT U205 ( .A1(n170), .A2(wr_data[5]), .A3(n169), .A4(\mem[5][5] ), 
        .Y(n143) );
  AO22X1_RVT U206 ( .A1(n170), .A2(wr_data[4]), .A3(n169), .A4(\mem[5][4] ), 
        .Y(n142) );
  AO22X1_RVT U207 ( .A1(n170), .A2(wr_data[3]), .A3(n169), .A4(\mem[5][3] ), 
        .Y(n141) );
  AO22X1_RVT U208 ( .A1(n170), .A2(wr_data[2]), .A3(n169), .A4(\mem[5][2] ), 
        .Y(n140) );
  AO22X1_RVT U209 ( .A1(n170), .A2(wr_data[1]), .A3(n169), .A4(\mem[5][1] ), 
        .Y(n139) );
  AO22X1_RVT U210 ( .A1(n170), .A2(wr_data[7]), .A3(n169), .A4(\mem[5][7] ), 
        .Y(n138) );
  NAND3X0_RVT U211 ( .A1(wr_ptr[2]), .A2(n179), .A3(n233), .Y(n171) );
  INVX0_RVT U212 ( .A(n171), .Y(n172) );
  AO22X1_RVT U213 ( .A1(n172), .A2(wr_data[0]), .A3(n171), .A4(\mem[4][0] ), 
        .Y(n137) );
  AO22X1_RVT U214 ( .A1(n172), .A2(wr_data[6]), .A3(n171), .A4(\mem[4][6] ), 
        .Y(n136) );
  AO22X1_RVT U215 ( .A1(n172), .A2(wr_data[5]), .A3(n171), .A4(\mem[4][5] ), 
        .Y(n135) );
  AO22X1_RVT U216 ( .A1(n172), .A2(wr_data[4]), .A3(n171), .A4(\mem[4][4] ), 
        .Y(n134) );
  AO22X1_RVT U217 ( .A1(n172), .A2(wr_data[3]), .A3(n171), .A4(\mem[4][3] ), 
        .Y(n133) );
  AO22X1_RVT U218 ( .A1(n172), .A2(wr_data[2]), .A3(n171), .A4(\mem[4][2] ), 
        .Y(n132) );
  AO22X1_RVT U219 ( .A1(n172), .A2(wr_data[1]), .A3(n171), .A4(\mem[4][1] ), 
        .Y(n131) );
  AO22X1_RVT U220 ( .A1(n172), .A2(wr_data[7]), .A3(n171), .A4(\mem[4][7] ), 
        .Y(n130) );
  NAND3X0_RVT U221 ( .A1(n230), .A2(rst_n), .A3(n237), .Y(n173) );
  INVX0_RVT U222 ( .A(n173), .Y(n174) );
  AO22X1_RVT U223 ( .A1(n174), .A2(wr_data[0]), .A3(n173), .A4(\mem[3][0] ), 
        .Y(n129) );
  AO22X1_RVT U224 ( .A1(n174), .A2(wr_data[6]), .A3(n173), .A4(\mem[3][6] ), 
        .Y(n128) );
  AO22X1_RVT U225 ( .A1(n174), .A2(wr_data[5]), .A3(n173), .A4(\mem[3][5] ), 
        .Y(n127) );
  AO22X1_RVT U226 ( .A1(n174), .A2(wr_data[4]), .A3(n173), .A4(\mem[3][4] ), 
        .Y(n126) );
  AO22X1_RVT U227 ( .A1(n174), .A2(wr_data[3]), .A3(n173), .A4(\mem[3][3] ), 
        .Y(n125) );
  AO22X1_RVT U228 ( .A1(n174), .A2(wr_data[2]), .A3(n173), .A4(\mem[3][2] ), 
        .Y(n124) );
  AO22X1_RVT U229 ( .A1(n174), .A2(wr_data[1]), .A3(n173), .A4(\mem[3][1] ), 
        .Y(n123) );
  AO22X1_RVT U230 ( .A1(n174), .A2(wr_data[7]), .A3(n173), .A4(\mem[3][7] ), 
        .Y(n122) );
  NAND3X0_RVT U231 ( .A1(wr_ptr[1]), .A2(n179), .A3(n237), .Y(n175) );
  INVX0_RVT U232 ( .A(n175), .Y(n176) );
  AO22X1_RVT U233 ( .A1(n176), .A2(wr_data[0]), .A3(n175), .A4(\mem[2][0] ), 
        .Y(n121) );
  AO22X1_RVT U234 ( .A1(n176), .A2(wr_data[6]), .A3(n175), .A4(\mem[2][6] ), 
        .Y(n120) );
  AO22X1_RVT U235 ( .A1(n176), .A2(wr_data[5]), .A3(n175), .A4(\mem[2][5] ), 
        .Y(n119) );
  AO22X1_RVT U236 ( .A1(n176), .A2(wr_data[4]), .A3(n175), .A4(\mem[2][4] ), 
        .Y(n118) );
  AO22X1_RVT U237 ( .A1(n176), .A2(wr_data[3]), .A3(n175), .A4(\mem[2][3] ), 
        .Y(n117) );
  AO22X1_RVT U238 ( .A1(n176), .A2(wr_data[2]), .A3(n175), .A4(\mem[2][2] ), 
        .Y(n116) );
  AO22X1_RVT U239 ( .A1(n176), .A2(wr_data[1]), .A3(n175), .A4(\mem[2][1] ), 
        .Y(n115) );
  AO22X1_RVT U240 ( .A1(n176), .A2(wr_data[7]), .A3(n175), .A4(\mem[2][7] ), 
        .Y(n114) );
  NAND2X0_RVT U241 ( .A1(n228), .A2(n237), .Y(n177) );
  INVX0_RVT U242 ( .A(n177), .Y(n178) );
  AO22X1_RVT U243 ( .A1(n178), .A2(wr_data[0]), .A3(n177), .A4(\mem[1][0] ), 
        .Y(n113) );
  AO22X1_RVT U244 ( .A1(n178), .A2(wr_data[6]), .A3(n177), .A4(\mem[1][6] ), 
        .Y(n112) );
  AO22X1_RVT U245 ( .A1(n178), .A2(wr_data[5]), .A3(n177), .A4(\mem[1][5] ), 
        .Y(n111) );
  AO22X1_RVT U246 ( .A1(n178), .A2(wr_data[4]), .A3(n177), .A4(\mem[1][4] ), 
        .Y(n110) );
  AO22X1_RVT U247 ( .A1(n178), .A2(wr_data[3]), .A3(n177), .A4(\mem[1][3] ), 
        .Y(n109) );
  AO22X1_RVT U248 ( .A1(n178), .A2(wr_data[2]), .A3(n177), .A4(\mem[1][2] ), 
        .Y(n108) );
  AO22X1_RVT U249 ( .A1(n178), .A2(wr_data[1]), .A3(n177), .A4(\mem[1][1] ), 
        .Y(n107) );
  AO22X1_RVT U250 ( .A1(n178), .A2(wr_data[7]), .A3(n177), .A4(\mem[1][7] ), 
        .Y(n106) );
  NAND3X0_RVT U251 ( .A1(n179), .A2(n233), .A3(n237), .Y(n180) );
  AO22X1_RVT U252 ( .A1(n181), .A2(wr_data[0]), .A3(n180), .A4(\mem[0][0] ), 
        .Y(n105) );
  AO22X1_RVT U253 ( .A1(n181), .A2(wr_data[6]), .A3(n180), .A4(\mem[0][6] ), 
        .Y(n104) );
  AO22X1_RVT U254 ( .A1(n181), .A2(wr_data[5]), .A3(n180), .A4(\mem[0][5] ), 
        .Y(n103) );
  AO22X1_RVT U255 ( .A1(n181), .A2(wr_data[4]), .A3(n180), .A4(\mem[0][4] ), 
        .Y(n102) );
  AO22X1_RVT U256 ( .A1(n181), .A2(wr_data[3]), .A3(n180), .A4(\mem[0][3] ), 
        .Y(n101) );
  AO22X1_RVT U257 ( .A1(n181), .A2(wr_data[2]), .A3(n180), .A4(\mem[0][2] ), 
        .Y(n100) );
  AO22X1_RVT U258 ( .A1(n181), .A2(wr_data[1]), .A3(n180), .A4(\mem[0][1] ), 
        .Y(n99) );
  AO22X1_RVT U259 ( .A1(n181), .A2(wr_data[7]), .A3(n180), .A4(\mem[0][7] ), 
        .Y(n98) );
  NBUFFX4_RVT U260 ( .A(rd_ptr[1]), .Y(n219) );
  MUX41X1_RVT U261 ( .A1(\mem[1][0] ), .A3(\mem[3][0] ), .A2(\mem[0][0] ), 
        .A4(\mem[2][0] ), .S0(n219), .S1(n214), .Y(n184) );
  AND3X1_RVT U262 ( .A1(rst_n), .A2(rd_en), .A3(n182), .Y(n217) );
  AND2X1_RVT U263 ( .A1(n217), .A2(n238), .Y(n223) );
  MUX41X1_RVT U264 ( .A1(\mem[5][0] ), .A3(\mem[7][0] ), .A2(\mem[4][0] ), 
        .A4(\mem[6][0] ), .S0(n219), .S1(n214), .Y(n183) );
  AND2X1_RVT U265 ( .A1(n217), .A2(rd_ptr[2]), .Y(n197) );
  NAND2X0_RVT U266 ( .A1(rd_en), .A2(n182), .Y(n220) );
  AND2X1_RVT U267 ( .A1(rst_n), .A2(n220), .Y(n215) );
  AO222X1_RVT U268 ( .A1(n184), .A2(n223), .A3(n183), .A4(n197), .A5(
        rd_data[0]), .A6(n215), .Y(n97) );
  MUX41X1_RVT U269 ( .A1(\mem[1][1] ), .A3(\mem[3][1] ), .A2(\mem[0][1] ), 
        .A4(\mem[2][1] ), .S0(n219), .S1(n214), .Y(n186) );
  MUX41X1_RVT U270 ( .A1(\mem[5][1] ), .A3(\mem[7][1] ), .A2(\mem[4][1] ), 
        .A4(\mem[6][1] ), .S0(n219), .S1(n214), .Y(n185) );
  AO222X1_RVT U271 ( .A1(n186), .A2(n223), .A3(n185), .A4(n197), .A5(
        rd_data[1]), .A6(n215), .Y(n96) );
  MUX41X1_RVT U272 ( .A1(\mem[1][2] ), .A3(\mem[3][2] ), .A2(\mem[0][2] ), 
        .A4(\mem[2][2] ), .S0(n219), .S1(n214), .Y(n188) );
  MUX41X1_RVT U273 ( .A1(\mem[5][2] ), .A3(\mem[7][2] ), .A2(\mem[4][2] ), 
        .A4(\mem[6][2] ), .S0(n219), .S1(n214), .Y(n187) );
  AO222X1_RVT U274 ( .A1(n188), .A2(n223), .A3(n187), .A4(n197), .A5(
        rd_data[2]), .A6(n215), .Y(n95) );
  MUX41X1_RVT U275 ( .A1(\mem[1][3] ), .A3(\mem[3][3] ), .A2(\mem[0][3] ), 
        .A4(\mem[2][3] ), .S0(n219), .S1(n214), .Y(n190) );
  MUX41X1_RVT U276 ( .A1(\mem[5][3] ), .A3(\mem[7][3] ), .A2(\mem[4][3] ), 
        .A4(\mem[6][3] ), .S0(n219), .S1(n214), .Y(n189) );
  AO222X1_RVT U277 ( .A1(n190), .A2(n223), .A3(n189), .A4(n197), .A5(
        rd_data[3]), .A6(n215), .Y(n94) );
  MUX41X1_RVT U278 ( .A1(\mem[1][4] ), .A3(\mem[3][4] ), .A2(\mem[0][4] ), 
        .A4(\mem[2][4] ), .S0(n219), .S1(n214), .Y(n192) );
  MUX41X1_RVT U279 ( .A1(\mem[5][4] ), .A3(\mem[7][4] ), .A2(\mem[4][4] ), 
        .A4(\mem[6][4] ), .S0(n219), .S1(n214), .Y(n191) );
  AO222X1_RVT U280 ( .A1(n192), .A2(n223), .A3(n191), .A4(n197), .A5(
        rd_data[4]), .A6(n215), .Y(n93) );
  MUX41X1_RVT U281 ( .A1(\mem[1][5] ), .A3(\mem[3][5] ), .A2(\mem[0][5] ), 
        .A4(\mem[2][5] ), .S0(n219), .S1(n214), .Y(n194) );
  MUX41X1_RVT U282 ( .A1(\mem[5][5] ), .A3(\mem[7][5] ), .A2(\mem[4][5] ), 
        .A4(\mem[6][5] ), .S0(n219), .S1(n214), .Y(n193) );
  AO222X1_RVT U283 ( .A1(n194), .A2(n223), .A3(n193), .A4(n197), .A5(
        rd_data[5]), .A6(n215), .Y(n92) );
  MUX41X1_RVT U284 ( .A1(\mem[1][6] ), .A3(\mem[3][6] ), .A2(\mem[0][6] ), 
        .A4(\mem[2][6] ), .S0(n219), .S1(n214), .Y(n196) );
  MUX41X1_RVT U285 ( .A1(\mem[5][6] ), .A3(\mem[7][6] ), .A2(\mem[4][6] ), 
        .A4(\mem[6][6] ), .S0(n219), .S1(n214), .Y(n195) );
  AO222X1_RVT U286 ( .A1(n196), .A2(n223), .A3(n195), .A4(n197), .A5(
        rd_data[6]), .A6(n215), .Y(n91) );
  MUX41X1_RVT U287 ( .A1(\mem[1][7] ), .A3(\mem[3][7] ), .A2(\mem[0][7] ), 
        .A4(\mem[2][7] ), .S0(n219), .S1(n214), .Y(n199) );
  MUX41X1_RVT U288 ( .A1(\mem[5][7] ), .A3(\mem[7][7] ), .A2(\mem[4][7] ), 
        .A4(\mem[6][7] ), .S0(n219), .S1(n214), .Y(n198) );
  AO222X1_RVT U289 ( .A1(n199), .A2(n223), .A3(n198), .A4(n197), .A5(
        rd_data[7]), .A6(n215), .Y(n90) );
  AND4X1_RVT U290 ( .A1(count[0]), .A2(count[1]), .A3(n226), .A4(n215), .Y(
        n205) );
  AO22X1_RVT U291 ( .A1(n226), .A2(n217), .A3(n225), .A4(n215), .Y(n212) );
  INVX0_RVT U292 ( .A(n212), .Y(n213) );
  NAND4X0_RVT U293 ( .A1(count[0]), .A2(count[2]), .A3(count[1]), .A4(n200), 
        .Y(n201) );
  NAND3X0_RVT U294 ( .A1(n202), .A2(rst_n), .A3(n201), .Y(n203) );
  NAND2X0_RVT U295 ( .A1(n213), .A2(n203), .Y(n204) );
  OA222X1_RVT U296 ( .A1(count[3]), .A2(count[2]), .A3(count[3]), .A4(n205), 
        .A5(n235), .A6(n204), .Y(n89) );
  AO21X1_RVT U297 ( .A1(count[0]), .A2(n217), .A3(n212), .Y(n209) );
  OA222X1_RVT U298 ( .A1(n232), .A2(rst_n), .A3(n232), .A4(n231), .A5(n215), 
        .A6(count[1]), .Y(n208) );
  AO22X1_RVT U299 ( .A1(n217), .A2(n206), .A3(n205), .A4(n234), .Y(n207) );
  AO221X1_RVT U300 ( .A1(count[2]), .A2(n209), .A3(count[2]), .A4(n208), .A5(
        n207), .Y(n88) );
  AO21X1_RVT U301 ( .A1(n215), .A2(n231), .A3(n209), .Y(n211) );
  OA221X1_RVT U302 ( .A1(count[0]), .A2(n217), .A3(n231), .A4(n215), .A5(n213), 
        .Y(n210) );
  AO22X1_RVT U303 ( .A1(count[1]), .A2(n211), .A3(n232), .A4(n210), .Y(n87) );
  OA222X1_RVT U304 ( .A1(count[0]), .A2(rst_n), .A3(count[0]), .A4(n213), .A5(
        n212), .A6(n231), .Y(n86) );
  AO22X1_RVT U305 ( .A1(rd_ptr[0]), .A2(n215), .A3(n214), .A4(n217), .Y(n85)
         );
  AND2X1_RVT U306 ( .A1(n219), .A2(n214), .Y(n218) );
  NOR2X0_RVT U307 ( .A1(n214), .A2(n219), .Y(n216) );
  AO222X1_RVT U308 ( .A1(rst_n), .A2(n218), .A3(n217), .A4(n216), .A5(n215), 
        .A6(n219), .Y(n84) );
  NAND2X0_RVT U309 ( .A1(n219), .A2(rd_ptr[0]), .Y(n221) );
  OA21X1_RVT U310 ( .A1(n220), .A2(n221), .A3(rst_n), .Y(n224) );
  INVX0_RVT U311 ( .A(n221), .Y(n222) );
  AO22X1_RVT U312 ( .A1(rd_ptr[2]), .A2(n224), .A3(n223), .A4(n222), .Y(n83)
         );
  OA221X1_RVT U313 ( .A1(n226), .A2(wr_ptr[0]), .A3(n225), .A4(n236), .A5(
        rst_n), .Y(n82) );
  NAND2X0_RVT U314 ( .A1(n226), .A2(wr_ptr[0]), .Y(n227) );
  OA221X1_RVT U315 ( .A1(n228), .A2(n227), .A3(n228), .A4(wr_ptr[1]), .A5(
        rst_n), .Y(n81) );
  OA221X1_RVT U316 ( .A1(n230), .A2(wr_ptr[2]), .A3(n229), .A4(n237), .A5(
        rst_n), .Y(n80) );
endmodule

