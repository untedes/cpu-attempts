module committer(
    input wire completed, suppress_commit, valid,
    output wire pc_en,
    output wire commit
);
    wire retire = valid && completed && !suppress_commit;
    assign pc_en  = retire;
    assign commit = retire;
endmodule