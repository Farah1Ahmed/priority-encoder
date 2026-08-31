
/* module priority_encoder_generic #(parameter n=4)(
input [n-1:0] w,
output z,
output reg [$clog2(n)-1:0] y
    );
    assign z=|w;
     integer k;
     always@(*)
    begin
    y='bx;
    for(k=0;k<n;k=k+1)
    begin
    if(w[k])
    y=k;
    end
    end
endmodule */
module parametric_priority_encoder #(
    parameter INPUT_WIDTH  = 16, 
    parameter OUTPUT_WIDTH = 4   
)(
    input  wire [INPUT_WIDTH-1:0]  in,   
    output reg  [OUTPUT_WIDTH-1:0] out,  
    output reg                     valid 
);

    integer i;

    always @(*) begin
       
        out   = 0;
        valid = 1'b0;

       
        for (i = INPUT_WIDTH - 1; i >= 0; i = i - 1) begin
            if (in[i]) begin
                out   = i[OUTPUT_WIDTH-1:0]; 
                valid = 1'b1;
            end
        end
    end

endmodule
