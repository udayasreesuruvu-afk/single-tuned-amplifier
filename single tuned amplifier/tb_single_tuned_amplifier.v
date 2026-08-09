`timescale 1ns/1ps

module tb_single_tuned_amplifier;

    reg clk;
    reg rst;

    reg signed [15:0] input_signal;

    wire signed [31:0] output_signal;

    integer i;

    // ------------------------------------------------
    // DUT
    // ------------------------------------------------

    single_tuned_amplifier dut (
        .clk(clk),
        .rst(rst),
        .input_signal(input_signal),
        .output_signal(output_signal)
    );

    // ------------------------------------------------
    // Clock
    // ------------------------------------------------

    initial begin
        clk = 1'b0;

        forever #5 clk = ~clk;
    end

    // ------------------------------------------------
    // Waveform
    // ------------------------------------------------

    initial begin
        $dumpfile("single_tuned_amplifier.vcd");
        $dumpvars(0, tb_single_tuned_amplifier);
    end

    // ------------------------------------------------
    // Test
    // ------------------------------------------------

    initial begin

        $display("==============================================");
        $display("       SINGLE TUNED AMPLIFIER TEST");
        $display("==============================================");

        $display("Time\tInput\t\tOutput");
        $display("----------------------------------------------");

        rst = 1'b1;
        input_signal = 16'sd0;

        // Reset
        #20;

        rst = 1'b0;

        // ------------------------------------------------
        // Impulse input
        // ------------------------------------------------

        @(negedge clk);

        input_signal = 16'sd1000;

        @(negedge clk);

        input_signal = 16'sd0;

        // Allow resonator response to decay
        for (i = 0; i < 30; i = i + 1) begin

            @(negedge clk);

            input_signal = 16'sd0;

        end

        // ------------------------------------------------
        // Second test
        // ------------------------------------------------

        @(negedge clk);

        input_signal = 16'sd500;

        @(negedge clk);

        input_signal = 16'sd1000;

        @(negedge clk);

        input_signal = 16'sd500;

        @(negedge clk);

        input_signal = 16'sd0;

        for (i = 0; i < 20; i = i + 1) begin

            @(negedge clk);

            input_signal = 16'sd0;

        end

        #20;

        $display("----------------------------------------------");
        $display("Simulation completed.");
        $display("==============================================");

        $finish;

    end

    // ------------------------------------------------
    // Monitor
    // ------------------------------------------------

    always @(posedge clk) begin

        if (!rst) begin

            #1;

            $display(
                "%0t\t%0d\t\t%0d",
                $time,
                input_signal,
                output_signal
            );

        end

    end

endmodule