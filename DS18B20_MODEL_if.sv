`ifndef DS18B20_MODEL_IF__SV
`define DS18B20_MODEL_IF__SV


interface DS18B20_MODEL_if(input	clk,input rst_n);//低电平复位
	//Signals Declaration 
	wire	[00:00] DS18B20;
	logic	[00:00] TEMP_IO_reg;
	logic	[00:00] ds18b20_rw;	
	//DRIVER
	modport	DS18B20_MODEL
	(
		inout	DS18B20		,
		output	TEMP_IO_reg	,
		output	ds18b20_rw
	);
endinterface:DS18B20_MODEL_if
`endif
   