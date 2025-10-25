package spi_wrapper_coverage;
    import spi_wrapper_seq_item::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    class spi_wrapper_coverage extends uvm_component;
        `uvm_component_utils(spi_wrapper_coverage);

        spi_wrapper_seq_item seq_item;
        uvm_analysis_export   #(spi_wrapper_seq_item) analysis_export;
        uvm_tlm_analysis_fifo #(spi_wrapper_seq_item) analysis_fifo;

        covergroup cvg;
            // TODO: add coverage groups here
        endgroup

        function new (string name="spi_wrapper_coverage", uvm_component parent=null);
            super.new(name, parent);
            cvg = new();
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
                cvg.sample();
            end
        endtask
    endclass
endpackage

