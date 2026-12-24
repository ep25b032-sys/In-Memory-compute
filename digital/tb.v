module tb;
    reg  [3:0] x, w;
    wire [2:0] count;

    xnor_count dut (.x(x), .w(w), .count(count));

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb);
        $monitor("x=%b w=%b -> count=%d", x, w, count);

        x = 4'b1011; w = 4'b1101; #10;
        x = 4'b1111; w = 4'b1111; #10;
        x = 4'b0000; w = 4'b1111; #10;
        x = 4'b1100; w = 4'b1110; #10;
        $finish;
    end
endmodule
