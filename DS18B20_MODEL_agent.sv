`ifndef DS18B20_MODEL_AGENT__SV
`define DS18B20_MODEL_AGENT__SV

class DS18B20_MODEL_agent extends uvm_agent ;
   `uvm_component_utils(DS18B20_MODEL_agent)
	// ---------------------------------------
	// ---------------------------------------
	//reg define
	reg		[31:00]		cnt_32bit;
	reg		[07:00]		cnt_8bit;
	reg		[31:00]		temp_cnt_32bit;
	reg		[15:00]		data_in;
	reg					TEMP_IO_neg;
	reg					TEMP_IO_pos;
	reg    [15:00] 	data_out;
	reg    [15:00] 	data_out_temp;
	reg		[15:00]		flag_test;
	parameter  T0 = 32'd200_00;//ds18b20  初始化  presense pulse  低电平持续时间  60~240us  200us
	parameter  T1 = 32'd98;//1us
	parameter  T2 = 32'd14_00;//14us
	parameter  T3 = 32'd60_00;//60us
	parameter  T4 = 32'd10_00;//10us
	parameter  T5 = 32'd500_00;//500us
	parameter  T6 = 32'd78_00;//78us
	parameter  T7 = 32'd80_00;//78us  可配置温度转换时间  异常
	reg 	[07:00]		state;
	// ---------------------------------------
	//  Virtual Interface
	// ---------------------------------------
	virtual DS18B20_MODEL_if DS18B20_MODEL_if;
	DS18B20_MODEL_config DS18B20_MODEL_cfg; 
	//---------------------------------------
	//  Calling the constructor
	// ---------------------------------------
	function new(string name, uvm_component parent);
		super.new(name, parent);
	endfunction 
	//---------------------------------------
	//---------------------------------------
	extern virtual function void build_phase(uvm_phase phase);
	// extern virtual function void connect_phase(uvm_phase phase);
	extern virtual task run_phase(uvm_phase phase);
	//---------------------------------------
	extern task DS18B20_MODEL_normal();//芯片正常
	//---------------------------------------
	extern task DS18B20_MODEL_abnormal_presence_pulse();//芯片异常
	//---------------------------------------
	//---------------------------------------
endclass 
// -----------------------------------------------
//  build_phase - getting the interface handle
// -----------------------------------------------
function void DS18B20_MODEL_agent::build_phase(uvm_phase phase);
	super.build_phase(phase);	
	if(!uvm_config_db#(virtual DS18B20_MODEL_if)::get(this, "", "DS18B20_MODEL_vif", DS18B20_MODEL_if))
		`uvm_fatal("DS18B20_MODEL_agent", "virtual interface must be set for vif!!!")
	if(!uvm_config_db#(DS18B20_MODEL_config)::get(this, "", "DS18B20_MODEL_cfg", DS18B20_MODEL_cfg))
		`uvm_fatal("NO_CFG",{"Configuration must be set for: ",get_full_name(),".DS18B20_MODEL_cfg"});	
endfunction: build_phase
// DS18B20_MODEL_if.DS18B20

//-----------------------------------------------
// connect_phase
//-----------------------------------------------
//-----------------------------------------------
//  run_phase 
//-----------------------------------------------
task DS18B20_MODEL_agent::run_phase(uvm_phase phase);
	//-----------------------------------------------
	super.run_phase(phase);
	//-----------------------------------------------
	case({DS18B20_MODEL_cfg.config_presence_pulse,DS18B20_MODEL_cfg.config_t_CONV})
		2'b11	:	begin
						DS18B20_MODEL_normal();
					end
		2'b01	:	begin
						DS18B20_MODEL_abnormal_presence_pulse();
					end
		default	:	begin
						DS18B20_MODEL_normal();
					end
	endcase
	//-----------------------------------------------
	//-----------------------------------------------

endtask:run_phase
//-----------------------------------------------
//-----------------------------------------------
task DS18B20_MODEL_agent::DS18B20_MODEL_normal();
	begin
		TEMP_IO_neg = 1'b0;
		TEMP_IO_pos = 1'b0;
	end
	//-----------------------------------------------
	fork
		//thread1
		//thread1
		//thread1
		begin
			forever
				begin
					#220us;
					//initialization
					flag_test = 16'd0;
					repeat(2)
						begin
							@(negedge DS18B20_MODEL_if.DS18B20) 
								begin
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_neg <= 1'b1;
										end
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_neg <= 1'b0;
										end
								end
							@(posedge DS18B20_MODEL_if.DS18B20)
								begin
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_pos <= 1'b1;
										end
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_pos <= 1'b0;
										end
								end
							flag_test = flag_test + 1'b1;
						end
					//ROM command ,FUNCTION command  0xCC 0X44
					repeat(16)
						begin
							@(negedge DS18B20_MODEL_if.DS18B20) 
								begin
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_neg <= 1'b1;
										end
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_neg <= 1'b0;
										end
								end
							@(posedge DS18B20_MODEL_if.DS18B20)
								begin
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_pos <= 1'b1;
										end
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_pos <= 1'b0;
										end
								end
							flag_test = flag_test + 1'b1;
						end
					//initialization	
					repeat(2)
						begin
							@(negedge DS18B20_MODEL_if.DS18B20) 
								begin
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_neg <= 1'b1;
										end
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_neg <= 1'b0;
										end
								end
							@(posedge DS18B20_MODEL_if.DS18B20)
								begin
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_pos <= 1'b1;
										end
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_pos <= 1'b0;
										end
								end
							flag_test = flag_test + 1'b1;
						end
					//ROM command ,FUNCTION command  0xCC 0XBE
					repeat(16)
						begin
							@(negedge DS18B20_MODEL_if.DS18B20) 
								begin
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_neg <= 1'b1;
										end
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_neg <= 1'b0;
										end
								end
							@(posedge DS18B20_MODEL_if.DS18B20)
								begin
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_pos <= 1'b1;
										end
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_pos <= 1'b0;
										end
								end
							flag_test = flag_test + 1'b1;
						end
					//negedge DS18B20_MODEL_if.DS18B20
					// @(negedge DS18B20_MODEL_if.DS18B20) 
						// begin
							// @(posedge DS18B20_MODEL_if.clk)
								// begin
									// TEMP_IO_neg = 1'b0;
								// end
							// @(posedge DS18B20_MODEL_if.clk)
								// begin
									// TEMP_IO_neg = 1'b0;
								// end
						// end
					//temperature data 0x0550
					//temperature data 0x0550
					//temperature data 0x0550
					//temperature data 0x0550
					repeat(16)
						begin
							// @(posedge TEMP_IO_negedge) 
							@(negedge DS18B20_MODEL_if.DS18B20) 
								begin
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_neg <= 1'b1;
										end
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_neg <= 1'b0;
										end
								end			
							if(data_out[0] == 1'b0)
								begin
									@(posedge DS18B20_MODEL_if.DS18B20)
										begin
											@(posedge DS18B20_MODEL_if.clk)
												begin
													TEMP_IO_pos <= 1'b1;
												end
											@(posedge DS18B20_MODEL_if.clk)
												begin
													TEMP_IO_pos <= 1'b0;
												end
										end
									@(negedge DS18B20_MODEL_if.DS18B20) 
										begin
											@(posedge DS18B20_MODEL_if.clk)
												begin
													TEMP_IO_neg <= 1'b1;
												end
											@(posedge DS18B20_MODEL_if.clk)
												begin
													TEMP_IO_neg <= 1'b0;
												end
										end
									@(posedge DS18B20_MODEL_if.DS18B20)
										begin
											@(posedge DS18B20_MODEL_if.clk)
												begin
													TEMP_IO_pos <= 1'b1;
												end
											@(posedge DS18B20_MODEL_if.clk)
												begin
													TEMP_IO_pos <= 1'b0;
												end
										end
								end
							else
								begin
									@(posedge DS18B20_MODEL_if.DS18B20)
										begin
											@(posedge DS18B20_MODEL_if.clk)
												begin
													TEMP_IO_pos <= 1'b1;
												end
											@(posedge DS18B20_MODEL_if.clk)
												begin
													TEMP_IO_pos <= 1'b0;
												end
										end
									// @(posedge TEMP_IO_negedge) 
									@(negedge DS18B20_MODEL_if.DS18B20) 
										begin
											@(posedge DS18B20_MODEL_if.clk)
												begin
													TEMP_IO_neg <= 1'b1;
												end
											@(posedge DS18B20_MODEL_if.clk)
												begin
													TEMP_IO_neg <= 1'b0;
												end
										end
								end
							flag_test = flag_test + 1'b1;
						end
				end
		end

		//thread3
		//thread3
		//thread3
		// cnt_32bit
		begin
			forever 
				begin
					@(posedge DS18B20_MODEL_if.clk or negedge DS18B20_MODEL_if.rst_n)
						begin
							if(DS18B20_MODEL_if.rst_n == 1'b0)
								begin
									cnt_32bit <= 32'd0;
								end
							else
								begin
									case(state)
										8'd0	:	begin
														cnt_32bit <= 32'd0;
													end
										8'd1	:	begin
														cnt_32bit <= cnt_32bit + 1'b1;
													end
										8'd2	:	begin
														cnt_32bit <= 32'd0;
													end
										8'd3	:	begin
														cnt_32bit <= cnt_32bit + 1'b1;
													end
										8'd4	:	begin
														cnt_32bit <= 32'd0;
													end
										8'd5	:	begin
														cnt_32bit <= cnt_32bit + 1'b1;
													end
										8'd6	:	begin
														cnt_32bit <= 32'd0;
													end
										8'd7	:	begin
														cnt_32bit <= 32'd0;
													end
										8'd8	:	begin
														cnt_32bit <= cnt_32bit + 1'b1;
													end
										8'd9	:	begin
														cnt_32bit <= 32'd0;
													end
										8'd10	:	begin
														cnt_32bit <= cnt_32bit + 1'b1;
													end
										8'd11	:	begin
														cnt_32bit <= 32'd0;
													end
										8'd12	:	begin
														cnt_32bit <= cnt_32bit + 1'b1;
													end
										8'd13	:	begin
														cnt_32bit <= 32'd0;
													end
										8'd14	:	begin
														cnt_32bit <= 32'd0;
													end
										8'd15	:	begin
														cnt_32bit <= cnt_32bit + 1'b1;
													end
										8'd16	:	begin
														cnt_32bit <= cnt_32bit + 1'b1;
													end
										8'd17	:	begin
														cnt_32bit <= 32'd0;
													end
										8'd18	:	begin
														cnt_32bit <= cnt_32bit + 1'b1;
													end
										default	:	begin
														cnt_32bit <= 32'd0;
													end
									endcase
								end
						end
				end
		end
		//thread4
		//DS18B20_MODEL_if.ds18b20_rw/DS18B20_MODEL_if.TEMP_IO_reg
		begin
			forever
				begin
					@(posedge DS18B20_MODEL_if.clk or negedge DS18B20_MODEL_if.rst_n)
						begin
							if(DS18B20_MODEL_if.rst_n == 1'b0)
								begin
									DS18B20_MODEL_if.ds18b20_rw = 1'b0;
									DS18B20_MODEL_if.TEMP_IO_reg = 1'b0;
								end
							else
								begin
									case(state)
										8'd3	:	begin
														DS18B20_MODEL_if.ds18b20_rw = 1'b1;//控制总线
														DS18B20_MODEL_if.TEMP_IO_reg = 1'b1;//
													end
										8'd5,8'd15	:	begin
														DS18B20_MODEL_if.ds18b20_rw = 1'b1;//控制总线
														DS18B20_MODEL_if.TEMP_IO_reg = 1'b0;
													end
													
										8'd16	:	begin
														DS18B20_MODEL_if.ds18b20_rw = 1'b1;//控制总线
														DS18B20_MODEL_if.TEMP_IO_reg = 1'b1;
													end
													
													
										8'd6	:	begin
														DS18B20_MODEL_if.ds18b20_rw = 1'b0;//释放总线
													end
										default	:	begin
														DS18B20_MODEL_if.ds18b20_rw = 1'b0;//释放总线
													end
									endcase
								end
						end
				end
		end
		//thread2
		// state
		begin
			forever 
				begin
					@(posedge DS18B20_MODEL_if.clk or negedge DS18B20_MODEL_if.rst_n)
						begin
							if(DS18B20_MODEL_if.rst_n == 1'b0)
								begin
									cnt_8bit <= 8'd0;
									state <= 8'd0;
									data_out_temp <= DS18B20_MODEL_cfg.config_temp;
								end
							else
								begin
									case(state)
										//---------------------------------------
										8'd0	:	begin
														if(TEMP_IO_neg == 1'b1)
															begin
																data_out <= data_out_temp;
																cnt_8bit <= 8'd0;
																state <= 8'd1;
															end
														else
															begin
																state <= state;
															end
													end
										//---------------------------------------
										8'd1	:	begin
														if(TEMP_IO_pos ==  1'b1)
															begin
																state <= 8'd2;
																temp_cnt_32bit <= cnt_32bit;
															end
														else
															begin
																state <= state;
															end
													end
										//---------------------------------------
										8'd2	:	begin
														begin
															if(temp_cnt_32bit > 32'd480_00)//>480us
																begin
																	state <= 8'd3;
																end
															else
																begin
																	state <= 8'd255;
																end
														end
													end
										//---------------------------------------
										8'd3	:	begin
														if(cnt_32bit == 32'd30_00)//15us~60us
															begin
																state <= 8'd4;
																temp_cnt_32bit <= cnt_32bit;
															end
														else
															begin
																state <= state;
															end
													end
										//---------------------------------------
										8'd4	:	begin
														if((temp_cnt_32bit > 32'd15_00) && (temp_cnt_32bit < 32'd60_00))//15us~60us
															begin
																state <= 8'd5;
															end
														else
															begin
																state <= state;
															end
													end
										//---------------------------------------
										8'd5	:	begin
														if(cnt_32bit == T0)//60~240us   200us
															begin
																state <= 8'd6;
															end
														else
															begin
																state <= state;
															end
													end
										//---------------------------------------
										8'd6	:	begin
														if(TEMP_IO_pos == 1'b1)
															begin
																state <= 8'd7;
															end
														else
															begin
																state <= state;
															end
													end
										//---------------------------------------
										//ROM commdand 
										//Trec = 1us;SLOT = 79us;
										8'd7	:	begin
														if(TEMP_IO_neg == 1'b1)
															begin
																cnt_8bit = cnt_8bit + 1'b1;
																state <= 8'd8;
															end
														else
															begin
																state <= state;
															end
													end
										//---------------------------------------
										8'd8	:	begin
														if(TEMP_IO_pos == 1'b1)
															begin
																if((cnt_32bit > 32'd60_00) && (cnt_32bit < 120_00))//0 : 60~120us
																	begin
																		data_in <= {1'b0,data_in[15:1]};
																	end
																else
																	begin
																		data_in <= {1'b1,data_in[15:1]};
																	end
																if(cnt_8bit == 8'd16)
																	begin
																		state <= 8'd9;
																		
																	end
																else
																	begin
																		state <= 8'd7;
																	end
															end
														else
															begin
																state <= state;
															end
													end
										//---------------------------------------
										8'd9	:	begin
														if(data_in == 16'h44_CC)
															begin
																cnt_8bit <= 8'd0;
																data_in <= 16'd0;
																state <= 8'd0;
															end
														else if(data_in == 16'hBE_CC)
															begin
																cnt_8bit <= 8'd0;
																data_in <= 16'd0;
																// state = 8'd10;
																state <= 8'd11;
																
															end
														else
															begin
																state <= 8'd255;
															end
													end
										//---------------------------------------
										// parameter  T1 = 32'd1_00;//1us
										// parameter  T2 = 32'd14_00;//14us
										// parameter  T3 = 32'd60_00;//60us
										// parameter  T4 = 32'd10_00;//10us
										// parameter  T5 = 32'd500_00;//500us
										// parameter  T6 = 32'd78_00;//78us
										8'd10	:	begin
														if(cnt_32bit == T5)
															begin
																state <= 8'd11;
															end
														else
															begin
																state <= state;
															end
													end
										//---------------------------------------
										8'd11	:	begin
														if(TEMP_IO_neg == 1'b1)
															begin
																state <= 8'd12;
															end
														else	
															begin
																state <= state;
															end
													end
										//---------------------------------------
										8'd12	:	begin
														if(TEMP_IO_pos == 1'b1)
															begin
																cnt_8bit <= cnt_8bit + 1'b1;
																if(cnt_8bit <= 8'd16)
																	begin
																		if((cnt_32bit > T1) && (cnt_32bit < T2))
																			begin
																				if(data_out[0] == 1'b0)
																					begin
																						state <= 8'd13;
																					end
																				else
																					begin
																						state <= 8'd14;
																					end
																			end
																		else
																			begin
																				state <= 8'd255;
																			end
																	end
																else
																	begin
																		state <= 8'd19;
																	end	
															end
														else
															begin
																state <= state;
															end
													end
										//---------------------------------------
										8'd13	:	begin
														state <= 8'd15;
													end
										//---------------------------------------
										8'd14	:	begin
														state <= 8'd16;
													end
										//---------------------------------------
										8'd15	:	begin
														if(cnt_32bit == T2)
															begin
																state <= 8'd17;
															end
														else
															begin
																state <= state;
															end
													end
										//---------------------------------------
										8'd16	:	begin
														// if(cnt_32bit == T6)
														if(cnt_32bit == T2)
															begin
																state <= 8'd17;
															end
														else
															begin
																state <= state;
															end
													end
										//---------------------------------------
										8'd17	:	begin
														state <= 8'd18;
													end
										//---------------------------------------
										8'd18	:	begin
														if(cnt_32bit == T3)
															begin
																if(cnt_8bit < 8'd16)
																	begin
																		data_out <= data_out>>1;
																		state <= 8'd11;
																	end
																else
																	begin
																		state <= 8'd19;
																	end
															end
														else
															begin
																state <= state;
															end
													end
										//---------------------------------------
										8'd19	:	begin
														data_out_temp <= data_out_temp + 16'h0010;
														state <= 8'd0;
													end
										//---------------------------------------
										//---------------------------------------
										8'd255	:	begin
														state <= 8'd0;
													end
										//---------------------------------------
										default	:	begin
														state <= 8'd0;
													end
										//---------------------------------------
									endcase
								end
						end
				end
		end
	join
endtask:DS18B20_MODEL_normal

//-----------------------------------------------
//-----------------------------------------------
//-----------------------------------------------
//-----------------------------------------------
task DS18B20_MODEL_agent::DS18B20_MODEL_abnormal_presence_pulse();
	begin
		TEMP_IO_neg = 1'b0;
		TEMP_IO_pos = 1'b0;
	end
	//-----------------------------------------------
	fork
		//thread1
		begin
			#220us;
			forever
				begin
					//initialization
					flag_test = 16'd0;
					repeat(2)
						begin
							@(negedge DS18B20_MODEL_if.DS18B20) 
								begin
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_neg = 1'b1;
										end
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_neg = 1'b0;
										end
								end
							@(posedge DS18B20_MODEL_if.DS18B20)
								begin
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_pos = 1'b1;
										end
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_pos = 1'b0;
										end
								end
							flag_test = flag_test + 1'b1;
						end
					//ROM command ,FUNCTION command  0xCC 0X44
					repeat(16)
						begin
							@(negedge DS18B20_MODEL_if.DS18B20) 
								begin
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_neg = 1'b1;
										end
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_neg = 1'b0;
										end
								end
							@(posedge DS18B20_MODEL_if.DS18B20)
								begin
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_pos = 1'b1;
										end
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_pos = 1'b0;
										end
								end
							flag_test = flag_test + 1'b1;
						end
					//initialization	
					repeat(2)
						begin
							@(negedge DS18B20_MODEL_if.DS18B20) 
								begin
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_neg = 1'b1;
										end
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_neg = 1'b0;
										end
								end
							@(posedge DS18B20_MODEL_if.DS18B20)
								begin
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_pos = 1'b1;
										end
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_pos = 1'b0;
										end
								end
							flag_test = flag_test + 1'b1;
						end
					//ROM command ,FUNCTION command  0xCC 0XBE
					repeat(16)
						begin
							@(negedge DS18B20_MODEL_if.DS18B20) 
								begin
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_neg = 1'b1;
										end
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_neg = 1'b0;
										end
								end
							@(posedge DS18B20_MODEL_if.DS18B20)
								begin
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_pos = 1'b1;
										end
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_pos = 1'b0;
										end
								end
							flag_test = flag_test + 1'b1;
						end
					//negedge DS18B20_MODEL_if.DS18B20
					// @(negedge DS18B20_MODEL_if.DS18B20) 
						// begin
							// @(posedge DS18B20_MODEL_if.clk)
								// begin
									// TEMP_IO_neg = 1'b0;
								// end
							// @(posedge DS18B20_MODEL_if.clk)
								// begin
									// TEMP_IO_neg = 1'b0;
								// end
						// end
					//temperature data 0x0550
					//temperature data 0x0550
					//temperature data 0x0550
					//temperature data 0x0550
					repeat(16)
						begin
							// @(posedge TEMP_IO_negedge) 
							@(negedge DS18B20_MODEL_if.DS18B20) 
								begin
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_neg = 1'b1;
										end
									@(posedge DS18B20_MODEL_if.clk)
										begin
											TEMP_IO_neg = 1'b0;
										end
								end			
							if(data_out[0] == 1'b0)
								begin
									@(posedge DS18B20_MODEL_if.DS18B20)
										begin
											@(posedge DS18B20_MODEL_if.clk)
												begin
													TEMP_IO_pos = 1'b1;
												end
											@(posedge DS18B20_MODEL_if.clk)
												begin
													TEMP_IO_pos = 1'b0;
												end
										end
									@(negedge DS18B20_MODEL_if.DS18B20) 
										begin
											@(posedge DS18B20_MODEL_if.clk)
												begin
													TEMP_IO_neg = 1'b1;
												end
											@(posedge DS18B20_MODEL_if.clk)
												begin
													TEMP_IO_neg = 1'b0;
												end
										end
									@(posedge DS18B20_MODEL_if.DS18B20)
										begin
											@(posedge DS18B20_MODEL_if.clk)
												begin
													TEMP_IO_pos = 1'b1;
												end
											@(posedge DS18B20_MODEL_if.clk)
												begin
													TEMP_IO_pos = 1'b0;
												end
										end
								end
							else
								begin
									@(posedge DS18B20_MODEL_if.DS18B20)
										begin
											@(posedge DS18B20_MODEL_if.clk)
												begin
													TEMP_IO_pos = 1'b1;
												end
											@(posedge DS18B20_MODEL_if.clk)
												begin
													TEMP_IO_pos = 1'b0;
												end
										end
									// @(posedge TEMP_IO_negedge) 
									@(negedge DS18B20_MODEL_if.DS18B20) 
										begin
											@(posedge DS18B20_MODEL_if.clk)
												begin
													TEMP_IO_neg = 1'b1;
												end
											@(posedge DS18B20_MODEL_if.clk)
												begin
													TEMP_IO_neg = 1'b0;
												end
										end
								end
							flag_test = flag_test + 1'b1;
						end
				end
		end

		//thread3
		// cnt_32bit
		begin
			forever 
				begin
					@(posedge DS18B20_MODEL_if.clk or negedge DS18B20_MODEL_if.rst_n)
						begin
							if(DS18B20_MODEL_if.rst_n == 1'b0)
								begin
									cnt_32bit = 32'd0;
								end
							else
								begin
									case(state)
										8'd0	:	begin
														cnt_32bit = 32'd0;
													end
										8'd1	:	begin
														cnt_32bit <= cnt_32bit + 1'b1;
													end
										8'd2	:	begin
														cnt_32bit = 32'd0;
													end
										8'd3	:	begin
														cnt_32bit = cnt_32bit + 1'b1;
													end
										8'd4	:	begin
														cnt_32bit = 32'd0;
													end
										8'd5	:	begin
														cnt_32bit = cnt_32bit + 1'b1;
													end
										8'd6	:	begin
														cnt_32bit = 32'd0;
													end
										8'd7	:	begin
														cnt_32bit = 32'd0;
													end
										8'd8	:	begin
														cnt_32bit = cnt_32bit + 1'b1;
													end
										8'd9	:	begin
														cnt_32bit = 32'd0;
													end
										8'd10	:	begin
														cnt_32bit = cnt_32bit + 1'b1;
													end
										8'd11	:	begin
														cnt_32bit = 32'd0;
													end
										8'd12	:	begin
														cnt_32bit = cnt_32bit + 1'b1;
													end
										8'd13	:	begin
														cnt_32bit = 32'd0;
													end
										8'd14	:	begin
														cnt_32bit = 32'd0;
													end
										8'd15	:	begin
														cnt_32bit = cnt_32bit + 1'b1;
													end
										8'd16	:	begin
														cnt_32bit = cnt_32bit + 1'b1;
													end
										8'd17	:	begin
														cnt_32bit = 32'd0;
													end
										8'd18	:	begin
														cnt_32bit = cnt_32bit + 1'b1;
													end
										default	:	begin
														cnt_32bit = 32'd0;
													end
									endcase
								end
						end
				end
		end
		//thread4
		//DS18B20_MODEL_if.ds18b20_rw/DS18B20_MODEL_if.TEMP_IO_reg
		begin
			forever
				begin
					@(posedge DS18B20_MODEL_if.clk or negedge DS18B20_MODEL_if.rst_n)
						begin
							if(DS18B20_MODEL_if.rst_n == 1'b0)
								begin
									DS18B20_MODEL_if.ds18b20_rw = 1'b0;
									DS18B20_MODEL_if.TEMP_IO_reg = 1'b0;
								end
							else
								begin
									case(state)
										8'd3	:	begin
														DS18B20_MODEL_if.ds18b20_rw = 1'b1;//控制总线
														DS18B20_MODEL_if.TEMP_IO_reg = 1'b1;//
													end
										8'd5,8'd15	:	begin
														DS18B20_MODEL_if.ds18b20_rw = 1'b1;//控制总线
														DS18B20_MODEL_if.TEMP_IO_reg = 1'b0;
													end
													
										8'd16	:	begin
														DS18B20_MODEL_if.ds18b20_rw = 1'b1;//控制总线
														DS18B20_MODEL_if.TEMP_IO_reg = 1'b1;
													end
													
													
										8'd6	:	begin
														DS18B20_MODEL_if.ds18b20_rw = 1'b0;//释放总线
													end
										default	:	begin
														DS18B20_MODEL_if.ds18b20_rw = 1'b0;//释放总线
													end
									endcase
								end
						end
				end
		end
		//thread2
		// state
		begin
			forever 
				begin
					@(posedge DS18B20_MODEL_if.clk or negedge DS18B20_MODEL_if.rst_n)
						begin
							if(DS18B20_MODEL_if.rst_n == 1'b0)
								begin
									cnt_8bit = 8'd0;
									state = 8'd0;
									data_out_temp = 16'h0550;
								end
							else
								begin
									case(state)
										//---------------------------------------
										8'd0	:	begin
														if(TEMP_IO_neg == 1'b1)
															begin
																data_out = data_out_temp;
																cnt_8bit = 8'd0;
																state = 8'd1;
															end
														else
															begin
																state = state;
															end
													end
										//---------------------------------------
										8'd1	:	begin
														if(TEMP_IO_pos ==  1'b1)
															begin
																state = 8'd2;
																temp_cnt_32bit = cnt_32bit;
															end
														else
															begin
																state = state;
															end
													end
										//---------------------------------------
										8'd2	:	begin
														begin
															if(temp_cnt_32bit > 32'd480_00)//>480us
																begin
																	state = 8'd255;
																end
															else
																begin
																	state= 8'd255;
																end
														end
													end
										//---------------------------------------
										8'd3	:	begin
														if(cnt_32bit == 32'd30_00)//15us~60us
															begin
																state = 8'd4;
																temp_cnt_32bit = cnt_32bit;
															end
														else
															begin
																state = state;
															end
													end
										//---------------------------------------
										8'd4	:	begin
														if((temp_cnt_32bit > 32'd15_00) && (temp_cnt_32bit < 32'd60_00))//15us~60us
															begin
																state = 8'd5;
															end
														else
															begin
																state = state;
															end
													end
										//---------------------------------------
										8'd5	:	begin
														if(cnt_32bit == T0)//60~240us   200us
															begin
																state = 8'd6;
															end
														else
															begin
																state = state;
															end
													end
										//---------------------------------------
										8'd6	:	begin
														if(TEMP_IO_pos == 1'b1)
															begin
																state = 8'd7;
															end
														else
															begin
																state = state;
															end
													end
										//---------------------------------------
										//ROM commdand 
										//Trec = 1us;SLOT = 79us;
										8'd7	:	begin
														if(TEMP_IO_neg == 1'b1)
															begin
																cnt_8bit = cnt_8bit + 1'b1;
																state = 8'd8;
															end
														else
															begin
																state = state;
															end
													end
										//---------------------------------------
										8'd8	:	begin
														if(TEMP_IO_pos == 1'b1)
															begin
																if((cnt_32bit > 32'd60_00) && (cnt_32bit < 120_00))//0 : 60~120us
																	begin
																		data_in = {1'b0,data_in[15:1]};
																	end
																else
																	begin
																		data_in = {1'b1,data_in[15:1]};
																	end
																if(cnt_8bit == 8'd16)
																	begin
																		state = 8'd9;
																		
																	end
																else
																	begin
																		state = 8'd7;
																	end
															end
														else
															begin
																state = state;
															end
													end
										//---------------------------------------
										8'd9	:	begin
														if(data_in == 16'h44_CC)
															begin
																cnt_8bit = 8'd0;
																data_in = 16'd0;
																state = 8'd0;
															end
														else if(data_in == 16'hBE_CC)
															begin
																cnt_8bit = 8'd0;
																data_in = 16'd0;
																// state = 8'd10;
																state = 8'd11;
																
															end
														else
															begin
																state = 8'd255;
															end
													end
										//---------------------------------------
										// parameter  T1 = 32'd1_00;//1us
										// parameter  T2 = 32'd14_00;//14us
										// parameter  T3 = 32'd60_00;//60us
										// parameter  T4 = 32'd10_00;//10us
										// parameter  T5 = 32'd500_00;//500us
										// parameter  T6 = 32'd78_00;//78us
										8'd10	:	begin
														if(cnt_32bit == T5)
															begin
																state = 8'd11;
															end
														else
															begin
																state = state;
															end
													end
										//---------------------------------------
										8'd11	:	begin
														if(TEMP_IO_neg == 1'b1)
															begin
																state = 8'd12;
															end
														else	
															begin
																state = state;
															end
													end
										//---------------------------------------
										8'd12	:	begin
														if(TEMP_IO_pos == 1'b1)
															begin
																cnt_8bit = cnt_8bit + 1'b1;
																if(cnt_8bit <= 8'd16)
																	begin
																		if((cnt_32bit > T1) && (cnt_32bit < T2))
																			begin
																				if(data_out[0] == 1'b0)
																					begin
																						state = 8'd13;
																					end
																				else
																					begin
																						state = 8'd14;
																					end
																			end
																		else
																			begin
																				state = 8'd255;
																			end
																	end
																else
																	begin
																		state = 8'd19;
																	end	
															end
														else
															begin
																state = state;
															end
													end
										//---------------------------------------
										8'd13	:	begin
														state = 8'd15;
													end
										//---------------------------------------
										8'd14	:	begin
														state = 8'd16;
													end
										//---------------------------------------
										8'd15	:	begin
														if(cnt_32bit == T2)
															begin
																state = 8'd17;
															end
														else
															begin
																state = state;
															end
													end
										//---------------------------------------
										8'd16	:	begin
														// if(cnt_32bit == T6)
														if(cnt_32bit == T2)
															begin
																state = 8'd17;
															end
														else
															begin
																state = state;
															end
													end
										//---------------------------------------
										8'd17	:	begin
														state = 8'd18;
													end
										//---------------------------------------
										8'd18	:	begin
														if(cnt_32bit == T3)
															begin
																if(cnt_8bit < 8'd16)
																	begin
																		data_out = data_out>>1;
																		state = 8'd11;
																	end
																else
																	begin
																		state = 8'd19;
																	end
															end
														else
															begin
																state = state;
															end
													end
										//---------------------------------------
										8'd19	:	begin
														data_out_temp = data_out_temp + 16'h0010;
														state = 8'd0;
													end
										//---------------------------------------
										//---------------------------------------
										8'd255	:	begin
														state = 8'd0;
													end
										//---------------------------------------
										default	:	begin
														state = 8'd0;
													end
										//---------------------------------------
									endcase
								end
						end
				end
		end
	join
endtask:DS18B20_MODEL_abnormal_presence_pulse



//-----------------------------------------------
//-----------------------------------------------
//-----------------------------------------------
//-----------------------------------------------
//-----------------------------------------------
//-----------------------------------------------
//-----------------------------------------------
//-----------------------------------------------
//-----------------------------------------------
//-----------------------------------------------
`endif

