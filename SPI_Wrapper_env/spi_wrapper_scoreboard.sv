package spi_wrapper_scoreboard;
    import spi_wrapper_seq_item::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    class spi_wrapper_scoreboard extends uvm_scoreboard;
        `uvm_component_utils(spi_wrapper_scoreboard);

        integer correct_count;
        integer error_count;

        spi_wrapper_seq_item seq_item;
        uvm_analysis_export   #(spi_wrapper_seq_item) analysis_export;
        uvm_tlm_analysis_fifo #(spi_wrapper_seq_item) analysis_fifo;

        function new (string name="spi_wrapper_scoreboard", uvm_component parent=null);
            super.new(name, parent);
        endfunction

        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            analysis_export = new("analysis_export", this);
            analysis_fifo   = new("analysis_fifo", this);
        endfunction

        function void connect_phase (uvm_phase phase);
            super.connect_phase(phase);
            analysis_export.connect(analysis_fifo.analysis_export);
        endfunction

        task run_phase (uvm_phase phase);
            super.run_phase(phase);
            forever begin
                analysis_fifo.get(seq_item);
                // TODO: add scoreboard logic here
            end
        endtask

        function void report_phase (uvm_phase phase);
            super.report_phase(phase);
            `uvm_info(
                "report_phase",
                $sformatf("No. correct testcases %d", correct_count),
                UVM_NONE
            );
            `uvm_info(
                "report_phase",
                $sformatf("No. incorrect testcases %d", error_count),
                UVM_NONE
            );
        endfunction
    endclass
endpackage

