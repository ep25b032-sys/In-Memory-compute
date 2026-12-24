module xnor_count (
    input  [3:0] x,
    input  [3:0] w,
    output [2:0] count
);
    wire [3:0] match = ~(x ^ w);
    assign count = match[0] + match[1] + match[2] + match[3];
endmodule
