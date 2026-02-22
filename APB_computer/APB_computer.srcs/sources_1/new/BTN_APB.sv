module BTN_APB(
    //conexiuni APB, APB configureaza registrele
    input logic             pclk, 
    input logic             preset, //fata de memorie, foloseste si resetul din APB
    input logic     [9:0]   paddr,
    input logic             psel, 
    input logic             penable, 
    input logic             pwrite, 
    input logic     [15:0]  pwdata, 
    output logic    [15:0]  prdata, //iesirea catre APB, 
    output logic            pready,
    
    //grupul care se va conecta la butoane
    input logic [3:0] buttons //registru care salveaza la fiecare front de ceas starea care provine de la butoare
    );
    
    logic [3:0] btn_reg;
    
    always_ff@(posedge pclk) begin 
        if(preset) btn_reg<=0;
        else btn_reg <= buttons; //salveaza intrarea buttons
    end
    
    assign pready = 1;
    
    assign prdata = (psel&pready&(~pwrite)& penable) ? ( {12'd0,btn_reg}) : 0; //daca am conditie de scriere, trasmite catre apb registrul de butoane
    
endmodule
