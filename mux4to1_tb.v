`timescale 1ns / 1ps

module mux4to1_tb;

reg a, b, c, d;
reg [1:0] sel;
reg expected;

wire y;

integer i;

mux4to1 dut (
    .a(a),
    .b(b),
    .c(c),
    .d(d),
    .sel(sel),
    .y(y)
);

initial begin

    $monitor("Time=%0t a=%b b=%b c=%b d=%b sel=%b y=%b",
             $time, a, b, c, d, sel, y);

    a = 0;
    b = 1;
    c = 0;
    d = 1;

    for (i = 0; i < 4; i = i + 1) begin
        sel = i;
        #10;

        case (sel)
            2'b00: expected = a;
            2'b01: expected = b;
            2'b10: expected = c;
            2'b11: expected = d;
        endcase

        if (y === expected)
            $display("PASS: sel=%b y=%b", sel, y);
        else
            $display("FAIL: sel=%b expected=%b actual=%b",
                     sel, expected, y);
    end

    $finish;

end

endmodule
