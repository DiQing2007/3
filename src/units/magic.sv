import structures::mem_store_type_t;
import structures::NO_STORE;
import structures::STORE_BYTE;
import structures::STORE_HALF;
import structures::STORE_WORD;
import configurations::MAGIC_BASE_ADDR;

module magic (
    output logic            [63:0] magic_out,
    input  logic                   clock,
    input  logic                   reset,
    input  logic                   enable,
    input  logic            [63:0] addr,
    input  mem_store_type_t        mem_store_type,
    input  logic            [63:0] w_data,
    output logic                   taken
);
    logic [63:0] buffer;
    logic [ 2:0] i;

    always_comb begin
        magic_out = buffer;
    end

    always_ff @(posedge clock or posedge reset) begin
        if (reset) begin
            buffer <= 64'h0;
            i <= 3'h0;
        end else if (enable & (addr >= MAGIC_BASE_ADDR && addr < MAGIC_BASE_ADDR + 8)) begin
            if (|mem_store_type) begin
                buffer[(i*16)+15-:16] <= w_data[15:0];
                i <= i + 1;
            end
            taken <= 1'b1;
        end else begin
            taken <= 1'b0;
        end
    end
endmodule
