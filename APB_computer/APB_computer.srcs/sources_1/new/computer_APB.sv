module computer_APB(
    input logic clock,
    input logic reset,
    input logic [3:0] btn_in, 
    output logic pwm_out
    );
    
    logic [7:0] instr_mem_addr_read;
    logic [31:0] instr_mem_data_read;
    
    logic pclk;
    logic [9:0] paddr;
    logic psel; 
    logic penable; 
    logic pwrite;
    logic [15:0] pwdata; //output din master catre periferic
    logic [15:0] prdata; //read data e input pentru master
    logic pready; 
    logic preset;
    logic [1:0] periferal_select;
    
    logic [1:0] psel_mem, psel_btn, psel_pwm, psel_mean;
    
    logic pready_mem, pready_btn, pready_pwm, pready_mean;
    
    logic [15:0] prdata_mem, prdata_btn, prdata_pwm, prdata_mean;
    
    procesorAPB procesorAPB_0(
    .clock(clock),
    .reset(reset),
    
    //conexiuni cu memoria de instructiuni
    .instr_mem_data_read(instr_mem_data_read),
    .instr_mem_addr_read(instr_mem_addr_read),
    
    //conexiuni APB (semnalele din APB efectiv)
    .pclk(pclk), 
    .preset(preset),
    .paddr(paddr),
    .psel(psel), //psel al memoriei nu va fi conectat direct la psel
    .penable(penable), 
    .pwrite(pwrite), 
    .pwdata(pwdata), 
    .prdata(prdata),
    .pready(pready),
    .periferal_select(periferal_select)
    );
    
    data_mem_APB_Slave data_mem_APB_Slave_0(
    //conexiuni APB (memoria fiind Slave, inputul devine output si outputul devine input)
    .pclk(pclk), 
    .paddr(paddr),
    .psel(psel_mem), 
    .penable(penable), 
    .pwrite(pwrite), 
    .pwdata(pwdata), 
    .prdata(prdata_mem),         //prdata al memoriei nu va fi conectat direct la prdata 
    .pready(pready_mem)         //prdata al memoriei nu va fi conectat direct la prdata  
    );
    
    instr_mem instr_mem_0(
    .addr_read(instr_mem_addr_read),
    .data_read(instr_mem_data_read)
    );
    
    PWM_APB pwm_apb_0(
    .pclk(pclk), 
    .preset(preset), 
    .paddr(paddr),
    .psel(psel_pwm), 
    .penable(penable), 
    .pwrite(pwrite), 
    .pwdata(pwdata), 
    .prdata(prdata_pwm), 
    .pready(pready_pwm),
    .pwm_out(pwm_out)
    );
    
    BTN_APB btn_apb_0(
    .pclk(pclk), 
    .preset(preset), 
    .paddr(paddr),
    .psel(psel_btn), 
    .penable(penable), 
    .pwrite(pwrite), 
    .pwdata(pwdata), 
    .prdata(prdata_btn),  
    .pready(pready_btn),
    .buttons(btn_in)
    );
    
    MEAN_APB mean_apb_0(
    .pclk(pclk), 
    .preset(preset),
    .paddr(paddr), 
    .penable(penable),
    .pwrite(pwrite),
    .psel(psel_mean),
    .pwdata(pwdata),
    .prdata(prdata_mean),
    .pready(pready_mean)
   );
   
    always_comb begin
        psel_mem=0;
        psel_pwm=0;
        psel_btn=0;
        psel_mean=0;
        case(periferal_select)
        0: psel_mem = psel; //care dintre periferice va primi selecttia provenita de la procesor
        1: psel_pwm = psel;
        2: psel_btn = psel;
        3: psel_mean = psel;
        endcase
    end
    
    always_comb begin
        case(periferal_select) 
        0: pready = pready_mem;
        1: pready = pready_pwm;
        2: pready = pready_btn;
        3: pready = pready_mean;
        default: pready = 0;
        endcase
    end
    
    always_comb begin
        case(periferal_select) 
        0: prdata = prdata_mem;
        1: prdata = prdata_pwm;
        2: prdata = prdata_btn;
        3: prdata = prdata_mean;
        default: prdata = 0;
        endcase
    end
endmodule
