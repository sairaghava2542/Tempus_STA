
set_multi_cpu_usage -localCpu 8
set_table_style -no_frame -fix_width -nosplit
read_lib ../../libs/liberty/FreePDK45_lib_v1.0_worst.lib
read_lib ../../libs/MACRO/LIBERTY/pllclk.lib
read_lib ../../libs/MACRO/LIBERTY/ram_256x16A.lib
read_lib ../../libs/MACRO/LIBERTY/rom_512x16A.lib
read_verilog ../../design/ECO_INIT_11_optSetup.enc.dat/dtmf_recvr_core.v.gz
set_top_module dtmf_recvr_core -ignore_undefined_cell
read_spef ../../design/SPEF/corner_worst_CMAX.spef.gz
read_sdc ../../design/dtmf_recvr_core.pr.sdc
set_delay_cal_mode -siAware true
set_si_mode -enable_delay_report true
set_si_mode -enable_glitch_report true
set_si_mode -enable_glitch_propagation true
set_si_mode -separate_delta_delay_on_data true
check_timing
check_timing > ${reportDir}/check_design.rpt
check_timing -verbose
report_design -all
check_design -all
check_design
check_timing -verbose  > ${reportDir}/check_timing.rpt
report_annotated_parasitics > sta_reports_Dec14-09:59:39/annotated_parasitics.rpt
report_analysis_summary
report_analysis_summary > ${reportDir}/report_analysis_summary.rpt
report_analysis_coverage > ${reportDir}/report_analysis_coverage.rpt
report_constraint -all_violators
report_constraint -all_violators > sta_reports_Dec14-09:59:39/all
report_constraint -all_violators > sta_reports_Dec14-09:59:39/all_violators.rpt
report_constraint -all_violators -late > sta_reports_Dec14-09:59:39/report_setup_late.rpt
report_constraint -all_violators -early > sta_reports_Dec14-09:59:39/report_hold_early.rpt
report_constraint -all_violators -drv_violation_type max_transition > sta_reports_Dec14-09:59:39/max_trans_report.rpt
report_constraint -all_violators -drv_violation_type min_transition > sta_reports_Dec14-09:59:39/min_trans_report.rpt
report_constraint -all_violators -drv_violation_type max_capacitance > sta_reports_Dec14-09:59:39/max_cap_report.rpt
report_constraint -all_violators -drv_violation_type min_capacitance > sta_reports_Dec14-09:59:39/min_cap_report.rpt
report_constraint -all_violators -drv_violation_type max_fanout > sta_reports_Dec14-09:59:39/max_fanout_report.rpt
report_timing -late -max_paths 50 -nworst 1 -path_type full_clock -net -fields {timing_point cell fanout load transition delay arrival} > ${reportDir}/setup_detailed_paths.rpt
report_timing -late
report_timing -early
report_timing -late -max_paths 50 -nworst 1 -path_type full_clock -net -fields {timing_point cell fanout load transition delay arrival} > ${reportDir}/setup_detailed_paths.rpt
report_timing -late -max_paths 50 -nworst 1 -path_type full_clock -net -format {timing_point cell fanout load transition delay arrival} > ${reportDir}/setup_detailed_paths.rpt
report_timing -early -max_paths 50 -nworst 1 -path_type full_clock -net -format {timing_point cell fanout load transition delay arrival} > ${reportDir}/hold_detailed_paths.rpt
report_timing -retime path_slew_propagation -max_paths 50 -path_type full_clock -net -format {timing_point cell fanout load transition delay arrival } > ${reportDir}/pba_detailed_paths.rpt
report_timing -late
change_cell -inst TDSP_CORE_INST/MPY_32_INST/p0041D -cell NAND2_16
change_cell -inst TDSP_CORE_INST/MPY_32_INST/p0041D -cell NAND2_X16
change_cell -inst TDSP_CORE_INST/MPY_32_INST/p0041D -cell NAND2_X8
change_cell -inst TDSP_CORE_INST/MPY_32_INST/p0041D -cell NAND2_X1
report_timing -late
add_repeater -term TDSP_CORE_INST/MPY_32_INST/p0041D -cell BUF_X16
add_repeater -term TDSP_CORE_INST/MPY_32_INST/p0041D -cell BUF_X16
add_repeater -term TDSP_CORE_INST/MPY_32_INST/M16X16_INST/mul_8_14/FE_PSC514_n_1670 -cell BUF_X16
add_repeater -term TDSP_CORE_INST/MPY_32_INST/inc_add_63_54/p2364A -cell BUF_X16
add_repeater -inst TDSP_CORE_INST/MPY_32_INST/inc_add_63_54/p2364A -cell BUF_X16
add_repeater -term TDSP_CORE_INST/TDSP_CORE_GLUE_INST/p0171A -cell BUF_X16
add_repeater -net TDSP_CORE_INST/MPY_32_INST/p0041D -cell BUF_X16
add_repeater -net TDSP_CORE_INST/MPY_32_INST/p0041D -cell BUF_X16
add_repeater -term TDSP_CORE_INST/MPY_32_INST/p0041D -cell BUF_X16
report_timing -late -net
add_repeater -net TDSP_CORE_INST/EXECUTE_INST/n_646 -cell BUF_X16
report_timing -late -net
update_timing
report_timing -late -net
add_repeater -net TDSP_CORE_INST/EXECUTE_INST/n_646 -cell BUF_X16 -name raghavbuf
update_timing
report_timing -late -net
add_repeater -net TDSP_CORE_INST/EXECUTE_INST/n_646 -cell BUF_X16 -name raghavbuf
add_repeater -net TDSP_CORE_INST/EXECUTE_INST/n1510D/A -cell BUF_X16 -name raghavbuf2
add_repeater -term TDSP_CORE_INST/EXECUTE_INST/n1510D/A -cell BUF_X16 -name raghavbuf2
report_timing -late
delete_repeater raghavbuf2
delete_repeater TDSP_CORE_INST/EXECUTE_INST/raghavbuf2
delete_repeater -help
delete_repeater -inst TDSP_CORE_INST/EXECUTE_INST/raghavbuf2
report_timing -late
report_timing -late
delete_repeater -inst TDSP_CORE_INST/EXECUTE_INST/raghavbuf
report_timing -late
write_eco_opt_db
report_timing -late
set_eco_opt_mode -verbose true
set_eco_opt_mode -load_eco_opt_db ecoTimingDB
eco_opt_design -setup
eco_opt_design -hold
eco_opt_design -drv
write_eco_opt_db
save_design sta_reports_Dec14-09:59:39/pre_eco_session.enc
exit


