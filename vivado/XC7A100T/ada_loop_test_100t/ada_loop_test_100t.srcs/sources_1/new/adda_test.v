// -----------------------------------------------------------------------------
// Copyright (c) OpenSourceSDRLab
// https://www.opensourcesdrlab.com
// -----------------------------------------------------------------------------
// File   : adda_test.v
// ADA107 sine-wave loopback test: DAC output and ADC capture
// -----------------------------------------------------------------------------
`timescale 1ns / 1ps
module adda_test(
        input            clk     ,
        input            rst_n   ,

        output           da_clk  ,
        output [9:0]     da_data ,

        output           ad_clk  ,
        output           ad_oe   ,//ADC output enable, active low
        input  [9:0]     ad_data 
    );

reg  [8 :0] rom_addr     ; 
wire [3 :0] da_step      ;
wire        ad_clk_180deg;

assign ad_oe=1'b0;

clock_adda clock_adda
   (
    // Clock out ports
    .clk_out1(da_clk),          // output clk_out1
    .clk_out2(ad_clk),          // output clk_out2
    .clk_out3(ad_clk_180deg ),  // output clk_out3
    // Status and control signals
    .resetn(rst_n),             // input resetn
   // Clock in ports
    .clk_in1(clk));             // input clk_in1

//**************rom_addr*********************
always@(posedge da_clk or negedge rst_n)begin
  if(!rst_n)                         
        rom_addr<='d0;                      
  else                               
        rom_addr<=rom_addr+da_step;                      
end

rom_sin_wave rom_sin_wave (
  .clka(da_clk),    // input wire clka
  .addra(rom_addr),  // input wire [8 : 0] addra
  .douta(da_data)  // output wire [9 : 0] douta
);

ila_adda ila_da (
	.clk(da_clk), // input wire clk
	.probe0(da_data) // input wire [9:0] probe0
);
vio_da_step vio_da_step (
  .clk(da_clk),                // input wire clk
  .probe_out0(da_step)  // output wire [2 : 0] probe_out0
);

ila_adda ila_ad_180deg (
	.clk(ad_clk_180deg), // input wire clk
	.probe0(ad_data) // input wire [9:0] probe0
  
);
endmodule
