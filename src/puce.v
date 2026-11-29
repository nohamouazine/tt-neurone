module tt_um_noham_neurone (
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,
    input  wire       ena,
    input  wire       clk,
    input  wire       rst_n
);


wire spike_g;
wire spike_d;
wire buzzer;
reg gagnant;

duel d (
.clk(clk),
.rst(~rst_n),
.entree_g(ui_in[0]),
.entree_d(ui_in[1]),
.poids_g({1'b0, ui_in[4:2], 2'b00}),
.poids_d({1'b0, ui_in[7:5], 2'b00}),
.spike_g(spike_g),
.spike_d(spike_d)
);

son s(
    .clk(clk),
    .rst(~rst_n),
    .actif(ui_in[0] | ui_in[1]),
    .aigu(gagnant),
    .buzzer(buzzer)
);

always @(posedge clk) begin
    if(!rst_n) begin
    gagnant <= 0;
end else if(spike_g) begin
gagnant <= 0;
end else if(spike_d) begin
    gagnant <= 1;
end
end

assign uio_out = 0;
assign uio_oe = 0;
assign uo_out = ({4'b0000, gagnant, spike_d, spike_g, buzzer});

endmodule