read_design sta_reports_Dec14-09:59:39/eco_opt_design_2ndsetup.enc.dat dtmf_recvr_core
write_eco_opt_db
set_eco_opt_mode -verbose true
set_eco_opt_mode -load_eco_opt_db ecoTimingDB
eco_opt_design -drv -setup -hold
set_eco_opt_mode -allow_multiple_incremental true
eco_opt_design -drv -setup -hold
set_eco_opt_mode -allow_multiple_incremental true
eco_opt_design -hold
report_timing -late
report_timing -early
report_timing -early  -max_paths 20
report_timing -early
report_timing -early  -n
report_timing -early  -net
report_timing -early  
change_cell -inst SPI_INST/FE_ESOC1078_spi_fs -cell BUF_X16
report_timing -from spi_fs  -to SPI_INST/present_state_reg[0]/D
report_timing -early  
change_cell -inst SPI_INST/FE_ESOC1123_spi_fs -cell BUF_X16
change_cell -inst SPI_INST/FE_ESOC1197_spi_fs -cell BUF_X16
change_cell -inst SPI_INST/FE_ESOC1231_spi_fs -cell BUF_X8
report_timing -from spi_fs  -to SPI_INST/present_state_reg[0]/D -early
change_cell -inst SPI_INST/FE_ESOC1231_spi_fs -cell BUF_X2
change_cell -inst SPI_INST/FE_ESOC1231_spi_fs -cell BUF_X2
change_cell -inst SPI_INST/FE_ESOC1197_spi_fs -cell BUF_X2
change_cell -inst SPI_INST/FE_ESOC1123_spi_fs -cell BUF_X2
change_cell -inst SPI_INST/FE_ESOC1078_spi_fs -cell BUF_X2
report_timing -from spi_fs  -to SPI_INST/present_state_reg[0]/D -early
change_cell -inst SPI_INST/FE_ESOC1078_spi_fs -cell BUF_X1
change_cell -inst SPI_INST/FE_ESOC1123_spi_fs -cell BUF_X1
change_cell -inst SPI_INST/FE_ESOC1197_spi_fs -cell BUF_X1
change_cell -inst SPI_INST/FE_ESOC1231_spi_fs -cell BUF_X1
report_timing -from spi_fs  -to SPI_INST/present_state_reg[0]/D -early
update_timing
report_timing -early
change_cell -inst SPI_INST/FE_ESOC1160_spi_fs -cell BUF_X1
report_timing -early
report_timing -early
add_repeater -term SPI_INST/FE_ESOC1078_spi_fs -cell BUF_X1
add_repeater -term SPI_INST/FE_ESOC1078_spi_fs -cell BUF_X1 -name ADDEDBUF
add_repeater -inst SPI_INST/FE_ESOC1078_spi_fs -cell BUF_X1 -name ADDEDBUF
add_repeater -term SPI_INST/FE_ESOC1078_spi_fs -cell BUF_X1 -name ADDEDBUF
add_repeater -cell SPI_INST/FE_ESOC1078_spi_fs -cell BUF_X1 -name ADDEDBUF
add_repeater -term SPI_INST/FE_ESOC1078_spi_fs -cell BUF_X1 -name ADDEDBUF
add_repeater -net SPI_INST/FE_ESOC1078_spi_fs -cell BUF_X1 -name ADDEDBUF
report_timing -early -n
report_timing -early -net
add_repeater -net SPI_INST/p8488A/ZN -cell BUF_X1 -name ADDEDBUF
add_repeater -term SPI_INST/p8488A/ZN -cell BUF_X1 -name ADDEDBUF
report_timing -early -net
add_repeater -term SPI_INST/p8488A/ZN -cell BUF_X1 -name ADDEDBUF
add_repeater -term SPI_INST/p8488A/ZN -cell BUF_X1 -name ADDEDBUF1
report_timing -early -net
add_repeater -term TDSP_CORE_INST/PROG_BUS_MACH_INST/FE_ESOC940_rom_data_15/A -cell BUF_X1 -name ADDEDBUF2
report_timing -early -net
report_timing -late -net
write_eco_opt_db
set_eco_opt_mode -verbose true
set_eco_opt_mode -load_eco_opt_db ecoTimingDB
eco_opt_design -setup
report_analysis_summary







