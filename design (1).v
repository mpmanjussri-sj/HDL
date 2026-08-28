// BCD to 7-Segment Display Converter using Dataflow Modeling
module bcd_to_7seg (
    input [3:0] bcd,     // 4-bit BCD input (0 to 9)
    output [6:0] seg     // 7-segment output {g, f, e, d, c, b, a}
);

    // Continuous assignment using conditional operator (Ternary operator)
    assign seg = (bcd == 4'd0) ? 7'b0111111 : // Display 0
                 (bcd == 4'd1) ? 7'b0000110 : // Display 1
                 (bcd == 4'd2) ? 7'b1011011 : // Display 2
                 (bcd == 4'd3) ? 7'b1001111 : // Display 3
                 (bcd == 4'd4) ? 7'b1100110 : // Display 4
                 (bcd == 4'd5) ? 7'b1101101 : // Display 5
                 (bcd == 4'd6) ? 7'b1111101 : // Display 6
                 (bcd == 4'd7) ? 7'b0000111 : // Display 7
                 (bcd == 4'd8) ? 7'b1111111 : // Display 8
                 (bcd == 4'd9) ? 7'b1101111 : // Display 9
                                 7'b0000000 ; // Invalid BCD defaults to OFF

endmodule