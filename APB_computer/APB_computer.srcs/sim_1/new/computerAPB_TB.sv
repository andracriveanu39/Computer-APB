`timescale 1ns / 1ps

module computerAPB_TB(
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
        DUT.instr_mem_0.mem_instr[0]=32'b1010_0000_0000_0000_0000_0000_0000_1110; //DUT este instanta computer APB, instr_mem_0 este instanta memoriei de program in care vrem noi sa enumeram instructiunile, vrem sa scriem in memoria din componenta instr_mem_0
        DUT.instr_mem_0.mem_instr[1]=32'b1010_0001_0000_0000_0000_0000_0001_0001; //VALUE LOAD
        DUT.instr_mem_0.mem_instr[2]=32'b1010_0010_0000_0000_0000_0000_0001_0110;
        DUT.instr_mem_0.mem_instr[3]=32'b1010_0011_0000_0000_0000_0000_0101_1100;
        //store
        DUT.instr_mem_0.mem_instr[4]=32'b1101_0000_0000_0001_0000_0000_0000_0000; //STORE MEM[R1]=R0
        DUT.instr_mem_0.mem_instr[5]=32'b1101_0000_0010_0011_0000_0000_0000_0000; //STORE MEM[R3]=R2
        //load
        DUT.instr_mem_0.mem_instr[6]=32'b1110_0100_0001_0000_0000_0000_0000_0000; //LOAD R4=MEM[R1]
        DUT.instr_mem_0.mem_instr[7]=32'b1110_0101_0011_0000_0000_0000_0000_0000; //LOAD R5=MEM[R3]
    end
endmodule