set_multi_cpu_usage -localCpu 8
set_table_style -no_frame -fix_width -nosplit
read_lib ../../libs/liberty/FreePDK45_lib_v1.0_worst.lib
read_lib ../../libs/MACRO/LIBERTY/pllclk.lib
read_lib ../../libs/MACRO/LIBERTY/ram_256x16A.lib
read_lib ../../libs/MACRO/LIBERTY/rom_512x16A.lib
read_verilog ../../design/ECO_INIT_11_optSetup.enc.dat/dtmf_recvr_core.v.gz
set_top_module dtmf_recvr_core -ignore_undefined_cell
read_spef ../../design/SPEF/corner_worst_CMAX.spef.gz
read_sdc ../../design/dtmf_recvr_core.pr.sdc
set_delay_cal_mode -siAware true
set_si_mode -enable_delay_report true
set_si_mode -enable_glitch_report true
set_si_mode -enable_glitch_propagation true
set_si_mode -separate_delta_delay_on_data true
check_timing
check_timing > ${reportDir}/check_design.rpt
check_timing -verbose
report_design -all
check_design -all
check_design
check_timing -verbose  > ${reportDir}/check_timing.rpt
report_annotated_parasitics > sta_reports_Dec14-09:59:39/annotated_parasitics.rpt
report_analysis_summary
report_analysis_summary > ${reportDir}/report_analysis_summary.rpt
report_analysis_coverage > ${reportDir}/report_analysis_coverage.rpt
report_constraint -all_violators
report_constraint -all_violators > sta_reports_Dec14-09:59:39/all
report_constraint -all_violators > sta_reports_Dec14-09:59:39/all_violators.rpt
report_constraint -all_violators -late > sta_reports_Dec14-09:59:39/report_setup_late.rpt
report_constraint -all_violators -early > sta_reports_Dec14-09:59:39/report_hold_early.rpt
report_constraint -all_violators -drv_violation_type max_transition > sta_reports_Dec14-09:59:39/max_trans_report.rpt
report_constraint -all_violators -drv_violation_type min_transition > sta_reports_Dec14-09:59:39/min_trans_report.rpt
report_constraint -all_violators -drv_violation_type max_capacitance > sta_reports_Dec14-09:59:39/max_cap_report.rpt
report_constraint -all_violators -drv_violation_type min_capacitance > sta_reports_Dec14-09:59:39/min_cap_report.rpt
report_constraint -all_violators -drv_violation_type max_fanout > sta_reports_Dec14-09:59:39/max_fanout_report.rpt
report_timing -late -max_paths 50 -nworst 1 -path_type full_clock -net -fields {timing_point cell fanout load transition delay arrival} > ${reportDir}/setup_detailed_paths.rpt
report_timing -late
report_timing -early
report_timing -late -max_paths 50 -nworst 1 -path_type full_clock -net -fields {timing_point cell fanout load transition delay arrival} > ${reportDir}/setup_detailed_paths.rpt
report_timing -late -max_paths 50 -nworst 1 -path_type full_clock -net -format {timing_point cell fanout load transition delay arrival} > ${reportDir}/setup_detailed_paths.rpt
report_timing -early -max_paths 50 -nworst 1 -path_type full_clock -net -format {timing_point cell fanout load transition delay arrival} > ${reportDir}/hold_detailed_paths.rpt
report_timing -retime path_slew_propagation -max_paths 50 -path_type full_clock -net -format {timing_point cell fanout load transition delay arrival } > ${reportDir}/pba_detailed_paths.rpt
report_timing -late
change_cell -inst TDSP_CORE_INST/MPY_32_INST/p0041D -cell NAND2_16
change_cell -inst TDSP_CORE_INST/MPY_32_INST/p0041D -cell NAND2_X16
change_cell -inst TDSP_CORE_INST/MPY_32_INST/p0041D -cell NAND2_X8
change_cell -inst TDSP_CORE_INST/MPY_32_INST/p0041D -cell NAND2_X1
report_timing -late
add_repeater -term TDSP_CORE_INST/MPY_32_INST/p0041D -cell BUF_X16
add_repeater -term TDSP_CORE_INST/MPY_32_INST/p0041D -cell BUF_X16
add_repeater -term TDSP_CORE_INST/MPY_32_INST/M16X16_INST/mul_8_14/FE_PSC514_n_1670 -cell BUF_X16
add_repeater -term TDSP_CORE_INST/MPY_32_INST/inc_add_63_54/p2364A -cell BUF_X16
add_repeater -inst TDSP_CORE_INST/MPY_32_INST/inc_add_63_54/p2364A -cell BUF_X16
add_repeater -term TDSP_CORE_INST/TDSP_CORE_GLUE_INST/p0171A -cell BUF_X16
add_repeater -net TDSP_CORE_INST/MPY_32_INST/p0041D -cell BUF_X16
add_repeater -net TDSP_CORE_INST/MPY_32_INST/p0041D -cell BUF_X16
add_repeater -term TDSP_CORE_INST/MPY_32_INST/p0041D -cell BUF_X16
report_timing -late -net
add_repeater -net TDSP_CORE_INST/EXECUTE_INST/n_646 -cell BUF_X16
report_timing -late -net
update_timing
report_timing -late -net
add_repeater -net TDSP_CORE_INST/EXECUTE_INST/n_646 -cell BUF_X16 -name raghavbuf
update_timing
report_timing -late -net
add_repeater -net TDSP_CORE_INST/EXECUTE_INST/n_646 -cell BUF_X16 -name raghavbuf
add_repeater -net TDSP_CORE_INST/EXECUTE_INST/n1510D/A -cell BUF_X16 -name raghavbuf2
add_repeater -term TDSP_CORE_INST/EXECUTE_INST/n1510D/A -cell BUF_X16 -name raghavbuf2
report_timing -late
delete_repeater raghavbuf2
delete_repeater TDSP_CORE_INST/EXECUTE_INST/raghavbuf2
delete_repeater -help
delete_repeater -inst TDSP_CORE_INST/EXECUTE_INST/raghavbuf2
report_timing -late
report_timing -late
delete_repeater -inst TDSP_CORE_INST/EXECUTE_INST/raghavbuf
report_timing -late
write_eco_opt_db
report_timing -late
set_eco_opt_mode -verbose true
set_eco_opt_mode -load_eco_opt_db ecoTimingDB
eco_opt_design -setup
eco_opt_design -hold
eco_opt_design -drv
write_eco_opt_db
save_design sta_reports_Dec14-09:59:39/pre_eco_session.enc
exit


