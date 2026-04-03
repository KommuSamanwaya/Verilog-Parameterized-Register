module register_tb;

reg clk;
reg rst;

//4-bit signals 
reg [3:0] d4;
wire [3:0] q4;

// 8-bit signals
reg [7:0] d8;
wire [7:0] q8;

// 16-bit signals 
reg [15:0] d16;
wire [15:0] q16;

//Instantiations with different parameters

register #(4) reg4 (
    .clk(clk),
    .rst(rst),
    .d(d4),
    .q(q4)
);

register #(8) reg8 (
    .clk(clk),
    .rst(rst),
    .d(d8),
    .q(q8)
);

register #(16) reg16 (
    .clk(clk),
    .rst(rst),
    .d(d16),
    .q(q16)
);


always #5 clk = ~clk;

initial
begin
    clk = 0;
    rst = 1;

    d4  = 4'b0000;
    d8  = 8'b00000000;
    d16 = 16'b0000000000000000;

    #10 rst = 0;

    #10 d4  = 4'b1010;
        d8  = 8'hA5;
        d16 = 16'hABCD;

    #10 d4  = 4'b0101;
        d8  = 8'h3C;
        d16 = 16'h1234;

    #20 $finish;
end


initial
$monitor("Time=%0t | q4=%b | q8=%h | q16=%h",$time,q4,q8,q16);

endmodule

