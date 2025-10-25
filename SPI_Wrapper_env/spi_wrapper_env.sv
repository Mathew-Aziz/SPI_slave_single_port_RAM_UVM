package spi_wrapper_env;
    import spi_wrapper_agent::*;
    // import spi_wrapper_scoreboard::*;
    import spi_wrapper_coverage::*;
    import uvm_pkg::*;
    `include "uvm_macros.svh";

    class spi_wrapper_env extends uvm_env;
        `uvm_component_utils(spi_wrapper_env);

        spi_wrapper_agent      agent;
        spi_wrapper_coverage   coverage;
        // spi_wrapper_scoreboard scoreboard;

        function new (string name="spi_wrapper_env", uvm_component parent=null);
            super.new(name, parent);
        endfunction

        function void build_phase (uvm_phase phase);
            super.build_phase(phase);
            agent      = spi_wrapper_agent::type_id::create("agent", this);
            // scoreboard = spi_wrapper_scoreboard::type_id::create("scoreboard", this);
            coverage   = spi_wrapper_coverage::type_id::create("coverage", this);
        endfunction

        function void connect_phase (uvm_phase phase);
            super.connect_phase(phase);
            // agent.analysis_port.connect(scoreboard.analysis_export);
            agent.analysis_port.connect(coverage.analysis_export);
        endfunction
    endclass
endpackage