read_design sta_reports_Dec14-09:59:39/eco_opt_design_2ndsetup.enc.dat dtmf_recvr_core
write_eco_opt_db
set_eco_opt_mode -verbose true
set_eco_opt_mode -load_eco_opt_db ecoTimingDB
eco_opt_design -drv -setup -hold
set_eco_opt_mode -allow_multiple_incremental true
eco_opt_design -drv -setup -hold
set_eco_opt_mode -allow_multiple_incremental true
eco_opt_design -hold
report_timing -late
report_timing -early
report_timing -early  -max_paths 20
report_timing -early
report_timing -early  -n
report_timing -early  -net
report_timing -early  
change_cell -inst SPI_INST/FE_ESOC1078_spi_fs -cell BUF_X16
report_timing -from spi_fs  -to SPI_INST/present_state_reg[0]/D
report_timing -early  
change_cell -inst SPI_INST/FE_ESOC1123_spi_fs -cell BUF_X16
change_cell -inst SPI_INST/FE_ESOC1197_spi_fs -cell BUF_X16
change_cell -inst SPI_INST/FE_ESOC1231_spi_fs -cell BUF_X8
report_timing -from spi_fs  -to SPI_INST/present_state_reg[0]/D -early
change_cell -inst SPI_INST/FE_ESOC1231_spi_fs -cell BUF_X2
change_cell -inst SPI_INST/FE_ESOC1231_spi_fs -cell BUF_X2
change_cell -inst SPI_INST/FE_ESOC1197_spi_fs -cell BUF_X2
change_cell -inst SPI_INST/FE_ESOC1123_spi_fs -cell BUF_X2
change_cell -inst SPI_INST/FE_ESOC1078_spi_fs -cell BUF_X2
report_timing -from spi_fs  -to SPI_INST/present_state_reg[0]/D -early
change_cell -inst SPI_INST/FE_ESOC1078_spi_fs -cell BUF_X1
change_cell -inst SPI_INST/FE_ESOC1123_spi_fs -cell BUF_X1
change_cell -inst SPI_INST/FE_ESOC1197_spi_fs -cell BUF_X1
change_cell -inst SPI_INST/FE_ESOC1231_spi_fs -cell BUF_X1
report_timing -from spi_fs  -to SPI_INST/present_state_reg[0]/D -early
update_timing
report_timing -early
change_cell -inst SPI_INST/FE_ESOC1160_spi_fs -cell BUF_X1
report_timing -early
report_timing -early
add_repeater -term SPI_INST/FE_ESOC1078_spi_fs -cell BUF_X1
add_repeater -term SPI_INST/FE_ESOC1078_spi_fs -cell BUF_X1 -name ADDEDBUF
add_repeater -inst SPI_INST/FE_ESOC1078_spi_fs -cell BUF_X1 -name ADDEDBUF
add_repeater -term SPI_INST/FE_ESOC1078_spi_fs -cell BUF_X1 -name ADDEDBUF
add_repeater -cell SPI_INST/FE_ESOC1078_spi_fs -cell BUF_X1 -name ADDEDBUF
add_repeater -term SPI_INST/FE_ESOC1078_spi_fs -cell BUF_X1 -name ADDEDBUF
add_repeater -net SPI_INST/FE_ESOC1078_spi_fs -cell BUF_X1 -name ADDEDBUF
report_timing -early -n
report_timing -early -net
add_repeater -net SPI_INST/p8488A/ZN -cell BUF_X1 -name ADDEDBUF
add_repeater -term SPI_INST/p8488A/ZN -cell BUF_X1 -name ADDEDBUF
report_timing -early -net
add_repeater -term SPI_INST/p8488A/ZN -cell BUF_X1 -name ADDEDBUF
add_repeater -term SPI_INST/p8488A/ZN -cell BUF_X1 -name ADDEDBUF1
report_timing -early -net
add_repeater -term TDSP_CORE_INST/PROG_BUS_MACH_INST/FE_ESOC940_rom_data_15/A -cell BUF_X1 -name ADDEDBUF2
report_timing -early -net
report_timing -late -net
write_eco_opt_db
set_eco_opt_mode -verbose true
set_eco_opt_mode -load_eco_opt_db ecoTimingDB
eco_opt_design -setup
report_analysis_summary

