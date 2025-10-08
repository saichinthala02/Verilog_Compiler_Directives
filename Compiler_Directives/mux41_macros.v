module top;
	reg [3:0]i;
	reg [1:0]s;
	`ifdef BEH reg y;
	`else wire y;
	`endif

	`ifdef DATAFLOW
		assign y = (s[1]==0)?((s[0]==0)?i[0]:i[1]):((s[0]==0)?i[2]:i[3]);
		initial begin
			$display("---------------------------------------");
			$display("---> Mux 4x1 using Data flow Model <---");
			$display("---------------------------------------");
		end
	`elsif BEH
		always@(*)begin
			y = (s[1]==0)?((s[0]==0)?i[0]:i[1]):((s[0]==0)?i[2]:i[3]);
		end
		initial begin
			$display("---------------------------------------");
			$display("--> Mux 4x1 using Behavioural Model <--");
			$display("---------------------------------------");
		end
	`else
		and d1(w1,~s[1],~s[0],i[0]);
		and d2(w2,~s[1],s[0],i[1]);
		and d3(w3,s[1],~s[0],i[2]);
		and d4(w4,s[1],s[0],i[3]);
		or d5(y,w1,w2,w3,w4);
		initial begin
			$display("---------------------------------------");
			$display("-----> Mux 4x1 using Gate Model <------");
			$display("---------------------------------------");
		end

	`endif
	
	initial begin
		$display("|     i     |     s     |    Yout     |");
			$display("---------------------------------------");
		repeat(5) begin
			{i,s}=$random;
			#2 $display("|   %b    |    %b     |      %b      |",i,s,y);
		end
			$display("---------------------------------------");
	end
endmodule

/* Output:-
# Start time: 16:36:52 on Oct 01,2025
# Loading work.top
# ---------------------------------------
# -----> Mux 4x1 using Gate Model <------
# ---------------------------------------
# |     i     |     s     |    Yout     |
# ---------------------------------------
# |   1001    |    00     |      1      |
# |   0000    |    01     |      0      |
# |   0010    |    01     |      1      |
# |   1000    |    11     |      1      |
# |   0011    |    01     |      1      |
# ---------------------------------------
*/
