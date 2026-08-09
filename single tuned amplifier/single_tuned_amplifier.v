`timescale 1ns/1ps

module single_tuned_amplifier #(
    parameter INPUT_WIDTH  = 16,
    parameter OUTPUT_WIDTH = 32,

    // Q15 coefficients
    // a1 = approximately 1.585
    // a2 = approximately 0.9604
    parameter signed [15:0] A1 = 16'sd51938,
    parameter signed [15:0] A2 = 16'sd31470,

    // Digital amplifier gain
    parameter signed [15:0] GAIN = 16'sd2
)(
    input  wire                         clk,
    input  wire                         rst,

    input  wire signed [INPUT_WIDTH-1:0] input_signal,

    output reg signed [OUTPUT_WIDTH-1:0] output_signal
);

    reg signed [OUTPUT_WIDTH-1:0] y1;
    reg signed [OUTPUT_WIDTH-1:0] y2;

    reg signed [OUTPUT_WIDTH+15:0] mult_y1;
    reg signed [OUTPUT_WIDTH+15:0] mult_y2;
    reg signed [OUTPUT_WIDTH+15:0] mult_input;

    reg signed [OUTPUT_WIDTH+15:0] next_y;

    always @(posedge clk) begin

        if (rst) begin

            y1 <= 0;
            y2 <= 0;
            output_signal <= 0;

        end
        else begin

            // Multiply previous output samples by
            // the resonator coefficients.
            mult_y1 = y1 * A1;
            mult_y2 = y2 * A2;

            // Input amplifier gain.
            mult_input = input_signal * GAIN;

            // Q15 fixed-point scaling.
            next_y =
                (mult_y1 >>> 15)
                - (mult_y2 >>> 15)
                + mult_input;

            // Update delay elements.
            y2 <= y1;
            y1 <= next_y;

            // Amplifier output.
            output_signal <= next_y;

        end
    end

endmodule