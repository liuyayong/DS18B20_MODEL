`ifndef DS18B20_MODEL_CONFIG__SV
`define DS18B20_MODEL_CONFIG__SV
//目的：可以根据需要配置DS18B20芯片的异常情况，比如，1 初始化 present异常；2 温度转换超时异常
class DS18B20_MODEL_config extends uvm_object;
	rand bit [15:00]	config_temp           ;//配置初始温度转换值       
	rand bit [00:00]	config_presence_pulse ;//config_ds18b20[0]:1: 初始化 presence pulse 正常；0： 初始化 present异常
	rand bit [00:00]	config_t_CONV		  ;//config_t_CONV :1,config_t_CONV配置正常；0：config_t_CONV超时异常；  不用测量，因为没有办法确定到底温度转换是否成功 没有状态标志
	//----------------------------------------------
	`uvm_object_utils_begin(DS18B20_MODEL_config)
		`uvm_field_int(config_temp,UVM_ALL_ON)
		`uvm_field_int(config_presence_pulse,UVM_ALL_ON)
		`uvm_field_int(config_t_CONV,UVM_ALL_ON)
	`uvm_object_utils_end
	//----------------------------------------------
	constraint c_config_presence_pulse {config_presence_pulse inside {0,1};}//1: 初始化 present正常；0： 初始化 present异常
	constraint c_config_t_CONV         {config_t_CONV inside {0,1};}               //1,config_t_CONV配置正常；0：config_t_CONV超时异常；
	//----------------------------------------------
    function new(string name = "DS18B20_MODEL_config");
        super.new(name);
    endfunction 
	//----------------------------------------------
endclass:DS18B20_MODEL_config
`endif



