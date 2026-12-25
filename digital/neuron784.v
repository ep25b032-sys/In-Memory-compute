module neuron784 (
    input  [783:0] x,
    input  [783:0] w,
    output reg [9:0] count
);
    integer i;
    always @* begin
        count = 0;
        for (i = 0; i < 784; i = i + 1) begin
            if (x[i] == w[i])
                count = count + 1;
        end
    end
endmodule