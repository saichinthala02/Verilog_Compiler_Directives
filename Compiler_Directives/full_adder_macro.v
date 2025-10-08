//--> Implementation of Full Adder using Macros.
module full_adder(a, b, cin, sum, co);
    input a, b, cin;
`ifdef BEH
    output reg sum, co;
`else
    output sum, co;
`endif

`ifdef DATAFLOW
    assign sum = a ^ b ^ cin;
    assign co  = (a & b) | (b & cin) | (cin & a);

`elsif BEH
    always @(*) begin
        sum = a ^ b ^ cin;
        co  = (a & b) | (b & cin) | (cin & a);
    end

`else     
	wire w1, w2, w3;
    xor (sum, a, b, cin);
    and (w1, a, b);
    and (w2, b, cin);
    and (w3, cin, a);
    or  (co, w1, w2, w3);

`endif
endmodule

