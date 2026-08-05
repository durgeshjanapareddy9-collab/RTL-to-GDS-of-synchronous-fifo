# Load design
set REF_LIBS "/home/24bec016/RTL2GDSII_template/ref/lib/ndm/saed32rvt_c.ndm"
set TLIB_PATH "/home/24bec016/RTL2GDSII_template/ref/tech/milkyway/saed32nm_1p9m_mw.tf"
create_lib screenshot_lib -technology $TLIB_PATH -ref_libs $REF_LIBS
read_verilog ../results/sync_fifo_netlist.v
current_design sync_fifo
link_block
read_sdc ../results/sync_fifo.sdc
read_def ../results/sync_fifo.def

# Floorplan screenshot
zoom_to_fit
gui_start
after 2000
screenshot ../reports/01_floorplan.png

# Placement screenshot
select_objects [get_cells]
after 1000
screenshot ../reports/02_placement.png

# Routing screenshot (zoom to M1/M2)
deselect_all
zoom 0.5 0.5 0.7 0.7
after 1000
screenshot ../reports/03_routing_zoom.png

# Full routing view
zoom_to_fit
after 1000
screenshot ../reports/04_routing_full.png

gui_stop
exit
