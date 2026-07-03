module elevator(door,floor,clk,reset,gf,ff);
input clk,reset,gf,ff;
output reg door,floor;

parameter GF_DO=2'b00;
parameter GF_DC=2'b01;
parameter FF_DO=2'b10;
parameter FF_DC=2'b11;
reg [1:0]pst,nst;

always @(posedge clk or posedge reset)begin
if (reset)begin
    pst<= GF_DC;
end
else begin
    pst <= nst;
end
end

always @(*)begin
case (pst)
    GF_DC:
    begin
    if (~gf && ~ff)begin
        nst=GF_DC;
    end
    else if (~gf && ff)begin
        nst=FF_DO;
    end
    else if (gf && ~ff)begin
        nst=GF_DO;
    end
    end
    
    GF_DO:
    begin
    if (~gf && ~ff)begin
        nst=GF_DC;
    end
    else if (~gf && ff)begin
        nst=GF_DC;
    end
    else if (gf && ~ff)begin
        nst=GF_DC;
    end
    end
    
    FF_DC:
    begin
    if (~gf && ~ff)begin
        nst=FF_DC;
    end
    else if (~gf && ff)begin
        nst=FF_DO;
    end
    else if (gf && ~ff)begin
        nst=GF_DO;
    end
    end
    
    FF_DO:
    begin
    if (~gf && ~ff)begin
        nst=FF_DC;
    end
    else if (~gf && ff)begin
        nst=FF_DC;
    end
    else if (gf && ~ff)begin
        nst=FF_DC;
    end
    end
    default: nst=GF_DC;
endcase
end

always @(*)begin
if (pst==GF_DO)begin
    door=1'b1;
    floor=1'b0;
end
else if(pst==GF_DC)begin
    door=1'b0;
    floor=1'b0;
end
else if(pst==FF_DO)begin
    door = 1'b1;
    floor=1'b1;
end
else begin
    door=1'b0;
    floor=1'b1;
end
end
endmodule
    
    
    
    



