`timescale 1ns / 1ps

module computerAPB_BTN_TB(
    );
    logic clock_tb;
    logic reset_tb;
    logic [3:0] btn_in_tb; 
    logic pwm_out_tb;
    
    computer_APB DUT(
    .clock(clock_tb),
    .reset(reset_tb),
    .btn_in(btn_in_tb), 
    .pwm_out(pwm_out_tb)
    );
    
    initial begin
        clock_tb=0;
        forever #1 clock_tb=~clock_tb;
    end
    
    initial begin 
        reset_tb=1;
        btn_in_tb = 4'b0000;
        #2 reset_tb=0; //trebuie tinut o perioada de ceas activ pentru a asigura resetarea
        #200 $stop();
    end
    
    initial begin 
        #2;
        DUT.instr_mem_0.mem_instr[0] = 32'b1010_0000_0000_0000_0000_1000_0000_0000;
        btn_in_tb=4'b1010;
        DUT.instr_mem_0.mem_instr[1] = 32'b1110_0110_0000_0000_0000_0000_0000_0000;
        #7 btn_in_tb=4'b1011;
        DUT.instr_mem_0.mem_instr[2] = 32'b1110_0110_0000_0000_0000_0000_0000_0000;
        #4 btn_in_tb=4'b0011;
        DUT.instr_mem_0.mem_instr[3] = 32'b1110_0110_0000_0000_0000_0000_0000_0000;
        #4 btn_in_tb=4'b1111;
        DUT.instr_mem_0.mem_instr[4] = 32'b1110_0110_0000_0000_0000_0000_0000_0000;
    end
endmodule
