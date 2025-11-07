module newcircuitA (s, w);
    input [3:0] s;
    output reg [3:0] w;

    always @ (s)
    begin
        case (s)
            4'b1010: w = 4'b0000; // 10
            4'b1011: w = 4'b0001; // 11
            4'b1100: w = 4'b0010; // 12
            4'b1101: w = 4'b0011; // 13
            4'b1110: w = 4'b0100; // 14
            4'b1111: w = 4'b0101; // 15
            4'b0000: w = 4'b0110; // 16
            4'b0001: w = 4'b0111; // 17
            4'b0010: w = 4'b1000; // 18
            4'b0011: w = 4'b1001; // 19
            default: w = 4'b0000;
        endcase
    end
endmodule
