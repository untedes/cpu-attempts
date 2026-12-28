module committer(
    input wire completed,
    input wire suppress_commit,
    input wire valid,
    input wire rf_write,

    output wire pc_en,
    output wire rf_write_en
);

    wire retire = valid && completed && !suppress_commit;

    assign pc_en       = retire;
    assign rf_write_en = retire && rf_write;

endmodule