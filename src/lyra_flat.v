module alu_pe (
	clk,
	rst_n,
	run_en,
	cfg,
	sample_in,
	n_in,
	e_in,
	s_in,
	w_in,
	out
);
	reg _sv2v_0;
	input wire clk;
	input wire rst_n;
	input wire run_en;
	localparam signed [31:0] lyra_ALU_OP_W = 3;
	localparam signed [31:0] lyra_IN_W = 8;
	localparam signed [31:0] lyra_CONST_W = lyra_IN_W;
	localparam signed [31:0] lyra_SEL_W = 3;
	input wire [(((lyra_ALU_OP_W + lyra_SEL_W) + lyra_SEL_W) + lyra_CONST_W) - 1:0] cfg;
	input wire signed [7:0] sample_in;
	localparam signed [31:0] lyra_DATA_W = 16;
	input wire signed [15:0] n_in;
	input wire signed [15:0] e_in;
	input wire signed [15:0] s_in;
	input wire signed [15:0] w_in;
	output wire signed [15:0] out;
	reg signed [15:0] a;
	reg signed [15:0] b;
	reg signed [15:0] acc;
	reg signed [15:0] acc_next;
	wire signed [15:0] sample_x;
	wire signed [15:0] const_x;
	function automatic signed [15:0] sv2v_cast_16_signed;
		input reg signed [15:0] inp;
		sv2v_cast_16_signed = inp;
	endfunction
	assign sample_x = sv2v_cast_16_signed(sample_in);
	assign const_x = sv2v_cast_16_signed($signed($signed(cfg[7-:lyra_CONST_W])));
	function automatic [2:0] sv2v_cast_95114;
		input reg [2:0] inp;
		sv2v_cast_95114 = inp;
	endfunction
	always @(*) begin
		if (_sv2v_0)
			;
		case (cfg[13-:3])
			sv2v_cast_95114(0): a = 1'sb0;
			sv2v_cast_95114(1): a = n_in;
			sv2v_cast_95114(2): a = e_in;
			sv2v_cast_95114(3): a = s_in;
			sv2v_cast_95114(4): a = w_in;
			sv2v_cast_95114(5): a = sample_x;
			sv2v_cast_95114(6): a = const_x;
			sv2v_cast_95114(7): a = acc;
			default: a = 1'sb0;
		endcase
		case (cfg[10-:3])
			sv2v_cast_95114(0): b = 1'sb0;
			sv2v_cast_95114(1): b = n_in;
			sv2v_cast_95114(2): b = e_in;
			sv2v_cast_95114(3): b = s_in;
			sv2v_cast_95114(4): b = w_in;
			sv2v_cast_95114(5): b = sample_x;
			sv2v_cast_95114(6): b = const_x;
			sv2v_cast_95114(7): b = acc;
			default: b = 1'sb0;
		endcase
	end
	wire sub;
	wire signed [lyra_DATA_W:0] sum;
	wire signed [15:0] sum_sat;
	function automatic [2:0] sv2v_cast_9B791;
		input reg [2:0] inp;
		sv2v_cast_9B791 = inp;
	endfunction
	assign sub = cfg[16-:3] == sv2v_cast_9B791(1);
	function automatic signed [16:0] sv2v_cast_82B63_signed;
		input reg signed [16:0] inp;
		sv2v_cast_82B63_signed = inp;
	endfunction
	assign sum = (sv2v_cast_82B63_signed(a) + (sub ? ~sv2v_cast_82B63_signed(b) : sv2v_cast_82B63_signed(b))) + sv2v_cast_82B63_signed(sub);
	function automatic signed [15:0] sv2v_cast_FFDAF_signed;
		input reg signed [15:0] inp;
		sv2v_cast_FFDAF_signed = inp;
	endfunction
	localparam signed [15:0] lyra_DATA_MAX = sv2v_cast_FFDAF_signed({1'b0, {15 {1'b1}}});
	localparam signed [15:0] lyra_DATA_MIN = sv2v_cast_FFDAF_signed({1'b1, {15 {1'b0}}});
	assign sum_sat = (sum[lyra_DATA_W] == sum[15] ? sv2v_cast_FFDAF_signed(sum[15:0]) : (sum[lyra_DATA_W] ? lyra_DATA_MIN : lyra_DATA_MAX));
	localparam signed [31:0] lyra_SRA_W = 4;
	always @(*) begin
		if (_sv2v_0)
			;
		case (cfg[16-:3])
			sv2v_cast_9B791(0), sv2v_cast_9B791(1): acc_next = sum_sat;
			sv2v_cast_9B791(2): acc_next = a & b;
			sv2v_cast_9B791(3): acc_next = a | b;
			sv2v_cast_9B791(4): acc_next = a ^ b;
			sv2v_cast_9B791(5): acc_next = a >>> b[3:0];
			sv2v_cast_9B791(6): acc_next = (a < b ? a : b);
			sv2v_cast_9B791(7): acc_next = (a > b ? a : b);
			default: acc_next = 1'sb0;
		endcase
	end
	always @(posedge clk or negedge rst_n)
		if (!rst_n)
			acc <= 1'sb0;
		else if (run_en)
			acc <= acc_next;
	assign out = acc;
	initial _sv2v_0 = 0;
