module avalon (
    input wire clk,
    input wire reset_n,
    input wire [8:0] address,
    input wire [31:0] writedata,
    input wire write,
    input wire read,
    input wire [3:0] byteenable,
    output reg [31:0] readdata,
    output reg [7:0] LEDs
);


    reg [31:0] mem [0:255]; // 256 x 32-bit memory
    reg [31:0] mem2 [0:255]; // Additional memory for burst transfers

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            readdata <= 32'b0; // Reset read data
            LEDs <= 8'b0; // Reset LEDs
        //first 8 bits are to be used for addressing individual bytes, and the next 8 bits are to be used for addressing the memory locations. The remaining bits can be ignored for this simple implementation.
        //that translates to the first two hex digits of the address being used for byte addressing and the next two hex digits being used for memory location addressing. 
        //For example, an address of 0x0000_0000 would access the first byte of the first memory location, while an address of 0x0000_0100 would access the first byte of the second memory location.
        end else if (write) begin
            case(address[8])
                1'b0: mem[address[7:0]] <= writedata; // Write to memory
                1'b1: mem2[address[7:0]] <= writedata; // Write to second memory for burst
                default: ; // Ignore writes to undefined addresses
            endcase
            LEDs <= writedata[7:0]; // Update LEDs with the lower 8 bits of writedata
        end else if (read) begin
            case (address[8])
                1'b0: readdata <= mem[address[7:0]]; // Read from memory
                1'b1: readdata <= mem2[address[7:0]]; // Read from second memory for burst
                default: readdata <= 32'hDEADBEEF;
            endcase
            LEDs <= readdata[7:0]; // Update LEDs with the lower 8 bits of readdata
        end
    end
endmodule