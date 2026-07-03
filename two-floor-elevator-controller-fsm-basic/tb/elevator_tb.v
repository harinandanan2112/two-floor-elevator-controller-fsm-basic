module elevator_tb;
reg clk,reset,gf,ff;
wire door,floor;

elevator dut(door,floor,clk,reset,gf,ff);
always #5 clk=~clk;
initial begin
$monitor("clk=%b reset=%b gf=%b ff=%b pst=%b nst=%b door=%b floor=%b",clk,reset,gf,ff,dut.pst,dut.nst,door,floor);
clk=0;
reset=1;
gf=0;ff=0;#10;
reset=0;
gf=1;ff=0;#10;
gf=0;ff=0;#10;
gf=0;ff=1;#10;
gf=0;ff=0;#10;
$stop;
end
endmodule