endmodule
module mac_pe (
	clk,
	rst_n,
	run_en,
	cfg,
	sample_in,
	n_in,
	e_in,
	s_in,
	w_in,
	out
);
	reg _sv2v_0;
	input wire clk;
	input wire rst_n;
	input wire run_en;
	localparam signed [31:0] lyra_IN_W = 8;
	localparam signed [31:0] lyra_CONST_W = lyra_IN_W;
	localparam signed [31:0] lyra_SEL_W = 3;
	localparam signed [31:0] lyra_SHIFT_W = 3;
	input wire [((((lyra_SEL_W + lyra_SEL_W) + lyra_SEL_W) + lyra_CONST_W) + lyra_SHIFT_W) - 1:0] cfg;
	input wire signed [7:0] sample_in;
	localparam signed [31:0] lyra_DATA_W = 16;
	input wire signed [15:0] n_in;
	input wire signed [15:0] e_in;
	input wire signed [15:0] s_in;
	input wire signed [15:0] w_in;
	output wire signed [15:0] out;
	reg signed [15:0] a;
	reg signed [15:0] b;
	reg signed [15:0] c;
	reg signed [15:0] acc;
	reg signed [15:0] acc_next;
	wire signed [15:0] sample_x;
	wire signed [15:0] const_x;
	function automatic signed [15:0] sv2v_cast_16_signed;
		input reg signed [15:0] inp;
		sv2v_cast_16_signed = inp;
	endfunction
	assign sample_x = sv2v_cast_16_signed(sample_in);
	assign const_x = sv2v_cast_16_signed($signed($signed(cfg[10-:8])));
	function automatic [2:0] sv2v_cast_95114;
		input reg [2:0] inp;
		sv2v_cast_95114 = inp;
	endfunction
	always @(*) begin
		if (_sv2v_0)
			;
		case (cfg[19-:3])
			sv2v_cast_95114(0): a = 1'sb0;
			sv2v_cast_95114(1): a = n_in;
			sv2v_cast_95114(2): a = e_in;
			sv2v_cast_95114(3): a = s_in;
			sv2v_cast_95114(4): a = w_in;
			sv2v_cast_95114(5): a = sample_x;
			sv2v_cast_95114(6): a = const_x;
			sv2v_cast_95114(7): a = acc;
			default: a = 1'sb0;
		endcase
		case (cfg[16-:3])
			sv2v_cast_95114(0): b = 1'sb0;
			sv2v_cast_95114(1): b = n_in;
			sv2v_cast_95114(2): b = e_in;
			sv2v_cast_95114(3): b = s_in;
			sv2v_cast_95114(4): b = w_in;
			sv2v_cast_95114(5): b = sample_x;
			sv2v_cast_95114(6): b = const_x;
			sv2v_cast_95114(7): b = acc;
			default: b = 1'sb0;
		endcase
		case (cfg[13-:3])
			sv2v_cast_95114(0): c = 1'sb0;
			sv2v_cast_95114(1): c = n_in;
			sv2v_cast_95114(2): c = e_in;
			sv2v_cast_95114(3): c = s_in;
			sv2v_cast_95114(4): c = w_in;
			sv2v_cast_95114(5): c = sample_x;
			sv2v_cast_95114(6): c = const_x;
			sv2v_cast_95114(7): c = acc;
			default: c = 1'sb0;
		endcase
	end
	reg signed [7:0] a_in;
	reg signed [7:0] b_in;
	reg signed [15:0] prod;
	reg signed [15:0] shifted_prod;
	reg signed [lyra_DATA_W:0] sum;
	function automatic signed [15:0] sv2v_cast_FFDAF_signed;
		input reg signed [15:0] inp;
		sv2v_cast_FFDAF_signed = inp;
	endfunction
	localparam signed [15:0] lyra_DATA_MAX = sv2v_cast_FFDAF_signed({1'b0, {15 {1'b1}}});
	localparam signed [15:0] lyra_DATA_MIN = sv2v_cast_FFDAF_signed({1'b1, {15 {1'b0}}});
	function automatic signed [7:0] sv2v_cast_BDDBA_signed;
		input reg signed [7:0] inp;
		sv2v_cast_BDDBA_signed = inp;
	endfunction
	function automatic signed [16:0] sv2v_cast_82B63_signed;
		input reg signed [16:0] inp;
		sv2v_cast_82B63_signed = inp;
	endfunction
	always @(*) begin
		if (_sv2v_0)
			;
		if (!a[15] && |a[14:7])
			a_in = sv2v_cast_BDDBA_signed({1'b0, {7 {1'b1}}});
		else if (a[15] && !(&a[14:7]))
			a_in = sv2v_cast_BDDBA_signed({1'b1, {7 {1'b0}}});
		else
			a_in = sv2v_cast_BDDBA_signed(a[7:0]);
		if (!b[15] && |b[14:7])
			b_in = sv2v_cast_BDDBA_signed({1'b0, {7 {1'b1}}});
		else if (b[15] && !(&b[14:7]))
			b_in = sv2v_cast_BDDBA_signed({1'b1, {7 {1'b0}}});
		else
			b_in = sv2v_cast_BDDBA_signed(b[7:0]);
		prod = a_in * b_in;
		shifted_prod = prod >>> cfg[2-:lyra_SHIFT_W];
		sum = sv2v_cast_82B63_signed(c) + sv2v_cast_82B63_signed(shifted_prod);
		acc_next = (sum[lyra_DATA_W] == sum[15] ? sv2v_cast_FFDAF_signed(sum[15:0]) : (sum[lyra_DATA_W] ? lyra_DATA_MIN : lyra_DATA_MAX));
	end
	always @(posedge clk or negedge rst_n)
		if (!rst_n)
			acc <= 1'sb0;
		else if (run_en)
			acc <= acc_next;
	assign out = acc;
	initial _sv2v_0 = 0;
