module ripple_carry_adder_4bit (
    input  wire [3:0] A,
    input  wire [3:0] B,
    input  wire Cin,

    output wire [3:0] Sum,
    output wire Cout
);

    wire [4:0] carry;

    assign carry[0] = Cin;
    assign Cout = carry[4];

    // Full Adder 0
    full_adder_1bit FA0 (
        .a(A[0]),
        .b(B[0]),
        .cin(carry[0]),
        .sum(Sum[0]),
        .cout(carry[1])
    );

    // Full Adder 1
    full_adder_1bit FA1 (
        .a(A[1]),
        .b(B[1]),
        .cin(carry[1]),
        .sum(Sum[1]),
        .cout(carry[2])
    );

    // Full Adder 2
    full_adder_1bit FA2 (
        .a(A[2]),
        .b(B[2]),
        .cin(carry[2]),
        .sum(Sum[2]),
        .cout(carry[3])
    );

    // Full Adder 3
    full_adder_1bit FA3 (
        .a(A[3]),
        .b(B[3]),
        .cin(carry[3]),
        .sum(Sum[3]),
        .cout(carry[4])
    );

endmodule
