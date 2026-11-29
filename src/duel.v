module duel(
  input wire clk,
  input wire rst,
  input wire entree_g,
  input wire entree_d,
  input wire [5:0] poids_g,
  input wire [5:0] poids_d,
  output wire spike_g,
  output wire spike_d
);
wire [7:0] pot_g;
wire [7:0] pot_d;

neurone gauche(
.clk(clk),
.rst(rst),
.entree(entree_g),
.frein(spike_d),
.poids(poids_g),
.potentiel(pot_g),
.spike(spike_g)
);

neurone droite(
  .clk(clk),
  .rst(rst),
  .entree(entree_d),
  .frein(spike_g),
  .poids(poids_d),
  .potentiel(pot_d),
  .spike(spike_d)
);
endmodule

