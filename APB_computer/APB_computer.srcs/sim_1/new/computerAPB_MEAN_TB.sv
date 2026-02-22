`timescale 1ns / 1ps

module computerAPB_MEAN_TB(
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
        DUT.instr_mem_0.mem_instr[0] = 32'b1010_0000_0000_0000_0000_1100_0000_0000;    //VL R0 3072
        DUT.instr_mem_0.mem_instr[1] = 32'b1010_0001_0000_0000_0000_1100_0000_0001;    //VL R1 3073
        DUT.instr_mem_0.mem_instr[2] = 32'b1010_0010_0000_0000_0000_1100_0000_0010;    //VL R2 3074
        DUT.instr_mem_0.mem_instr[3] = 32'b1010_0011_0000_0000_0000_1100_0000_0011;    //VL R3 3075
        DUT.instr_mem_0.mem_instr[4] = 32'b1010_0100_0000_0000_0000_1100_0000_0100;    //VL R4 3076
        DUT.instr_mem_0.mem_instr[5] = 32'b1010_0101_0000_0000_0000_1100_0000_0101;    //VL R5 3077
        DUT.instr_mem_0.mem_instr[6] = 32'b1010_0110_0000_0000_0000_0000_0000_1011;    //VL R6 11
        DUT.instr_mem_0.mem_instr[7] = 32'b1010_0111_0000_0000_0000_0000_0000_1010;    //VL R7 10
        DUT.instr_mem_0.mem_instr[8] = 32'b1010_1000_0000_0000_0000_0000_0000_0110;    //VL R8 6
        DUT.instr_mem_0.mem_instr[9] = 32'b1010_1001_0000_0000_0000_0000_0000_1010;    //VL R9 10
        DUT.instr_mem_0.mem_instr[10] = 32'b1010_1010_0000_0000_0000_0000_0000_0110;   //VL R10 6
        DUT.instr_mem_0.mem_instr[11] = 32'b1101_0000_0111_0001_0000_0000_0000_0000;   //STORE R7 R1
        DUT.instr_mem_0.mem_instr[12] = 32'b1101_0000_1000_0010_0000_0000_0000_0000;   //STORE R8 R2
        DUT.instr_mem_0.mem_instr[13] = 32'b1101_0000_1001_0011_0000_0000_0000_0000;   //STORE R9 R3
        DUT.instr_mem_0.mem_instr[14] = 32'b1101_0000_1010_0100_0000_0000_0000_0000;   //STORE R10 R4
        DUT.instr_mem_0.mem_instr[15] = 32'b1101_0000_0110_0000_0000_0000_0000_0000;   //STORE R6 R0
        DUT.instr_mem_0.mem_instr[16] = 32'b1110_1011_0101_0000_0000_0000_0000_0000;   //LOAD R11 R5
        DUT.instr_mem_0.mem_instr[17] = 32'b1110_1100_0010_0000_0000_0000_0000_0000;   //LOAD R12 R2
        DUT.instr_mem_0.mem_instr[18] = 32'b1110_1101_0011_0000_0000_0000_0000_0000;   //LOAD R13 R3
        DUT.instr_mem_0.mem_instr[19] = 32'b1010_0110_0000_0000_0000_0000_0000_1011;   //VL R6 11
        DUT.instr_mem_0.mem_instr[20] = 32'b1010_0111_0000_0000_0000_0000_0000_1100;   //VL R7 12
        DUT.instr_mem_0.mem_instr[21] = 32'b1010_1000_0000_0000_0000_0000_0000_1101;   //VL R8 13
        DUT.instr_mem_0.mem_instr[22] = 32'b1010_1001_0000_0000_0000_0000_0000_1110;   //VL R9 14
        DUT.instr_mem_0.mem_instr[23] = 32'b1010_1010_0000_0000_0000_0000_0000_1111;   //VL R10 15
        DUT.instr_mem_0.mem_instr[24] = 32'b1101_0000_0111_0001_0000_0000_0000_0000;   //STORE R7 R1
        DUT.instr_mem_0.mem_instr[25] = 32'b1101_0000_1000_0010_0000_0000_0000_0000;   //STORE R8 R2
        DUT.instr_mem_0.mem_instr[26] = 32'b1101_0000_1001_0011_0000_0000_0000_0000;   //STORE R9 R3
        DUT.instr_mem_0.mem_instr[27] = 32'b1101_0000_1010_0100_0000_0000_0000_0000;   //STORE R10 R4
        DUT.instr_mem_0.mem_instr[28] = 32'b1101_0000_0110_0000_0000_0000_0000_0000;   //STORE R6 R0
        DUT.instr_mem_0.mem_instr[29] = 32'b1110_1100_0001_0000_0000_0000_0000_0000;   //LOAD R11 R1
        DUT.instr_mem_0.mem_instr[30] = 32'b1110_1101_0100_0000_0000_0000_0000_0000;   //LOAD R12 R4
        DUT.instr_mem_0.mem_instr[31] = 32'b1110_1011_0101_0000_0000_0000_0000_0000;   //LOAD R13 R5
        
    end
endmodule
