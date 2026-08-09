```verilog
`timescale 1ns/1ps

module calculator_tb;

    reg [7:0] a;
    reg [7:0] b;
    reg [1:0] op;
    wire [15:0] result;

    // Connect calculator module
    calculator uut (
        .a(a),
        .b(b),
        .op(op),
        .result(result)
    );

    initial begin

        $display("=================================");
        $display("       VERILOG CALCULATOR");
        $display("=================================");

        // Addition
        a = 8'd20;
        b = 8'd10;
        op = 2'b00;
        #10;
        $display("Addition       : %d + %d = %d", a, b, result);

        // Subtraction
        a = 8'd20;
        b = 8'd10;
        op = 2'b01;
        #10;
        $display("Subtraction    : %d - %d = %d", a, b, result);

        // Multiplication
        a = 8'd20;
        b = 8'd10;
        op = 2'b10;
        #10;
        $display("Multiplication : %d * %d = %d", a, b, result);

        // Division
        a = 8'd20;
        b = 8'd10;
        op = 2'b11;
        #10;
        $display("Division       : %d / %d = %d", a, b, result);

        // Division by zero
        a = 8'd20;
        b = 8'd0;
        op = 2'b11;
        #10;
        $display("Division by 0  : %d / %d = %d", a, b, result);

        $display("=================================");

        $finish;
    end

endmodule
```

