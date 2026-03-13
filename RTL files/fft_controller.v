// fft_controller.v
module fft_controller(
    input  wire clk, rst_n, start,
    output reg  run, stage_done
);
    typedef enum logic [1:0] {IDLE=2'b00, READ=2'b01, COMPUTE=2'b10, WRITE=2'b11} state_t;
    state_t state, next;

    always @(posedge clk or negedge rst_n)
        if (!rst_n) state <= IDLE;
        else state <= next;

    always @(*) begin
        next = state; run = 0; stage_done = 0;
        case (state)
            IDLE: if (start) next = READ;
            READ: begin run = 1; next = COMPUTE; end
            COMPUTE: begin run = 1; next = WRITE; end
            WRITE: begin stage_done = 1; next = IDLE; end
        endcase
    end
endmodule