set_multi_cpu_usage -localCpu 8
set_table_style -no_frame -fix_width -nosplit
read_lib ../../libs/liberty/FreePDK45_lib_v1.0_worst.lib
read_lib ../../libs/MACRO/LIBERTY/pllclk.lib
read_lib ../../libs/MACRO/LIBERTY/ram_256x16A.lib
read_lib ../../libs/MACRO/LIBERTY/rom_512x16A.lib
read_verilog ../../design/ECO_INIT_11_optSetup.enc.dat/dtmf_recvr_core.v.gz
set_top_module dtmf_recvr_core -ignore_undefined_cell
read_spef ../../design/SPEF/corner_worst_CMAX.spef.gz
read_sdc ../../design/dtmf_recvr_core.pr.sdc
set_delay_cal_mode -siAware true
set_si_mode -enable_delay_report true
set_si_mode -enable_glitch_report true
set_si_mode -enable_glitch_propagation true
set_si_mode -separate_delta_delay_on_data true
check_timing
check_timing > ${reportDir}/check_design.rpt
check_timing -verbose
report_design -all
check_design -all
check_design
check_timing -verbose  > ${reportDir}/check_timing.rpt
report_annotated_parasitics > sta_reports_Dec14-09:59:39/annotated_parasitics.rpt
report_analysis_summary
report_analysis_summary > ${reportDir}/report_analysis_summary.rpt
report_analysis_coverage > ${reportDir}/report_analysis_coverage.rpt
report_constraint -all_violators
report_constraint -all_violators > sta_reports_Dec14-09:59:39/all
report_constraint -all_violators > sta_reports_Dec14-09:59:39/all_violators.rpt
report_constraint -all_violators -late > sta_reports_Dec14-09:59:39/report_setup_late.rpt
report_constraint -all_violators -early > sta_reports_Dec14-09:59:39/report_hold_early.rpt
report_constraint -all_violators -drv_violation_type max_transition > sta_reports_Dec14-09:59:39/max_trans_report.rpt
report_constraint -all_violators -drv_violation_type min_transition > sta_reports_Dec14-09:59:39/min_trans_report.rpt
report_constraint -all_violators -drv_violation_type max_capacitance > sta_reports_Dec14-09:59:39/max_cap_report.rpt
report_constraint -all_violators -drv_violation_type min_capacitance > sta_reports_Dec14-09:59:39/min_cap_report.rpt
report_constraint -all_violators -drv_violation_type max_fanout > sta_reports_Dec14-09:59:39/max_fanout_report.rpt
report_timing -late -max_paths 50 -nworst 1 -path_type full_clock -net -fields {timing_point cell fanout load transition delay arrival} > ${reportDir}/setup_detailed_paths.rpt
report_timing -late
report_timing -early
report_timing -late -max_paths 50 -nworst 1 -path_type full_clock -net -fields {timing_point cell fanout load transition delay arrival} > ${reportDir}/setup_detailed_paths.rpt
report_timing -late -max_paths 50 -nworst 1 -path_type full_clock -net -format {timing_point cell fanout load transition delay arrival} > ${reportDir}/setup_detailed_paths.rpt
report_timing -early -max_paths 50 -nworst 1 -path_type full_clock -net -format {timing_point cell fanout load transition delay arrival} > ${reportDir}/hold_detailed_paths.rpt
report_timing -retime path_slew_propagation -max_paths 50 -path_type full_clock -net -format {timing_point cell fanout load transition delay arrival } > ${reportDir}/pba_detailed_paths.rpt
report_timing -late
change_cell -inst TDSP_CORE_INST/MPY_32_INST/p0041D -cell NAND2_16
change_cell -inst TDSP_CORE_INST/MPY_32_INST/p0041D -cell NAND2_X16
change_cell -inst TDSP_CORE_INST/MPY_32_INST/p0041D -cell NAND2_X8
change_cell -inst TDSP_CORE_INST/MPY_32_INST/p0041D -cell NAND2_X1
report_timing -late
add_repeater -term TDSP_CORE_INST/MPY_32_INST/p0041D -cell BUF_X16
add_repeater -term TDSP_CORE_INST/MPY_32_INST/p0041D -cell BUF_X16
add_repeater -term TDSP_CORE_INST/MPY_32_INST/M16X16_INST/mul_8_14/FE_PSC514_n_1670 -cell BUF_X16
add_repeater -term TDSP_CORE_INST/MPY_32_INST/inc_add_63_54/p2364A -cell BUF_X16
add_repeater -inst TDSP_CORE_INST/MPY_32_INST/inc_add_63_54/p2364A -cell BUF_X16
add_repeater -term TDSP_CORE_INST/TDSP_CORE_GLUE_INST/p0171A -cell BUF_X16
add_repeater -net TDSP_CORE_INST/MPY_32_INST/p0041D -cell BUF_X16
add_repeater -net TDSP_CORE_INST/MPY_32_INST/p0041D -cell BUF_X16
add_repeater -term TDSP_CORE_INST/MPY_32_INST/p0041D -cell BUF_X16
report_timing -late -net
add_repeater -net TDSP_CORE_INST/EXECUTE_INST/n_646 -cell BUF_X16
report_timing -late -net
update_timing
report_timing -late -net
add_repeater -net TDSP_CORE_INST/EXECUTE_INST/n_646 -cell BUF_X16 -name raghavbuf
update_timing
report_timing -late -net
add_repeater -net TDSP_CORE_INST/EXECUTE_INST/n_646 -cell BUF_X16 -name raghavbuf
add_repeater -net TDSP_CORE_INST/EXECUTE_INST/n1510D/A -cell BUF_X16 -name raghavbuf2
add_repeater -term TDSP_CORE_INST/EXECUTE_INST/n1510D/A -cell BUF_X16 -name raghavbuf2
report_timing -late
delete_repeater raghavbuf2
delete_repeater TDSP_CORE_INST/EXECUTE_INST/raghavbuf2
delete_repeater -help
delete_repeater -inst TDSP_CORE_INST/EXECUTE_INST/raghavbuf2
report_timing -late
report_timing -late
delete_repeater -inst TDSP_CORE_INST/EXECUTE_INST/raghavbuf
report_timing -late
write_eco_opt_db
report_timing -late
set_eco_opt_mode -verbose true
set_eco_opt_mode -load_eco_opt_db ecoTimingDB
eco_opt_design -setup
eco_opt_design -hold
eco_opt_design -drv
write_eco_opt_db
save_design sta_reports_Dec14-09:59:39/pre_eco_session.enc
exit


