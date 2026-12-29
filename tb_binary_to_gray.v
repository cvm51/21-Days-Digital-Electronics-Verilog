`timescale 1ns / 1ps

module tb_binary_to_gray;

    reg  [3:0] binary;
    wire [3:0] gray;
    reg  [3:0] expected;

    integer i;
    integer errors = 0;

    binary_to_gray dut (
        .binary(binary),
        .gray(gray)
    );

    initial begin
        for (i = 0; i < 16; i = i + 1) begin
            binary = i;
            expected = i ^ (i >> 1);

            #10;

            if (gray !== expected) begin
                $display("FAIL: Binary=%b Gray=%b Expected=%b",
                         binary, gray, expected);
                errors = errors + 1;
            end
            else begin
                $display("PASS: Binary=%b Gray=%b",
                         binary, gray);
            end
        end

        $display("Total errors = %0d", errors);
        $finish;
    end

endmodule
