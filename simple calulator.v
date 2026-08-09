```verilog
`timescale 1ns/1ps

module calculator (
    input  [7:0] a,
    input  [7:0] b,
    input  [1:0] op,
    output reg [15:0] result
);

    // Operation codes:
    // 00 = Addition
    // 01 = Subtraction
    // 10 = Multiplication
    // 11 = Division

    always @(*) begin
        case (op)
            2'b00: result = a + b;
            2'b01: result = a - b;
            2'b10: result = a * b;

            2'b11: begin
                if (b != 0)
                    result = a / b;
                else
                    result = 16'd0;
            end

            default: result = 16'd0;
        endcase
    end

endmodule
```