read_design sta_reports_Dec14-09:59:39/eco_opt_design_2ndsetup.enc.dat dtmf_recvr_core
write_eco_opt_db
set_eco_opt_mode -verbose true
set_eco_opt_mode -load_eco_opt_db ecoTimingDB
eco_opt_design -drv -setup -hold
set_eco_opt_mode -allow_multiple_incremental true
eco_opt_design -drv -setup -hold
set_eco_opt_mode -allow_multiple_incremental true
eco_opt_design -hold
report_timing -late
report_timing -early
report_timing -early  -max_paths 20
report_timing -early
report_timing -early  -n
report_timing -early  -net
report_timing -early  
change_cell -inst SPI_INST/FE_ESOC1078_spi_fs -cell BUF_X16
report_timing -from spi_fs  -to SPI_INST/present_state_reg[0]/D
report_timing -early  
change_cell -inst SPI_INST/FE_ESOC1123_spi_fs -cell BUF_X16
change_cell -inst SPI_INST/FE_ESOC1197_spi_fs -cell BUF_X16
change_cell -inst SPI_INST/FE_ESOC1231_spi_fs -cell BUF_X8
report_timing -from spi_fs  -to SPI_INST/present_state_reg[0]/D -early
change_cell -inst SPI_INST/FE_ESOC1231_spi_fs -cell BUF_X2
change_cell -inst SPI_INST/FE_ESOC1231_spi_fs -cell BUF_X2
change_cell -inst SPI_INST/FE_ESOC1197_spi_fs -cell BUF_X2
change_cell -inst SPI_INST/FE_ESOC1123_spi_fs -cell BUF_X2
change_cell -inst SPI_INST/FE_ESOC1078_spi_fs -cell BUF_X2
report_timing -from spi_fs  -to SPI_INST/present_state_reg[0]/D -early
change_cell -inst SPI_INST/FE_ESOC1078_spi_fs -cell BUF_X1
change_cell -inst SPI_INST/FE_ESOC1123_spi_fs -cell BUF_X1
change_cell -inst SPI_INST/FE_ESOC1197_spi_fs -cell BUF_X1
change_cell -inst SPI_INST/FE_ESOC1231_spi_fs -cell BUF_X1
report_timing -from spi_fs  -to SPI_INST/present_state_reg[0]/D -early
update_timing
report_timing -early
change_cell -inst SPI_INST/FE_ESOC1160_spi_fs -cell BUF_X1
report_timing -early
report_timing -early
add_repeater -term SPI_INST/FE_ESOC1078_spi_fs -cell BUF_X1
add_repeater -term SPI_INST/FE_ESOC1078_spi_fs -cell BUF_X1 -name ADDEDBUF
add_repeater -inst SPI_INST/FE_ESOC1078_spi_fs -cell BUF_X1 -name ADDEDBUF
add_repeater -term SPI_INST/FE_ESOC1078_spi_fs -cell BUF_X1 -name ADDEDBUF
add_repeater -cell SPI_INST/FE_ESOC1078_spi_fs -cell BUF_X1 -name ADDEDBUF
add_repeater -term SPI_INST/FE_ESOC1078_spi_fs -cell BUF_X1 -name ADDEDBUF
add_repeater -net SPI_INST/FE_ESOC1078_spi_fs -cell BUF_X1 -name ADDEDBUF
report_timing -early -n
report_timing -early -net
add_repeater -net SPI_INST/p8488A/ZN -cell BUF_X1 -name ADDEDBUF
add_repeater -term SPI_INST/p8488A/ZN -cell BUF_X1 -name ADDEDBUF
report_timing -early -net
add_repeater -term SPI_INST/p8488A/ZN -cell BUF_X1 -name ADDEDBUF
add_repeater -term SPI_INST/p8488A/ZN -cell BUF_X1 -name ADDEDBUF1
report_timing -early -net
add_repeater -term TDSP_CORE_INST/PROG_BUS_MACH_INST/FE_ESOC940_rom_data_15/A -cell BUF_X1 -name ADDEDBUF2
report_timing -early -net
report_timing -late -net
write_eco_opt_db
set_eco_opt_mode -verbose true
set_eco_opt_mode -load_eco_opt_db ecoTimingDB
eco_opt_design -setup
report_analysis_summary




===========================================================
eco_fix_setup -views {ss_125} -mask_constarint 0.1 # like not postive slage of 0.1 take safer margin as 1

=============================================================

  eco_fix_hold -views {ss_125} -buffer_list {buf1 buf 2 buf 3 }

  ==========================================================

  eco_fix_drc -views -methods {size_up buffering}



  ============================================================================================================
=============================================================================================================
https://www.scribd.com/presentation/794991030/VTP2024-BT07-Physical-Verification-v02
========================================================================================================
https://www.scribd.com/document/1054949913/Synthesis-to-Signoff-Full-Technical-Reference-Sessions
==========================================================================================================
https://www.scribd.com/document/1053885483/NVIDIA-Physical-Design-Flow-Complete-1
=========================================================================================================
https://www.scribd.com/document/396062961/Conformal-Verification-Guide-8-1

=========================================================================================================

https://www.scribd.com/document/1053885512/NVIDIA-Physical-Design-Flow-Complete

==========================================================================================================


