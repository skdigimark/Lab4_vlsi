//===========================================================
// ENGI 4054: Digital VLSI Design
// Author: Senoga Kaweesa & Edward Norquay
//===========================================================
//
// File Name : alu_top_tb.v
// Description : Testbench for the ALU top-level module.
//               Generates a clock signal and applies
//               a sequence of test vectors to verify
//               compare, shift, add, and multiply
//               operations.
//
//===========================================================

`timescale 1ns/1ps

module alu_top_tb;

    // Clock signal
    reg CLOCK_50;

    // Inputs to DUT
    reg [9:0] SW;
    reg [1:0] KEY;

    // Outputs from DUT
    wire [9:0] LEDR;

    wire [6:0] HEX0;
    wire [6:0] HEX1;
    wire [6:0] HEX2;
    wire [6:0] HEX3;
    wire [6:0] HEX4;
    wire [6:0] HEX5;

    //--------------------------------------------------------
    // Device Under Test (DUT)
    //--------------------------------------------------------

    alu_top DUT
    (
        .CLOCK_50(CLOCK_50),
        .SW(SW),
        .KEY(KEY),
        .LEDR(LEDR),
        .HEX0(HEX0),
        .HEX1(HEX1),
        .HEX2(HEX2),
        .HEX3(HEX3),
        .HEX4(HEX4),
        .HEX5(HEX5)
    );

    //--------------------------------------------------------
    // Clock Generation
    //
    // Generates a periodic clock with a
    // 20 ns period (50 MHz equivalent).
    //--------------------------------------------------------

    initial
    begin
        CLOCK_50 = 0;

        // Toggle clock every 10 ns
        forever #10 CLOCK_50 = ~CLOCK_50;
    end

    //--------------------------------------------------------
    // Test Sequence
    //
    // Verify all ALU operations by applying
    // different switch settings.
    //--------------------------------------------------------

    initial
    begin

        // Initialize inputs
        SW  = 10'b0;
        KEY = 2'b11;

        //----------------------------------------------------
        // Reset Test
        //----------------------------------------------------

        // Assert active-low reset
        KEY[0] = 0;
        #50;

        // Release reset
        KEY[0] = 1;
        #50;

        //----------------------------------------------------
        // Compare Test #1 (A > B)
        //
        // A = 5
        // B = 3
        // Expected result = 1
        //----------------------------------------------------

        SW[3:1] = 3'd5;
        SW[6:4] = 3'd3;
        SW[9]   = 1;
        #100;

        //----------------------------------------------------
        // Compare Test #2 (A < B)
        //
        // A = 2
        // B = 6
        // Expected result = 2
        //----------------------------------------------------

        SW[3:1] = 3'd2;
        SW[6:4] = 3'd6;
        #100;

        //----------------------------------------------------
        // Compare Test #3 (A = B)
        //
        // A = 4
        // B = 4
        // Expected result = 0
        //----------------------------------------------------

        SW[3:1] = 3'd4;
        SW[6:4] = 3'd4;
        #100;

        //----------------------------------------------------
        // Shift Operation Test
        //
        // ALUOP = 01
        // A = 3
        // B = 5
        //----------------------------------------------------

        SW[8:7] = 2'b01;

        SW[3:1] = 3'b011;
        SW[6:4] = 3'b101;

        #100;

        //----------------------------------------------------
        // Addition Test
        //
        // ALUOP = 10
        // A = 5
        // B = 3
        // Expected result = 8
        //----------------------------------------------------

        SW[8:7] = 2'b10;

        SW[3:1] = 3'd5;
        SW[6:4] = 3'd3;

        #100;

        //----------------------------------------------------
        // Multiplication Test #1
        //
        // ALUOP = 11
        // A = 5
        // B = 3
        // Expected result = 15
        //----------------------------------------------------

        SW[8:7] = 2'b11;

        SW[3:1] = 3'd5;
        SW[6:4] = 3'd3;

        #100;

        //----------------------------------------------------
        // Multiplication Test #2
        //
        // ALUOP = 11
        // A = 7
        // B = 7
        // Expected result = 49
        //----------------------------------------------------

        SW[8:7] = 2'b11;

        SW[3:1] = 3'd7;
        SW[6:4] = 3'd7;

        #100;

        //----------------------------------------------------
        // End Simulation
        //----------------------------------------------------

        $stop;

    end

endmodule