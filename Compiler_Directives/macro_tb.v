`include "full_adder_macro.v"
module test;
 	reg a, b, cin;
	wire sum, co;

	// Instantiate DUT
	full_adder dut (.a(a), .b(b), .cin(cin), .sum(sum), .co(co));

	initial begin
		$display("---------------------------------------");
	`ifdef DATAFLOW
		$display("-----> Full Adder Using DataFlow <-----");
	`elsif BEH
		$display("-----> Full Adder Using Behavioral <---");
	`else
		$display("-----> Full Adder Using GateLevel <----");
	`endif
		$display("---------------------------------------");
		$display("|  a  |  b  |  Cin  |  Sum  |  Carry  |");
		$display("---------------------------------------");

		repeat(10) begin
			{a,b,cin} = $random;
			#2 $display("|  %b  |  %b  |   %b   |   %b   |    %b    |",a, b, cin, sum, co);
		end
		$display("---------------------------------------");
	end
endmodule

/* Output:-
# Start time: 23:51:51 on Sep 29,2025
# Loading work.test
# Loading work.full_adder
# ---------------------------------------
# -----> Full Adder Using DataFlow <-----
# ---------------------------------------
# |  a  |  b  |  Cin  |  Sum  |  Carry  |
# ---------------------------------------
# |  1  |  0  |   0   |   1   |    0    |
# |  0  |  0  |   1   |   1   |    0    |
# |  0  |  0  |   1   |   1   |    0    |
# |  0  |  1  |   1   |   0   |    1    |
# |  1  |  0  |   1   |   0   |    1    |
# |  1  |  0  |   1   |   0   |    1    |
# |  1  |  0  |   1   |   0   |    1    |
# |  0  |  1  |   0   |   1   |    0    |
# |  0  |  0  |   1   |   1   |    0    |
# |  1  |  0  |   1   |   0   |    1    |
# ---------------------------------------
*/
