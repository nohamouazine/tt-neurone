module son(
  input wire clk,
  input wire rst,
  input wire actif,
  input wire aigu,
  output reg buzzer
);

reg [13:0] compteur;
wire [13:0] limite;

assign limite = aigu ? 4999 : 9999;

always@(posedge clk) begin
  if(rst) begin
    compteur <= 0;
    buzzer <= 0;
  end else if(!actif) begin
    compteur <= 0;
    buzzer <= 0;
  end else if(compteur>=limite) begin
    compteur <= 0;
    buzzer <= ~buzzer;
  end else
  compteur <= compteur + 1;
  end
endmodule