endmodule
module ctx_mem (
	clk,
	rst_n,
	slot_sel_re,
	slot_sel_wr,
	slot_we,
	cfg_wr,
	cfg_sel
);
	localparam signed [31:0] lyra_ALU_OP_W = 3;
	localparam signed [31:0] lyra_IN_W = 8;
	localparam signed [31:0] lyra_CONST_W = lyra_IN_W;
	localparam signed [31:0] lyra_SEL_W = 3;
	localparam signed [31:0] lyra_ALU_CFG_W = ((lyra_ALU_OP_W + lyra_SEL_W) + lyra_SEL_W) + lyra_CONST_W;
	localparam signed [31:0] lyra_SHIFT_W = 3;
	localparam signed [31:0] lyra_MAC_CFG_W = (((lyra_SEL_W + lyra_SEL_W) + lyra_SEL_W) + lyra_CONST_W) + lyra_SHIFT_W;
	localparam signed [31:0] lyra_MAX_CFG_W = (lyra_ALU_CFG_W > lyra_MAC_CFG_W ? lyra_ALU_CFG_W : lyra_MAC_CFG_W);
	parameter signed [31:0] CFG_W = lyra_MAX_CFG_W;
	input wire clk;
	input wire rst_n;
	localparam signed [31:0] lyra_N_SLOTS = 2;
	localparam signed [31:0] lyra_SLOT_W = 1;
	input wire [0:0] slot_sel_re;
	input wire [0:0] slot_sel_wr;
	input wire slot_we;
	input wire [CFG_W - 1:0] cfg_wr;
	output wire [CFG_W - 1:0] cfg_sel;
	reg [(lyra_N_SLOTS * CFG_W) - 1:0] slots;
	assign cfg_sel = slots[slot_sel_re * CFG_W+:CFG_W];
	function automatic [CFG_W - 1:0] sv2v_cast_DA579;
		input reg [CFG_W - 1:0] inp;
		sv2v_cast_DA579 = inp;
	endfunction
	always @(posedge clk or negedge rst_n)
		if (!rst_n)
			slots <= {lyra_N_SLOTS {sv2v_cast_DA579(1'sb0)}};
		else if (slot_we)
			slots[slot_sel_wr * CFG_W+:CFG_W] <= cfg_wr;
endmodule
module cu (
	clk,
	rst_n,
	run,
	done,
	active_slot_write,
	flag,
	inst_addr,
	inst_re,
	inst_in,
	cfg_we,
	cfg_pe,
	cfg_slot,
	cfg_rec,
	sw_en,
	sw_vec,
	out_set,
	out_pe
);
	reg _sv2v_0;
	localparam signed [31:0] lyra_ROWS = 2;
	parameter signed [31:0] R = lyra_ROWS;
	localparam signed [31:0] lyra_COLS = 4;
	parameter signed [31:0] C = lyra_COLS;
	parameter signed [31:0] OUT_SEL_W = ((R * C) > 1 ? $clog2(R * C) : 1);
	input wire clk;
	input wire rst_n;
	input wire run;
	output wire done;
	input wire active_slot_write;
	output wire flag;
	localparam signed [31:0] lyra_MEM_AW = 8;
	output wire [7:0] inst_addr;
	output wire inst_re;
	localparam signed [31:0] lyra_MEM_W = 8;
	input wire [7:0] inst_in;
	output reg cfg_we;
	output wire [OUT_SEL_W - 1:0] cfg_pe;
	localparam signed [31:0] lyra_N_SLOTS = 2;
	localparam signed [31:0] lyra_SLOT_W = 1;
	output reg [0:0] cfg_slot;
	localparam signed [31:0] lyra_REC_BYTES = 3;
	localparam signed [31:0] lyra_REC_W = lyra_MEM_W * lyra_REC_BYTES;
	output reg [lyra_REC_W - 1:0] cfg_rec;
	output reg sw_en;
	output reg [((R * C) * lyra_SLOT_W) - 1:0] sw_vec;
	output reg out_set;
	output wire [OUT_SEL_W - 1:0] out_pe;
	localparam signed [31:0] lyra_LDCTX_REC_BYTE = 1;
	localparam signed [31:0] lyra_LD_SLOT_W = 2;
	localparam signed [31:0] lyra_OPC_W = 3;
	localparam signed [31:0] lyra_NUM_PES = lyra_ROWS * lyra_COLS;
	localparam signed [31:0] lyra_SW_VEC_W = lyra_NUM_PES * lyra_SLOT_W;
	localparam signed [31:0] lyra_SW_BYTES = (lyra_SW_VEC_W <= 4 ? 1 : 1 + ((lyra_SW_VEC_W + 7) / 8));
	localparam signed [31:0] lyra_WAIT_W = 13;
	function automatic signed [31:0] lyra_max5;
		input reg signed [159:0] vals;
		reg signed [31:0] m;
		begin
			m = vals[128+:32];
			begin : sv2v_autoblock_1
				integer i;
				for (i = 0; i <= 4; i = i + 1)
					if (vals[(4 - i) * 32+:32] > m)
						m = vals[(4 - i) * 32+:32];
			end
			lyra_max5 = m;
		end
	endfunction
	localparam signed [31:0] lyra_MAX_INST_W_UNALIGNED = lyra_max5({lyra_OPC_W, lyra_WAIT_W, lyra_LD_SLOT_W, lyra_SW_BYTES * lyra_MEM_W, (lyra_LDCTX_REC_BYTE * lyra_MEM_W) + lyra_REC_W});
	localparam signed [31:0] lyra_MAX_INST_W = (((lyra_MAX_INST_W_UNALIGNED + lyra_MEM_W) - 1) / lyra_MEM_W) * lyra_MEM_W;
	localparam signed [31:0] lyra_NUM_INST_BUF_ELEMS = lyra_MAX_INST_W / lyra_MEM_W;
	localparam signed [31:0] CNT_W = $clog2(lyra_NUM_INST_BUF_ELEMS + 1);
	localparam signed [31:0] lyra_WAIT_L_BYTE = 1;
	localparam signed [31:0] WAIT_LEN = 2;
	localparam signed [31:0] LDCTX_LEN = lyra_LDCTX_REC_BYTE + lyra_REC_BYTES;
	reg [7:0] pc;
	reg [7:0] pc_next;
	wire pc_en;
	reg byte_vld;
	reg [7:0] inst_buf [0:lyra_NUM_INST_BUF_ELEMS - 1];
	reg [CNT_W - 1:0] inst_buf_ptr;
	wire buf_ovr;
	wire take;
	wire ovf;
	reg [12:0] wait_buf;
	wire [12:0] wait_val;
	wire wait_go;
	wire [2:0] opcode;
	reg [CNT_W - 1:0] inst_len;
	wire complete;
	wire exec;
	wire exec_rsvd;
	reg done_q;
	reg flag_q;
	localparam signed [31:0] lyra_WAIT_H_BYTE = 0;
	localparam signed [31:0] lyra_OPC_LO = lyra_MEM_W - lyra_OPC_W;
	localparam signed [31:0] lyra_WAIT_H_HI = lyra_OPC_LO - 1;
	localparam signed [31:0] lyra_WAIT_H_W = lyra_WAIT_W - lyra_MEM_W;
	localparam signed [31:0] lyra_WAIT_H_LO = (lyra_WAIT_H_HI - lyra_WAIT_H_W) + 1;
	localparam signed [31:0] lyra_WAIT_L_HI = 7;
	localparam signed [31:0] lyra_WAIT_L_LO = 0;
	assign wait_val = {inst_buf[lyra_WAIT_H_BYTE][lyra_WAIT_H_HI:lyra_WAIT_H_LO], inst_buf[lyra_WAIT_L_BYTE][lyra_WAIT_L_HI:lyra_WAIT_L_LO]};
	function automatic [2:0] sv2v_cast_75CA2;
		input reg [2:0] inp;
		sv2v_cast_75CA2 = inp;
	endfunction
	assign wait_go = (exec && (opcode == sv2v_cast_75CA2(1))) && (wait_val != {13 {1'sb0}});
	assign pc_en = ((run && !done_q) && !wait_go) && (wait_buf <= 13'sd1);
	assign inst_re = pc_en;
	assign inst_addr = pc;
	always @(*) begin
		if (_sv2v_0)
			;
		pc_next = pc;
		if (pc_en)
			pc_next = pc + 1'b1;
		else if (byte_vld && !run)
			pc_next = pc - 1'b1;
	end
	always @(posedge clk or negedge rst_n)
		if (!rst_n) begin
			pc <= 1'sb0;
			byte_vld <= 1'b0;
		end
		else begin
			pc <= pc_next;
			byte_vld <= inst_re;
		end
	always @(posedge clk or negedge rst_n)
		if (!rst_n)
			wait_buf <= 1'sb0;
		else if (run) begin
			if (wait_go)
				wait_buf <= wait_val;
			else if (wait_buf != {13 {1'sb0}})
				wait_buf <= wait_buf - 1'b1;
		end
	assign take = (byte_vld && run) && !done_q;
	assign buf_ovr = exec;
	function automatic signed [CNT_W - 1:0] sv2v_cast_7B3D1_signed;
		input reg signed [CNT_W - 1:0] inp;
		sv2v_cast_7B3D1_signed = inp;
	endfunction
	assign ovf = (take && !buf_ovr) && (inst_buf_ptr == sv2v_cast_7B3D1_signed(lyra_NUM_INST_BUF_ELEMS));
	always @(posedge clk or negedge rst_n)
		if (!rst_n)
			inst_buf_ptr <= 1'sb0;
		else if (buf_ovr)
			inst_buf_ptr <= (take ? sv2v_cast_7B3D1_signed(1) : {CNT_W {1'sb0}});
		else if (take && !ovf)
			inst_buf_ptr <= inst_buf_ptr + 1'b1;
	localparam signed [31:0] lyra_INST_PTR_W = (lyra_NUM_INST_BUF_ELEMS > 1 ? $clog2(lyra_NUM_INST_BUF_ELEMS) : 1);
	always @(posedge clk)
		if (take) begin
			if (buf_ovr)
				inst_buf[0] <= inst_in;
			else if (!ovf)
				inst_buf[inst_buf_ptr[lyra_INST_PTR_W - 1:0]] <= inst_in;
		end
	localparam signed [31:0] lyra_OPC_HI = 7;
	assign opcode = sv2v_cast_75CA2(inst_buf[0][lyra_OPC_HI:lyra_OPC_LO]);
	always @(*) begin
		if (_sv2v_0)
			;
		case (opcode)
			sv2v_cast_75CA2(1): inst_len = sv2v_cast_7B3D1_signed(WAIT_LEN);
			sv2v_cast_75CA2(2): inst_len = sv2v_cast_7B3D1_signed(LDCTX_LEN);
			sv2v_cast_75CA2(3): inst_len = sv2v_cast_7B3D1_signed(lyra_SW_BYTES);
			default: inst_len = sv2v_cast_7B3D1_signed(1);
		endcase
	end
	assign complete = (inst_buf_ptr != {CNT_W {1'sb0}}) && (inst_buf_ptr >= inst_len);
	assign exec = ((run && !done_q) && complete) && (wait_buf == {13 {1'sb0}});
	localparam signed [31:0] lyra_CL_COLS = 2;
	localparam signed [31:0] lyra_CL_ROWS = 2;
	localparam signed [31:0] lyra_PES_PER_CL = lyra_CL_ROWS * lyra_CL_COLS;
	localparam [0:0] lyra_MULTI_CL = lyra_NUM_PES > lyra_PES_PER_CL;
	assign exec_rsvd = exec && (|{((sv2v_cast_75CA2(6) ^ (opcode ^ opcode)) === (opcode ^ (sv2v_cast_75CA2(6) ^ sv2v_cast_75CA2(6)))) & ((((opcode ^ opcode) ^ (sv2v_cast_75CA2(6) ^ sv2v_cast_75CA2(6))) === (sv2v_cast_75CA2(6) ^ sv2v_cast_75CA2(6))) | 1'bx), ((sv2v_cast_75CA2(7) ^ (opcode ^ opcode)) === (opcode ^ (sv2v_cast_75CA2(7) ^ sv2v_cast_75CA2(7)))) & ((((opcode ^ opcode) ^ (sv2v_cast_75CA2(7) ^ sv2v_cast_75CA2(7))) === (sv2v_cast_75CA2(7) ^ sv2v_cast_75CA2(7))) | 1'bx)} || (!lyra_MULTI_CL && (opcode == sv2v_cast_75CA2(5))));
	localparam signed [31:0] lyra_NUM_CL = (lyra_MULTI_CL ? lyra_NUM_PES / lyra_PES_PER_CL : 1);
	localparam signed [31:0] lyra_CL_W = (lyra_NUM_CL > 1 ? $clog2(lyra_NUM_CL) : 1);
	reg [lyra_CL_W - 1:0] cl_reg;
	reg cl_bad;
	localparam signed [31:0] lyra_CL_N_W = lyra_MEM_W - lyra_OPC_W;
	wire [lyra_CL_N_W - 1:0] cl_n;
	wire cl_set;
	wire cl_err;
	localparam signed [31:0] lyra_CL_N_HI = lyra_CL_N_W - 1;
	localparam signed [31:0] lyra_CL_N_LO = 0;
	assign cl_n = inst_buf[0][lyra_CL_N_HI:lyra_CL_N_LO];
	localparam signed [31:0] lyra_LDCTX_SLOT_HI = lyra_OPC_LO - 1;
	localparam signed [31:0] lyra_LDCTX_SLOT_LO = (lyra_LDCTX_SLOT_HI - lyra_LD_SLOT_W) + 1;
	localparam signed [31:0] lyra_LDCTX_PE_HI = lyra_LDCTX_SLOT_LO - 1;
	localparam signed [31:0] lyra_LD_PE_W = 2;
	localparam signed [31:0] lyra_LDCTX_PE_LO = (lyra_LDCTX_PE_HI - lyra_LD_PE_W) + 1;
	localparam signed [31:0] lyra_OUT_X = lyra_OPC_LO - 1;
	localparam signed [31:0] lyra_OUT_PE_HI = lyra_OUT_X - 1;
	localparam signed [31:0] lyra_OUT_PE_W = 2;
	localparam signed [31:0] lyra_OUT_PE_LO = (lyra_OUT_PE_HI - lyra_OUT_PE_W) + 1;
	function automatic signed [31:0] sv2v_cast_32_signed;
		input reg signed [31:0] inp;
		sv2v_cast_32_signed = inp;
	endfunction
	generate
		if (lyra_MULTI_CL) begin : gen_cluster_reg
			assign cl_set = exec && (opcode == sv2v_cast_75CA2(5));
			assign cl_err = cl_set && (sv2v_cast_32_signed(cl_n) >= lyra_NUM_CL);
			always @(posedge clk or negedge rst_n)
				if (!rst_n) begin
					cl_reg <= 1'sb0;
					cl_bad <= 1'b0;
				end
				else if (cl_set) begin
					cl_reg <= cl_n[lyra_CL_W - 1:0];
					cl_bad <= sv2v_cast_32_signed(cl_n) >= lyra_NUM_CL;
				end
			assign cfg_pe = {cl_reg, inst_buf[0][lyra_LDCTX_PE_LO+:lyra_LD_PE_W]};
			assign out_pe = {cl_reg, inst_buf[0][lyra_OUT_PE_LO+:lyra_OUT_PE_W]};
		end
		else begin : gen_no_cluster_reg
			assign cl_set = 1'b0;
			assign cl_err = 1'b0;
			wire [lyra_CL_W:1] sv2v_tmp_79C71;
			assign sv2v_tmp_79C71 = 1'sb0;
			always @(*) cl_reg = sv2v_tmp_79C71;
			wire [1:1] sv2v_tmp_512F6;
			assign sv2v_tmp_512F6 = 1'b0;
			always @(*) cl_bad = sv2v_tmp_512F6;
			assign cfg_pe = inst_buf[0][lyra_LDCTX_PE_LO+:OUT_SEL_W];
			assign out_pe = inst_buf[0][lyra_OUT_PE_LO+:OUT_SEL_W];
		end
	endgenerate
	reg [(lyra_SW_BYTES * lyra_MEM_W) - 1:0] sw_cat;
	always @(*) begin
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_2
			reg signed [31:0] i;
			for (i = 0; i < lyra_SW_BYTES; i = i + 1)
				sw_cat[((lyra_SW_BYTES - 1) - i) * lyra_MEM_W+:lyra_MEM_W] = inst_buf[i];
		end
	end
	always @(*) begin
		if (_sv2v_0)
			;
		cfg_we = 1'b0;
		sw_en = 1'b0;
		out_set = 1'b0;
		cfg_slot = inst_buf[0][lyra_LDCTX_SLOT_LO+:lyra_SLOT_W];
		begin : sv2v_autoblock_3
			reg signed [31:0] i;
			for (i = 0; i < lyra_REC_BYTES; i = i + 1)
				cfg_rec[(2 - i) * lyra_MEM_W+:lyra_MEM_W] = inst_buf[lyra_LDCTX_REC_BYTE + i];
		end
		sw_vec = sw_cat[lyra_SW_VEC_W - 1:0];
		if (exec)
			case (opcode)
				sv2v_cast_75CA2(2): cfg_we = !cl_bad;
				sv2v_cast_75CA2(3): sw_en = 1'b1;
				sv2v_cast_75CA2(4): out_set = !cl_bad;
				default:
					;
			endcase
	end
	always @(posedge clk or negedge rst_n)
		if (!rst_n) begin
			done_q <= 1'b0;
			flag_q <= 1'b0;
		end
		else begin
			if ((exec && (opcode == sv2v_cast_75CA2(0))) || exec_rsvd)
				done_q <= 1'b1;
			if (((exec_rsvd || ovf) || active_slot_write) || cl_err)
				flag_q <= 1'b1;
		end
	assign done = done_q;
	assign flag = flag_q;
	initial _sv2v_0 = 0;
endmodule
module fill (
	clk,
	rst_n,
	cfg_en,
	cfg_in,
	fill_we,
	fill_addr,
	fill_din,
	fill_busy
);
	input wire clk;
	input wire rst_n;
	input wire cfg_en;
	input wire cfg_in;
	output wire fill_we;
	localparam signed [31:0] lyra_MEM_AW = 8;
	output wire [7:0] fill_addr;
	localparam signed [31:0] lyra_MEM_W = 8;
	output wire [7:0] fill_din;
	output wire fill_busy;
	localparam signed [31:0] BIT_W = 3;
	reg [7:0] cfg_buf;
	reg [2:0] bit_ctr;
	reg [7:0] mem_ptr;
	reg pend;
	wire last_bit;
	function automatic signed [2:0] sv2v_cast_6AF87_signed;
		input reg signed [2:0] inp;
		sv2v_cast_6AF87_signed = inp;
	endfunction
	assign last_bit = bit_ctr == sv2v_cast_6AF87_signed(7);
	always @(posedge clk or negedge rst_n)
		if (!rst_n) begin
			bit_ctr <= 1'sb0;
			mem_ptr <= 1'sb0;
			pend <= 1'b0;
		end
		else begin
			pend <= cfg_en && last_bit;
			if (cfg_en) begin
				bit_ctr <= (last_bit ? {3 {1'sb0}} : bit_ctr + 1'b1);
				if (pend)
					mem_ptr <= mem_ptr + 1'b1;
			end
			else begin
				bit_ctr <= 1'sb0;
				mem_ptr <= 1'sb0;
			end
		end
	always @(posedge clk)
		if (cfg_en)
			cfg_buf <= {cfg_buf[6:0], cfg_in};
	assign fill_we = pend;
	assign fill_addr = mem_ptr;
	assign fill_din = cfg_buf;
	assign fill_busy = cfg_en || pend;
endmodule
module mem (
	clk,
	we,
	re,
	addr,
	din,
	dout
);
	input wire clk;
	input wire we;
	input wire re;
	localparam signed [31:0] lyra_MEM_AW = 8;
	input wire [7:0] addr;
	localparam signed [31:0] lyra_MEM_W = 8;
	input wire [7:0] din;
	output wire [7:0] dout;
	RM_IHPSG13_1P_256x8_c3_bm_bist u_macro(
		.A_CLK(clk),
		.A_MEN(1'b1),
		.A_WEN(we),
		.A_REN(re),
		.A_ADDR(addr),
		.A_DIN(din),
		.A_DOUT(dout),
		.A_BM(8'hff),
		.A_DLY(1'b1),
		.A_BIST_CLK(1'b0),
		.A_BIST_EN(1'b0),
		.A_BIST_MEN(1'b0),
		.A_BIST_WEN(1'b0),
		.A_BIST_REN(1'b0),
		.A_BIST_ADDR(8'h00),
		.A_BIST_DIN(8'h00),
		.A_BIST_BM(8'h00)
	);
endmodule
module cluster (
	clk,
	rst_n,
	run_en,
	cfg_we,
	cfg_pe,
	cfg_slot,
	cfg_rec,
	sw_en,
	sw_vec,
	out_set,
	out_pe,
	active_slot_write,
	sample_in,
	result_out,
	result_full
);
	reg _sv2v_0;
	localparam signed [31:0] lyra_ROWS = 2;
	parameter signed [31:0] R = lyra_ROWS;
	localparam signed [31:0] lyra_COLS = 4;
	parameter signed [31:0] C = lyra_COLS;
	parameter signed [31:0] OUT_SEL_W = ((R * C) > 1 ? $clog2(R * C) : 1);
	parameter [(R * C) - 1:0] GRID_MAC = 1'sb1;
	input wire clk;
	input wire rst_n;
	input wire run_en;
	input wire cfg_we;
	input wire [OUT_SEL_W - 1:0] cfg_pe;
	localparam signed [31:0] lyra_N_SLOTS = 2;
	localparam signed [31:0] lyra_SLOT_W = 1;
	input wire [0:0] cfg_slot;
	localparam signed [31:0] lyra_MEM_W = 8;
	localparam signed [31:0] lyra_REC_BYTES = 3;
	localparam signed [31:0] lyra_REC_W = lyra_MEM_W * lyra_REC_BYTES;
	input wire [lyra_REC_W - 1:0] cfg_rec;
	input wire sw_en;
	input wire [((R * C) * lyra_SLOT_W) - 1:0] sw_vec;
	input wire out_set;
	input wire [OUT_SEL_W - 1:0] out_pe;
	output reg active_slot_write;
	localparam signed [31:0] lyra_IN_W = 8;
	input wire signed [7:0] sample_in;
	localparam signed [31:0] lyra_OUT_W = lyra_IN_W;
	output reg signed [7:0] result_out;
	localparam signed [31:0] lyra_DATA_W = 16;
	output reg signed [15:0] result_full;
	localparam signed [31:0] lyra_CL_COLS = 2;
	localparam signed [31:0] lyra_CL_ROWS = 2;
	localparam signed [31:0] lyra_NUM_PES = lyra_ROWS * lyra_COLS;
	localparam signed [31:0] lyra_PES_PER_CL = lyra_CL_ROWS * lyra_CL_COLS;
	localparam [0:0] lyra_MULTI_CL = lyra_NUM_PES > lyra_PES_PER_CL;
	generate
		if (lyra_MULTI_CL && (((R % lyra_CL_ROWS) != 0) || ((C % lyra_CL_COLS) != 0))) begin : g_cluster_tiling
			initial $display("Error [elaboration] src/rtl/core/cluster.sv:37:9 - cluster.g_cluster_tiling\n msg: ", "cluster: with more than %0d PEs ROWS and COLS must both be even (R = %0d, C = %0d)", lyra_PES_PER_CL, R, C);
		end
	endgenerate
	function automatic signed [7:0] sv2v_cast_CC200_signed;
		input reg signed [7:0] inp;
		sv2v_cast_CC200_signed = inp;
	endfunction
	localparam signed [7:0] OUT_MAX = sv2v_cast_CC200_signed({1'b0, {7 {1'b1}}});
	localparam signed [7:0] OUT_MIN = sv2v_cast_CC200_signed({1'b1, {7 {1'b0}}});
	wire signed [15:0] pe_out [0:R - 1][0:C - 1];
	wire signed [15:0] pe_flat [0:(R * C) - 1];
	reg [0:0] sel [0:(R * C) - 1];
	reg [OUT_SEL_W - 1:0] out_sel;
	always @(posedge clk or negedge rst_n)
		if (!rst_n) begin : sv2v_autoblock_1
			reg signed [31:0] i;
			for (i = 0; i < (R * C); i = i + 1)
				sel[i] <= 1'sb0;
		end
		else if (sw_en) begin : sv2v_autoblock_2
			reg signed [31:0] i;
			for (i = 0; i < (R * C); i = i + 1)
				sel[i] <= sw_vec[(((R * C) - 1) - i) * lyra_SLOT_W+:lyra_SLOT_W];
		end
	always @(posedge clk or negedge rst_n)
		if (!rst_n)
			out_sel <= 1'sb0;
		else if (out_set)
			out_sel <= out_pe;
	function automatic signed [31:0] lyra_pe_addr;
		input reg signed [31:0] r;
		input reg signed [31:0] c;
		reg [0:1] _sv2v_jump;
		begin
			_sv2v_jump = 2'b00;
			if (!lyra_MULTI_CL) begin
				lyra_pe_addr = (r * lyra_COLS) + c;
				_sv2v_jump = 2'b11;
			end
			if (_sv2v_jump == 2'b00) begin
				lyra_pe_addr = (((((r / lyra_CL_ROWS) * (lyra_COLS / lyra_CL_COLS)) + (c / lyra_CL_COLS)) * lyra_PES_PER_CL) + ((r % lyra_CL_ROWS) * lyra_CL_COLS)) + (c % lyra_CL_COLS);
				_sv2v_jump = 2'b11;
			end
		end
	endfunction
	function automatic signed [31:0] sv2v_cast_32_signed;
		input reg signed [31:0] inp;
		sv2v_cast_32_signed = inp;
	endfunction
	always @(*) begin
		if (_sv2v_0)
			;
		active_slot_write = 1'b0;
		begin : sv2v_autoblock_3
			reg signed [31:0] i;
			for (i = 0; i < (R * C); i = i + 1)
				if (cfg_we && (sv2v_cast_32_signed(cfg_pe) == lyra_pe_addr(i / C, i % C)))
					active_slot_write = cfg_slot == sel[i];
		end
	end
	genvar _gv_r_1;
	genvar _gv_c_1;
	localparam signed [31:0] lyra_ALU_OP_W = 3;
	localparam signed [31:0] lyra_CONST_W = lyra_IN_W;
	localparam signed [31:0] lyra_SEL_W = 3;
	localparam signed [31:0] lyra_ALU_CFG_W = ((lyra_ALU_OP_W + lyra_SEL_W) + lyra_SEL_W) + lyra_CONST_W;
	localparam signed [31:0] lyra_SHIFT_W = 3;
	localparam signed [31:0] lyra_MAC_CFG_W = (((lyra_SEL_W + lyra_SEL_W) + lyra_SEL_W) + lyra_CONST_W) + lyra_SHIFT_W;
	localparam signed [31:0] lyra_SAMPLE_ALL = 0;
	localparam signed [31:0] lyra_SAMPLE_PES = lyra_SAMPLE_ALL;
	function automatic [(((lyra_ALU_OP_W + lyra_SEL_W) + lyra_SEL_W) + lyra_CONST_W) - 1:0] sv2v_cast_5AE79;
		input reg [(((lyra_ALU_OP_W + lyra_SEL_W) + lyra_SEL_W) + lyra_CONST_W) - 1:0] inp;
		sv2v_cast_5AE79 = inp;
	endfunction
	function automatic [((((lyra_SEL_W + lyra_SEL_W) + lyra_SEL_W) + lyra_CONST_W) + lyra_SHIFT_W) - 1:0] sv2v_cast_2A3F2;
		input reg [((((lyra_SEL_W + lyra_SEL_W) + lyra_SEL_W) + lyra_CONST_W) + lyra_SHIFT_W) - 1:0] inp;
		sv2v_cast_2A3F2 = inp;
	endfunction
	generate
		for (_gv_r_1 = 0; _gv_r_1 < R; _gv_r_1 = _gv_r_1 + 1) begin : gen_row
			localparam r = _gv_r_1;
			for (_gv_c_1 = 0; _gv_c_1 < C; _gv_c_1 = _gv_c_1 + 1) begin : gen_col
				localparam c = _gv_c_1;
				localparam signed [31:0] IDX = (r * C) + c;
				wire signed [15:0] n_wire;
				wire signed [15:0] e_wire;
				wire signed [15:0] s_wire;
				wire signed [15:0] w_wire;
				wire signed [7:0] samp_wire;
				if (r == 0) begin : gen_n_edge
					assign n_wire = 1'sb0;
				end
				else begin : gen_n_pe
					assign n_wire = pe_out[r - 1][c];
				end
				if (r == (R - 1)) begin : gen_s_edge
					assign s_wire = 1'sb0;
				end
				else begin : gen_s_pe
					assign s_wire = pe_out[r + 1][c];
				end
				if (c == 0) begin : gen_w_edge
					assign w_wire = 1'sb0;
				end
				else begin : gen_w_pe
					assign w_wire = pe_out[r][c - 1];
				end
				if (c == (C - 1)) begin : gen_e_edge
					assign e_wire = 1'sb0;
				end
				else begin : gen_e_pe
					assign e_wire = pe_out[r][c + 1];
				end
				if (1) begin : gen_samp_on
					assign samp_wire = sample_in;
				end
				assign pe_flat[IDX] = pe_out[r][c];
				wire pe_we;
				assign pe_we = cfg_we & (sv2v_cast_32_signed(cfg_pe) == lyra_pe_addr(r, c));
				if (GRID_MAC[IDX] == 1'd0) begin : gen_alu
					wire [lyra_ALU_CFG_W - 1:0] cfg_bits;
					ctx_mem #(.CFG_W(lyra_ALU_CFG_W)) u_ctx(
						.clk(clk),
						.rst_n(rst_n),
						.slot_sel_re(sel[IDX]),
						.slot_sel_wr(cfg_slot),
						.slot_we(pe_we),
						.cfg_wr(cfg_rec[lyra_ALU_CFG_W - 1:0]),
						.cfg_sel(cfg_bits)
					);
					alu_pe u_pe(
						.clk(clk),
						.rst_n(rst_n),
						.run_en(run_en),
						.cfg(sv2v_cast_5AE79(cfg_bits)),
						.sample_in(samp_wire),
						.n_in(n_wire),
						.e_in(e_wire),
						.s_in(s_wire),
						.w_in(w_wire),
						.out(pe_out[r][c])
					);
				end
				else begin : gen_mac
					wire [lyra_MAC_CFG_W - 1:0] cfg_bits;
					ctx_mem #(.CFG_W(lyra_MAC_CFG_W)) u_ctx(
						.clk(clk),
						.rst_n(rst_n),
						.slot_sel_re(sel[IDX]),
						.slot_sel_wr(cfg_slot),
						.slot_we(pe_we),
						.cfg_wr(cfg_rec[lyra_MAC_CFG_W - 1:0]),
						.cfg_sel(cfg_bits)
					);
					mac_pe u_pe(
						.clk(clk),
						.rst_n(rst_n),
						.run_en(run_en),
						.cfg(sv2v_cast_2A3F2(cfg_bits)),
						.sample_in(samp_wire),
						.n_in(n_wire),
						.e_in(e_wire),
						.s_in(s_wire),
						.w_in(w_wire),
						.out(pe_out[r][c])
					);
				end
			end
		end
	endgenerate
	reg fits;
	always @(*) begin
		if (_sv2v_0)
			;
		result_full = 1'sb0;
		begin : sv2v_autoblock_4
			reg signed [31:0] i;
			for (i = 0; i < (R * C); i = i + 1)
				if (sv2v_cast_32_signed(out_sel) == lyra_pe_addr(i / C, i % C))
					result_full = pe_flat[i];
		end
		fits = &result_full[15:7] | ~(|result_full[15:7]);
		if (fits)
			result_out = sv2v_cast_CC200_signed(result_full[7:0]);
		else if (result_full[15])
			result_out = OUT_MIN;
		else
			result_out = OUT_MAX;
	end
	initial _sv2v_0 = 0;
endmodule
module core (
	clk,
	rst_n,
	run,
	cfg_en,
	cfg_in,
	sample_in,
	result_out,
	result_full,
	done,
	flag
);
	localparam signed [31:0] lyra_ROWS = 2;
	parameter signed [31:0] R = lyra_ROWS;
	localparam signed [31:0] lyra_COLS = 4;
	parameter signed [31:0] C = lyra_COLS;
	parameter [(R * C) - 1:0] GRID_MAC = 1'sb1;
	input wire clk;
	input wire rst_n;
	input wire run;
	input wire cfg_en;
	input wire cfg_in;
	localparam signed [31:0] lyra_IN_W = 8;
	input wire signed [7:0] sample_in;
	localparam signed [31:0] lyra_OUT_W = lyra_IN_W;
	output wire signed [7:0] result_out;
	localparam signed [31:0] lyra_DATA_W = 16;
	output wire signed [15:0] result_full;
	output wire done;
	output wire flag;
	localparam signed [31:0] PE_SEL_W = ((R * C) > 1 ? $clog2(R * C) : 1);
	wire fill_we;
	wire fill_busy;
	localparam signed [31:0] lyra_MEM_AW = 8;
	wire [7:0] fill_addr;
	localparam signed [31:0] lyra_MEM_W = 8;
	wire [7:0] fill_din;
	wire [7:0] inst_addr;
	wire inst_re;
	wire [7:0] inst_in;
	wire cfg_we;
	wire sw_en;
	wire out_set;
	wire active_slot_write;
	wire [PE_SEL_W - 1:0] cfg_pe;
	wire [PE_SEL_W - 1:0] out_pe;
	localparam signed [31:0] lyra_N_SLOTS = 2;
	localparam signed [31:0] lyra_SLOT_W = 1;
	wire [0:0] cfg_slot;
	localparam signed [31:0] lyra_REC_BYTES = 3;
	localparam signed [31:0] lyra_REC_W = lyra_MEM_W * lyra_REC_BYTES;
	wire [lyra_REC_W - 1:0] cfg_rec;
	wire [((R * C) * lyra_SLOT_W) - 1:0] sw_vec;
	reg cu_rst_n;
	always @(posedge clk or negedge rst_n)
		if (!rst_n)
			cu_rst_n <= 1'b0;
		else
			cu_rst_n <= ~fill_busy;
	fill u_fill(
		.clk(clk),
		.rst_n(rst_n),
		.cfg_en(cfg_en),
		.cfg_in(cfg_in),
		.fill_we(fill_we),
		.fill_addr(fill_addr),
		.fill_din(fill_din),
		.fill_busy(fill_busy)
	);
	mem u_mem(
		.clk(clk),
		.we(fill_we),
		.re(inst_re & cu_rst_n),
		.addr((cu_rst_n ? inst_addr : fill_addr)),
		.din(fill_din),
		.dout(inst_in)
	);
	cu #(
		.R(R),
		.C(C)
	) u_cu(
		.clk(clk),
		.rst_n(cu_rst_n),
		.run(run),
		.done(done),
		.active_slot_write(active_slot_write),
		.flag(flag),
		.inst_addr(inst_addr),
		.inst_re(inst_re),
		.inst_in(inst_in),
		.cfg_we(cfg_we),
		.cfg_pe(cfg_pe),
		.cfg_slot(cfg_slot),
		.cfg_rec(cfg_rec),
		.sw_en(sw_en),
		.sw_vec(sw_vec),
		.out_set(out_set),
		.out_pe(out_pe)
	);
	cluster #(
		.R(R),
		.C(C),
		.GRID_MAC(GRID_MAC)
	) u_cluster(
		.clk(clk),
		.rst_n(rst_n),
		.run_en(run),
		.cfg_we(cfg_we),
		.cfg_pe(cfg_pe),
		.cfg_slot(cfg_slot),
		.cfg_rec(cfg_rec),
		.sw_en(sw_en),
		.sw_vec(sw_vec),
		.out_set(out_set),
		.out_pe(out_pe),
		.active_slot_write(active_slot_write),
		.sample_in(sample_in),
		.result_out(result_out),
		.result_full(result_full)
	);
endmodule
module lyra_top (
	clk,
	rst_n,
	ena,
	ui_in,
	uo_out,
	uio_in,
	uio_out,
	uio_oe
);
	localparam signed [31:0] lyra_COLS = 4;
	localparam signed [31:0] lyra_ROWS = 2;
	parameter [(lyra_ROWS * lyra_COLS) - 1:0] GRID_MAC = 1'sb1;
	input wire clk;
	input wire rst_n;
	input wire ena;
	input wire [7:0] ui_in;
	output wire [7:0] uo_out;
	input wire [7:0] uio_in;
	output wire [7:0] uio_out;
	output wire [7:0] uio_oe;
	reg [1:0] run_s;
	reg [1:0] cfg_en_s;
	reg [1:0] cfg_in_s;
	always @(posedge clk or negedge rst_n)
		if (!rst_n) begin
			run_s <= 1'sb0;
			cfg_en_s <= 1'sb0;
			cfg_in_s <= 1'sb0;
		end
		else begin
			run_s <= {run_s[0], uio_in[2]};
			cfg_en_s <= {cfg_en_s[0], uio_in[0]};
			cfg_in_s <= {cfg_in_s[0], uio_in[1]};
		end
	localparam signed [31:0] lyra_IN_W = 8;
	localparam signed [31:0] lyra_OUT_W = lyra_IN_W;
	wire signed [7:0] result_out;
	localparam signed [31:0] lyra_DATA_W = 16;
	wire signed [15:0] result_full;
	wire done;
	wire flag;
	function automatic signed [7:0] sv2v_cast_BDDBA_signed;
		input reg signed [7:0] inp;
		sv2v_cast_BDDBA_signed = inp;
	endfunction
	core #(.GRID_MAC(GRID_MAC)) u_core(
		.clk(clk),
		.rst_n(rst_n),
		.run(run_s[1]),
		.cfg_en(cfg_en_s[1]),
		.cfg_in(cfg_in_s[1]),
		.sample_in(sv2v_cast_BDDBA_signed(ui_in)),
		.result_out(result_out),
		.result_full(result_full),
		.done(done),
		.flag(flag)
	);
	assign uo_out = $unsigned(result_out);
	assign uio_out = {3'b000, flag, done, 3'b000};
	assign uio_oe = 8'b00011000;
	wire unused;
	assign unused = &{ena, uio_in[7:3], result_full, 1'b0};
endmodule
