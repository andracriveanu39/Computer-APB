module MEAN_APB(
    input logic pclk, 
    input logic preset,
    input logic [9:0] paddr, 
    input logic penable,
    input logic pwrite,
    input logic psel,
    input logic [15:0] pwdata,
    
    output logic [15:0] prdata,
    output logic pready
    );
    
    logic [1:0] configure;
    logic [15:0] data_a, data_b, data_c, data_d, result;
    logic [17:0] mean;
    logic [17:0] sum;
    
    logic [1:0] count;
    logic [17:0] acc;
    logic [15:0] mux_operand_out;
    
    localparam IDLE=0;
    localparam CALC=1;
    
    logic state, state_next;
    
    // counter for CALC state
    always_ff@(posedge  pclk) begin
        if(preset == 1)
            count <= 0;
        else if(state == CALC)
            count <= count + 1;
    end
    
    assign sum = acc + mux_operand_out;
    
    //accumulator
    always_ff@(posedge  pclk) begin
        if(preset == 1)
            acc <= 0;
        else if(state == IDLE && state_next == CALC)
            acc <= 0;
        else if(state == CALC)
            acc <= sum;
    end
    
    // MUX for acc
    always_comb begin
        case(count)
            0: mux_operand_out = data_a;
            1: mux_operand_out = data_b;
            2: mux_operand_out = data_c;
            3: mux_operand_out = data_d;
            default: mux_operand_out = 0;
        endcase
    end

    // APB registers
    always_ff@(posedge pclk) begin
        if(preset==1) begin
            //configure<=0;
            data_a<=0;
            data_b<=0;
            data_c<=0;
            data_d<=0;
            result<=0;
         end
         else if (psel & pwrite & penable & pready) begin
            case(paddr)
                //0: configure<={1'b0,pwdata[0]};
                1: data_a<=pwdata;
                2: data_b<=pwdata;
                3: data_c<=pwdata;
                4: data_d<=pwdata;
             endcase
         end
    end
    
    // CONFIGURE register
     always_ff@(posedge  pclk) begin
        if(preset == 1)
            configure <= 0;
        else if(count == 3)
            configure <= 2'b10;
        else if(psel & pwrite & penable & pready & (paddr == 0)) begin
            if(pwdata[0] == 1)
                configure <= 2'b01;
            else
                configure[0] <= 0;
        end
    end   
    
    // FSM
    always_ff@(posedge pclk) begin
	   if(preset==1) state<=IDLE;
	   else state<=state_next;
    end
    
    always_comb begin
	state_next=state;
	case(state)
		IDLE: if(configure[0]==1) state_next=CALC;
		CALC: if(count == 3) state_next=IDLE;

	endcase
    end
    
    assign pready = ~(state == CALC);
    
    // RESULT reg
     always_ff@(posedge  pclk) begin
        if(preset == 1)
            result <= 0;
        else if(count == 3)
            result <= sum >> 2;
    end   
    
    // PRDATA
    always_comb begin
        if(psel & ~pwrite & penable & pready) begin
            case(paddr)
                0: prdata={14'b0, configure};
                1: prdata=data_a;
                2: prdata=data_b;
                3: prdata=data_c;
                4: prdata=data_d;
                5: prdata=result;
            endcase
        end
        else prdata = 0;
    end 
    
endmodule
