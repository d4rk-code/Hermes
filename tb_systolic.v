`timescale 1ns/1ps

module tb_systolic;
	reg a,b,c,d;
	reg s1,s0;
	wire y;

systolic uut (.a(a),.b(b),.c(c),.d(d),.s1(s1),.s0(s0),.y(y));

initial begin
	$dumpfile("systolic.vcd");
	$dumpvars(0, tb_systolic);
	$monitor("t=%0t,a=%b,b=%b,c=%b,d=%b,s0=%b,s1=%b,y=%b", $time, a,b,c,d,s0,s1,y); 
	//initialising inputs
	a=1'b0;b=1'b0;c=1'b0;d=1'b0;s1=1'b0;s0=1'b0;
	#100
	//case 1
	a=1'b1;s1=1'b0;s0=1'b0;
	#100;
	//case 2
	a=1'b0;b=1'b1;s1=1'b0;s0=1'b1;
	#100;
	//case 3
	b=1'b0;c=1'b1;s1=1'b1;s0=1'b0;
	#100;
	//case 4
	c=1'b0;d=1'b1;s1=1'b1;s0=1'b1;
	#100;
	$finish;
	end
	
endmodule
	
