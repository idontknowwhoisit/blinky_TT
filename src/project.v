/*
 * TinyTapeout Wrapper for Andy's Blinky Design
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_idontknowwhoisit_blinky (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path
    input  wire       ena,      // always 1 when design is powered
    input  wire       clk,      // clock
    input  wire       rst_n     // reset, active low
);

    // --- Instance du module blinky ---
    wire led_signal;
    blinky my_blinky (
        .clk(clk),
        .led(led_signal)
    );

    // --- Sortie sur la première LED ---
    assign uo_out[0] = led_signal;

    // --- Les autres sorties à 0 ---
    assign uo_out[7:1] = 0;
    assign uio_out = 0;
    assign uio_oe  = 0;

    // --- Inputs inutilisés (pour éviter les warnings) ---
    wire _unused = &{ui_in, uio_in, ena, rst_n, 1'b0};

endmodule

