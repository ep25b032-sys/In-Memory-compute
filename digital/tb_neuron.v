module tb_neuron;
    reg [783:0] weights [0:63];
    reg [783:0] images  [0:99];
    reg [783:0] x, w;
    wire [9:0] count;

    neuron784 dut (.x(x), .w(w), .count(count));

    initial begin
        $readmemb("w1.mem", weights);
        $readmemb("images.mem", images);
        x = images[0];
        w = weights[0];
        #1;
        $display("image 0, neuron 0: count = %0d", count);
        $finish;
    end
endmodule