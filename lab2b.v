module lab2b (a, b, c0, d1, d0);
    input [3:0] a, b;
    input c0;
    output [6:0] d1, d0;

    wire z, gr, c4;
    wire [3:0] m, w, s;

    comparator comp (s, 4'b1001, gr); // Compare with 9
    add_4bit add (a, b, c0, s, c4);
    assign z = c4 | gr;

    newcircuitA nc (s, w);
    circuitB cb (z, d1);

    mux2to1 m3 (s[3], w[3], z, m[3]);
    mux2to1 m2 (s[2], w[2], z, m[2]);
    mux2to1 m1 (s[1], w[1], z, m[1]);
    mux2to1 m0 (s[0], w[0], z, m[0]);

    decoder_7seg d7 (m, d0);
endmodule
