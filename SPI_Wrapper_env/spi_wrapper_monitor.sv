package spi_wrapper_monitor;
    import spi_wrapper_seq_item::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    class spi_wrapper_monitor extends uvm_monitor;
        `uvm_component_utils(spi_wrapper_monitor);

        virtual spi_wrapper_if w_if;
        spi_wrapper_seq_item   seq_item;
        uvm_analysis_port #(spi_wrapper_seq_item) analysis_port;

        function new (string name="spi_wrapper_monitor", uvm_component parent=null);
            super.new(name, parent);
        endfunction

        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            analysis_port = new("analysis_port", this);
        endfunction

        task run_phase (uvm_phase phase);
            super.run_phase(phase);
            forever begin
                seq_item = spi_wrapper_seq_item::type_id::create("seq_item");
                @(negedge w_if.clk);
                seq_item.MISO  = w_if.MISO;
                seq_item.MOSI  = w_if.MOSI;
                seq_item.rst_n = w_if.rst_n;
                seq_item.SS_n  = w_if.SS_n;
                analysis_port.write(seq_item);
                `uvm_info(
                    "run_phase",
                    seq_item.convert2string(),
                    UVM_HIGH
                );
            end
        endtask
    endclass
endpackage

