module mux_4x1_tb;
    reg [3:0] a;
    reg [1:0] sel;
    wire y;

    // Instantiate the mux_4x1 module
    mux_4x1 uut (
        .a(a),
        .sel(sel),
        .y(y)
    );

    initial begin
        $dumpfile("mux_4x1_tb.vcd");
        $dumpvars(0, mux_4x1_tb);
        // Initialize inputs
        a = 4'b0000;
        sel = 2'b00; #10
        // Test case 1: sel = 00, expect y = a[0]
        a = 4'b1010; sel = 2'b00; #10;
        $display("Test case 1: sel=00, a=%b, y=%b", a, y);

        // Test case 2: sel = 01, expect y = a[1]
        sel = 2'b01; #10;
        $display("Test case 2: sel=01, a=%b, y=%b", a, y);

        // Test case 3: sel = 10, expect y = a[2]
        sel = 2'b10; #10;
        $display("Test case 3: sel=10, a=%b, y=%b", a, y);

        // Test case 4: sel = 11, expect y = a[3]
        sel = 2'b11; #10;
        $display("Test case 4: sel=11, a=%b, y=%b", a, y);

        // Test case 5: Invalid sel value (default case)
        sel = 2'bxx; #10;
        $display("Test case 5: Invalid sel, a=%b, y=%b", a, y);

        $finish;
    end
endmodule
