module PWM_APB(
    //conexiuni APB, APB configureaza registrele
    input logic             pclk, 
    input logic             preset, //fata de memorie, foloseste si resetul din APB
    input logic     [9:0]   paddr,
    input logic             psel, 
    input logic             penable, 
    input logic             pwrite, 
    input logic     [15:0]  pwdata, 
    output logic    [15:0]  prdata, //iesirea catre APB
    output logic            pready,
    
    //PWM out
    output logic            pwm_out
    );
    
    logic [15:0] counter;
    logic reset; //iesirea portii sau
    logic configure;
    logic [15:0] limit_period, limit_duty;
    logic period_reset;
    
    always_ff@(posedge pclk) begin
        if(reset==1) counter<=0;
        else counter <= counter + 1;
    end
    
    always_ff@(posedge pclk) begin 
        //daca registrul este scris prin APB, registrul de configure va fi presetul provenit din APB
        if(preset==1) begin
            configure<=0;
            limit_period<=0;
            limit_duty<=0;
        end
        else if (psel & pwrite & penable & pready) begin //conditie de scriere
            //pentru psel vom asigura valori diferite ale perifericelor coordonate de APB Master in APB, dar perifericul vede tot psel indiferent de valoare
            case(paddr)
            0: configure<=pwdata[0]; //datele provenite de la APB vin prin pwdata; firul de stop
            1: limit_period<=pwdata;
            2: limit_duty<=pwdata;
            endcase
        end
    end
    
    assign pwm_out = counter < limit_duty; //primul comparator
    assign period_reset = counter >= (limit_period - 1);
    assign reset = preset | configure | period_reset;
    assign pready = 1; //nu ma complic, perifericul este mereu pregatit
    always_comb begin
        if(psel & ~pwrite & penable & pready) begin
            case(paddr)
                0: prdata = {15'b0, configure}; //concatenez 15 biti de 0 cu bistabilul configure pentru a respecta dimensiunea lui prdata
                1: prdata = limit_period;
                2: prdata = limit_duty;
                default: prdata = 0;
            endcase
        end
        else prdata = 0; //in orice alte conditii, dam afara 0 pe magistrala de citire
    end 
    /* METODA 2
     always_comb begin
        prdata=0; //comportament implicit
        if(psel & ~pwrite & penable & pready) begin //descriem doar exceptiile
            case(paddr)
                0: prdata = {15'b0, configure}; //concatenez 15 biti de 0 cu bistabilul configure pentru a respecta dimensiunea lui prdata
                1: prdata = limit_period;
                2: prdata = limit_duty;
                default: prdata = 0;
            endcase
       end 
    end 
    */
endmodule
