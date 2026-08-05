`timescale 1ns/1ps
module sync_fifo #(
    parameter W = 8,
    parameter D = 8
)(
    input  wire             clk,
    input  wire             rst_n,     // active-low synchronous reset
    input  wire             wr_en,
    input  wire             rd_en,
    input  wire [W-1:0]     wr_data,
    output reg  [W-1:0]     rd_data,
    output wire             full,
    output wire             empty
);

    localparam ADDR_W = $clog2(D);

    reg [W-1:0] mem [0:D-1];
    reg [ADDR_W-1:0] wr_ptr;
    reg [ADDR_W-1:0] rd_ptr;
    reg [ADDR_W:0]   count;

    assign empty = (count == 0);
    assign full  = (count == D);

    always @(posedge clk) begin
        if (!rst_n) begin
            wr_ptr  <= 0;
            rd_ptr  <= 0;
            count   <= 0;
            rd_data <= 0;
        end else begin

            // WRITE
            if (wr_en && !full) begin
                mem[wr_ptr] <= wr_data;
                wr_ptr <= wr_ptr + 1'b1;
            end

            // READ
            if (rd_en && !empty) begin
                rd_data <= mem[rd_ptr];
                rd_ptr <= rd_ptr + 1'b1;
            end

            // COUNT UPDATE
            case ({wr_en && !full, rd_en && !empty})
                2'b10: count <= count + 1'b1;
                2'b01: count <= count - 1'b1;
                default: count <= count;
            endcase
        end
    end

endmodule

