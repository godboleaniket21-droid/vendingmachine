module mac (
    input            clk,
    input            rst,
    input      [1:0] coin,
    output reg       pr,
    output reg       change
);

    parameter ideal = 3'b000;
    parameter rs1   = 3'b001;
    parameter rs2   = 3'b010;
    parameter rs3   = 3'b011;
    parameter rs4   = 3'b100;

    reg [2:0] pr_state;
    reg [2:0] nxt_state;
    reg [2:0] count;

    always @(posedge clk) begin
        if (rst) begin
            count    <= 3'd0;
            pr_state <= ideal;
        end else begin
            pr_state <= nxt_state;
            if (nxt_state != pr_state)
                count <= 3'd0;
            else
                count <= count + 3'd1;
        end
    end

    always @(*) begin
        pr        = 1'b0;
        change    = 1'b0;
        nxt_state = ideal;

        case (pr_state)
            ideal: begin
                if (coin == 2'd1)      nxt_state = rs1;
                else if (coin == 2'd2) nxt_state = rs2;
                else                   nxt_state = ideal;
            end

            rs1: begin
                if (coin == 2'd1)       nxt_state = rs2;
                else if (coin == 2'd2)  nxt_state = rs3;
                else if (count == 3'd4) nxt_state = ideal;
                else                    nxt_state = rs1;
            end

            rs2: begin
                if (coin == 2'd1)       nxt_state = rs3;
                else if (coin == 2'd2)  nxt_state = rs4;
                else if (count == 3'd4) nxt_state = ideal;
                else                    nxt_state = rs2;
            end

            rs3: begin
                pr        = 1'b1;
                nxt_state = ideal;
            end

            rs4: begin
                pr        = 1'b1;
                change    = 1'b1;
                nxt_state = ideal;
            end

            default: nxt_state = ideal;
        endcase
    end

endmodule
