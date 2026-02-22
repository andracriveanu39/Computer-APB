`timescale 1ns / 1ps

module computerAPB_PWM_TB(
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
        DUT.instr_mem_0.mem_instr[0] = 32'b1010_0000_0000_0000_0000_0100_0000_0000;   // VL R0 1024
        DUT.instr_mem_0.mem_instr[1] = 32'b1010_0001_0000_0000_0000_0100_0000_0001;   // VL R1 1025
        DUT.instr_mem_0.mem_instr[2] = 32'b1010_0010_0000_0000_0000_0100_0000_0010;   // VL R2 1026
        DUT.instr_mem_0.mem_instr[3] = 32'b1010_0011_0000_0000_0000_0000_0001_0100;   // VL R3 20
        DUT.instr_mem_0.mem_instr[4] = 32'b1010_0100_0000_0000_0000_0000_0000_1010;   // VL R4 10
        DUT.instr_mem_0.mem_instr[5] = 32'b1010_0101_0000_0000_0000_0100_0000_0000;   // VL R5 1024
        DUT.instr_mem_0.mem_instr[6] = 32'b1101_0000_0101_0000_0000_0000_0000_0000;   // STORE R5 R0
        DUT.instr_mem_0.mem_instr[7] = 32'b1101_0000_0011_0001_0000_0000_0000_0000;   // STORE R3 R1
        DUT.instr_mem_0.mem_instr[8] = 32'b1101_0000_0100_0010_0000_0000_0000_0000;   // STORE R4 R2
        DUT.instr_mem_0.mem_instr[9] = 32'b1110_0110_0000_0000_0000_0000_0000_0000;   // LOAD R6 R0
        DUT.instr_mem_0.mem_instr[10] = 32'b1110_0111_0001_0000_0000_0000_0000_0000;  // LOAD R7 R1
        DUT.instr_mem_0.mem_instr[11] = 32'b1110_1000_0010_0000_0000_0000_0000_0000;  // LOAD R8 R2
    end
endmodule
