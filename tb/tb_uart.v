// Self-checking loopback testbench for uart_tx and uart_rx
`timescale 1ns/1ps

module tb_uart;
    localparam integer CLK_FREQ  = 1_600_000;
    localparam integer BAUD_RATE = 100_000;

    reg        clk = 1'b0;
    reg        rst_n = 1'b0;
    reg        tx_start = 1'b0;
    reg  [7:0] tx_data = 8'h00;
    wire       tx_line;
    wire       tx_busy;
    wire [7:0] rx_data;
    wire       rx_valid;

    always #5 clk = ~clk;

    uart_tx #(.CLK_FREQ(CLK_FREQ), .BAUD_RATE(BAUD_RATE)) dut_tx (
        .clk(clk), .rst_n(rst_n), .tx_start(tx_start),
        .tx_data(tx_data), .tx(tx_line), .tx_busy(tx_busy)
    );

    uart_rx #(.CLK_FREQ(CLK_FREQ), .BAUD_RATE(BAUD_RATE)) dut_rx (
        .clk(clk), .rst_n(rst_n), .rx(tx_line),
        .rx_data(rx_data), .rx_valid(rx_valid)
    );

    task send_and_check(input [7:0] byte_val);
        begin
            @(negedge clk);
            tx_data  = byte_val;
            tx_start = 1'b1;
            @(negedge clk);
            tx_start = 1'b0;

            @(posedge rx_valid);
            if (rx_data !== byte_val) begin
                $display("FAIL: expected 0x%02h, got 0x%02h", byte_val, rx_data);
                $fatal(1);
            end
            @(negedge tx_busy);
        end
    endtask

    initial begin
        $dumpfile("tb_uart.vcd");
        $dumpvars(0, tb_uart);
        #25;
        rst_n = 1'b1;
        #20;

        send_and_check(8'hA5);
        send_and_check(8'h3C);
        send_and_check(8'hFF);
        send_and_check(8'h00);

        $display("ALL UART TESTS PASSED");
        $finish;
    end
endmodule
