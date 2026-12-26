# Portable KV260 KriSTer build script
# Set KRISTER_TEMPLATE_DIR (Template_KriSTer checkout) and UPSTREAM_CORE_DIR (upstream MiSTer repo)
set script_dir [file dirname [file normalize [info script]]]
set repo_root  [file normalize [file join $script_dir ..]]
set krister_template_dir [expr {[info exists ::env(KRISTER_TEMPLATE_DIR)] ? $::env(KRISTER_TEMPLATE_DIR) : [file normalize [file join $repo_root .. Template_KriSTer]]}]
set upstream_core_dir    [expr {[info exists ::env(UPSTREAM_CORE_DIR)] ? $::env(UPSTREAM_CORE_DIR) : [file normalize [file join $repo_root upstream]]}]

# Auto-generated Vivado 2024.1 KV260 Bitstream Build for MiSTer core: msx
set proj_name "mister_msx_kv260"
set build_dir "$repo_root/vivado"
set part_name "xck26-sfvc784-2LV-c"
file mkdir $build_dir
create_project -force $proj_name $build_dir -part $part_name
catch { set_property board_part xilinx.com:kv260_som:part0:1.4 [current_project] }
set_param general.maxThreads 4
set rtl_files [list \
  "$krister_template_dir/rtl/kv260_clk_rst.sv" \
  "$krister_template_dir/rtl/kv260_hps_io.sv" \
  "$krister_template_dir/rtl/kv260_ddram_axi.sv" \
  "$krister_template_dir/rtl/kv260_sdram_bridge.sv" \
  "$krister_template_dir/rtl/kv260_ascal.sv" \
  "$krister_template_dir/rtl/kv260_gamma_lut.sv" \
  "$krister_template_dir/rtl/kv260_crt_filter.sv" \
  "$krister_template_dir/rtl/kv260_osd_overlay.sv" \
  "$krister_template_dir/rtl/kv260_audio_lpf.sv" \
  "$krister_template_dir/rtl/kv260_sys/altera_mf_components.vhd" \
  "$krister_template_dir/rtl/kv260_sys/mister_compat_shims.sv" \
  "$krister_template_dir/rtl/kv260_sys/kv260_mister_bridge.sv" \
  "$repo_root/rtl/pll.sv" \
  "$repo_root/rtl/kv260_unit_pkg.sv" \
  "$repo_root/rtl/emu_patched.sv" \
  "$repo_root/rtl/kv260_core_emu_adapter.sv" \
  "$krister_template_dir/rtl/kv260_sys/kv260_mister_sys_top.sv" \
  "$krister_template_dir/rtl/kv260_sys/kv260_template_bd_top.sv" \
  "$krister_template_dir/rtl/kv260_sys/kv260_template_bd_wrapper.v" \
  "$repo_root/rtl/tdi0_sd_card.sv" \
  "$repo_root/rtl/tdi1_opll.sv" \
  "$repo_root/rtl/tdi2_opm.sv" \
  "$repo_root/rtl/tdi3_opl4.sv" \
  "$repo_root/rtl/tdi4_scc.sv" \
  "$repo_root/rtl/tdi5_fdc.sv" \
  "$repo_root/rtl/tdi6_p5_wd2793.sv" \
  "$repo_root/rtl/tdi7_p6_msx2_ram.sv" \
  "$repo_root/rtl/tdi8_p7_latch_port.sv" \
  "$repo_root/rtl/tdi9_p8_kanji.sv" \
  "$repo_root/rtl/tdi10_p9_ocm.sv" \
  "$repo_root/rtl/tdi11_tms.sv" \
  "$repo_root/rtl/tdi12_p11_v99.sv" \
  "$repo_root/rtl/tdi13_video_idle.sv" \
  "$repo_root/rtl/tdi14_rtc.sv" \
  "$repo_root/rtl/tdi15_psg.sv" \
  "$repo_root/rtl/tdi16_p15_ppi.sv" \
  "$repo_root/rtl/tdi17_reset_status.sv" \
  "$repo_root/rtl/tdi18_p17_systimer.sv" \
  "$repo_root/rtl/tdi19_s1990.sv" \
  "$repo_root/rtl/tdi20_p19_turbor_pcm.sv" \
  "$repo_root/rtl/tdi21_turbor_pause.sv" \
  "$repo_root/rtl/tdi22_p21_ym2148.sv" \
  "$repo_root/rtl/tdi23_p22_msx_midi.sv" \
  "$repo_root/rtl/tdi24_p23_matsushita.sv" \
  "$repo_root/rtl/tdi25_p24_s1985.sv" \
  "$repo_root/rtl/tdi26_p25_kanji12.sv" \
  "$repo_root/rtl/tdi27_rensha_turbo.sv" \
  "$repo_root/rtl/tdi28_dac.sv" \
  "$repo_root/rtl/tdi29_p28_tc8566af.sv" \
  "$repo_root/rtl/tdi30_ascii8.sv" \
  "$repo_root/rtl/tdi31_ascii16.sv" \
  "$repo_root/rtl/tdi32_p31_ascii16x.sv" \
  "$repo_root/rtl/tdi33_p32_konami.sv" \
  "$repo_root/rtl/tdi34_p33_konami_scc.sv" \
  "$repo_root/rtl/tdi35_msx2_ram.sv" \
  "$repo_root/rtl/tdi36_gamemaster2.sv" \
  "$repo_root/rtl/tdi37_p36_fm_pac.sv" \
  "$repo_root/rtl/tdi38_yamaha_sfg.sv" \
  "$repo_root/rtl/tdi39_offset.sv" \
  "$repo_root/rtl/tdi40_crossBlaim.sv" \
  "$repo_root/rtl/tdi41_generic16k.sv" \
  "$repo_root/rtl/tdi42_generic8k.sv" \
  "$repo_root/rtl/tdi43_harryFox.sv" \
  "$repo_root/rtl/tdi44_zemina80.sv" \
  "$repo_root/rtl/tdi45_p44_zemina90.sv" \
  "$repo_root/rtl/tdi46_p45_mfrsd.sv" \
  "$repo_root/rtl/tdi47_national.sv" \
  "$repo_root/rtl/tdi48_eseRam.sv" \
  "$repo_root/rtl/tdi49_megaram.sv" \
  "$repo_root/rtl/tdi50_mirror.sv" \
  "$repo_root/rtl/tdi51_ocm_ipl.sv" \
  "$repo_root/rtl/tdi52_turbor_fdc.sv" \
  "$repo_root/rtl/tdi53_panasonic.sv" \
  "$repo_root/rtl/tdi54_dram.sv" \
  "$repo_root/rtl/tdi55_neo.sv" \
  "$repo_root/rtl/tdi56_msxdos2.sv" \
  "$repo_root/rtl/tdi57_p56_kuc.sv" \
  "$repo_root/rtl/tdi58_p57_yamanooto.sv" \
  "$repo_root/rtl/tdi59_halnote.sv" \
  "$repo_root/rtl/tdi60_frael.sv" \
  "$repo_root/rtl/tdi61_msxmusic_wx.sv" \
  "$repo_root/rtl/tdi62_bunsetsu.sv" \
  "$repo_root/rtl/tdi63_tcx200x.sv" \
  "$repo_root/rtl/tdi64_skw01.sv" \
  "$repo_root/rtl/tdi65_fsa1fm.sv" \
  "$repo_root/rtl/tdi66_mappers.sv" \
  "$repo_root/rtl/tdi67_subslot.sv" \
  "$repo_root/rtl/tdi68_p67_devices.sv" \
  "$repo_root/rtl/tdi69_p68_sound_mix.sv" \
  "$repo_root/rtl/tdi70_p69_msx_slots.sv" \
  "$repo_root/rtl/tdi71_p70_vdp.sv" \
  "$repo_root/rtl/tdi72_vdp_colordec.sv" \
  "$repo_root/rtl/tdi73_p72_vdp_command.sv" \
  "$repo_root/rtl/tdi74_vdp_graphic123m.sv" \
  "$repo_root/rtl/tdi75_vdp_graphic4567.sv" \
  "$repo_root/rtl/tdi76_vdp_hvcounter.sv" \
  "$repo_root/rtl/tdi77_vdp_interrupt.sv" \
  "$repo_root/rtl/tdi78_vdp_ntsc_pal.sv" \
  "$upstream_core_dir/rtl/peripheral/VIDEO/VDP/vdp_package.sv" \
  "$repo_root/rtl/tdi80_vdp_ram.sv" \
  "$repo_root/rtl/tdi81_vdp_register.sv" \
  "$repo_root/rtl/tdi82_vdp_spinforam.sv" \
  "$repo_root/rtl/tdi83_vdp_sprite.sv" \
  "$repo_root/rtl/tdi84_vdp_ssg.sv" \
  "$repo_root/rtl/tdi85_vdp_text12.sv" \
  "$repo_root/rtl/tdi86_vdp_access_slots.sv" \
  "$repo_root/rtl/tdi87_vdp18_addr_mux.sv" \
  "$repo_root/rtl/tdi88_vdp18_clk_gen.sv" \
  "$repo_root/rtl/tdi89_vdp18_col_mux.sv" \
  "$upstream_core_dir/rtl/peripheral/VIDEO/VDP18/vdp18_col_pack-p.sv" \
  "$repo_root/rtl/tdi91_vdp18_core.sv" \
  "$repo_root/rtl/tdi92_vdp18_cpuio.sv" \
  "$repo_root/rtl/tdi93_vdp18_ctrl.sv" \
  "$repo_root/rtl/tdi94_vdp18_hor_vert.sv" \
  "$upstream_core_dir/rtl/peripheral/VIDEO/VDP18/vdp18_pack-p.sv" \
  "$repo_root/rtl/tdi96_vdp18_pattern.sv" \
  "$repo_root/rtl/tdi97_vdp18_sprite.sv" \
  "$upstream_core_dir/rtl/peripheral/SOUND/jt49/hdl/jt49.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/jt49/hdl/jt49_bus.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/jt49/hdl/jt49_div.v" \
  "$repo_root/rtl/p100_jt49_cen.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/jt49/hdl/jt49_eg.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/jt49/hdl/jt49_exp.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/jt49/hdl/jt49_noise.v" \
  "$repo_root/rtl/tdi105_p104_scc_wave.sv" \
  "$upstream_core_dir/rtl/peripheral/SOUND/ikaopll/src/IKAOPLL.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/ikaopll/src/IKAOPLL_modules/IKAOPLL_dac.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/ikaopll/src/IKAOPLL_modules/IKAOPLL_eg.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/ikaopll/src/IKAOPLL_modules/IKAOPLL_lfo.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/ikaopll/src/IKAOPLL_modules/IKAOPLL_op.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/ikaopll/src/IKAOPLL_modules/IKAOPLL_pg.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/ikaopll/src/IKAOPLL_modules/IKAOPLL_primitives.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/ikaopll/src/IKAOPLL_modules/IKAOPLL_reg.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/ikaopll/src/IKAOPLL_modules/IKAOPLL_timinggen.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/jt51/hdl/jt51_acc.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/jt51/hdl/jt51_eg.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/jt51/hdl/jt51_exp2lin.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/jt51/hdl/jt51_exprom.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/jt51/hdl/jt51_kon.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/jt51/hdl/jt51_lfo.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/jt51/hdl/jt51_lin2exp.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/jt51/hdl/jt51_mmr.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/jt51/hdl/jt51_mod.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/jt51/hdl/jt51_noise_lfsr.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/jt51/hdl/jt51_noise.v" \
  "$repo_root/rtl/p125_jt51_op.v" \
  "$repo_root/rtl/p126_jt51_pg.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/jt51/hdl/jt51_phinc_rom.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/jt51/hdl/jt51_phrom.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/jt51/hdl/jt51_pm.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/jt51/hdl/jt51_reg.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/jt51/hdl/jt51_sh.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/jt51/hdl/jt51_timers.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/jt51/hdl/jt51_reg_ch.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/jt51/hdl/jt51_csr_op.v" \
  "$upstream_core_dir/rtl/peripheral/SOUND/jt51/hdl/jt51.v" \
  "$repo_root/rtl/tdi137_p136_opl3.sv" \
  "$repo_root/rtl/tdi138_opl4_wave.sv" \
  "$repo_root/rtl/p138_package.sv" \
  "$repo_root/rtl/tdi140_fmmod.sv" \
  "$repo_root/rtl/tdi141_mfmmod.sv" \
  "$repo_root/rtl/tdi142_p141_fmdem.sv" \
  "$repo_root/rtl/tdi143_p142_mfmdem.sv" \
  "$repo_root/rtl/tdi144_p143_wd279x_command_I.sv" \
  "$repo_root/rtl/tdi145_p144_wd279x_command_II.sv" \
  "$repo_root/rtl/tdi146_wd279x_command_III.sv" \
  "$repo_root/rtl/tdi147_wd279x_command_IV.sv" \
  "$repo_root/rtl/tdi148_p147_wd279x_demodulator.sv" \
  "$repo_root/rtl/tdi149_p148_wd279x_modulator.sv" \
  "$repo_root/rtl/tdi150_p149_wd279x.sv" \
  "$repo_root/rtl/tdi151_digifilter.sv" \
  "$repo_root/rtl/tdi152_p151_headseek.sv" \
  "$repo_root/rtl/tdi153_nrdet.sv" \
  "$repo_root/rtl/tdi154_seekcont.sv" \
  "$repo_root/rtl/tdi155_sftdiv.sv" \
  "$repo_root/rtl/tdi156_p155_sftfrac.sv" \
  "$repo_root/rtl/tdi157_signext.sv" \
  "$repo_root/rtl/tdi158_p157_tc8566af.sv" \
  "$repo_root/rtl/tdi159_p158_transmit.sv" \
  "$repo_root/rtl/tdi160_p159_receive.sv" \
  "$repo_root/rtl/tdi161_track.sv" \
  "$repo_root/rtl/tdi162_p161_track_buffer.sv" \
  "$repo_root/rtl/tdi163_motor.sv" \
  "$repo_root/rtl/tdi164_p163_fdd.sv" \
  "$repo_root/rtl/tdi165_p164_clockEnabler.sv" \
  "$repo_root/rtl/tdi166_tv80_alu.sv" \
  "$repo_root/rtl/tdi167_p166_tv80.sv" \
  "$repo_root/rtl/tdi168_p167_tv80_mcode.sv" \
  "$repo_root/rtl/tdi169_tv80_reg.sv" \
  "$repo_root/rtl/tdi170_tv80a.sv" \
  "$repo_root/rtl/tdi171_uart_rx.sv" \
  "$repo_root/rtl/tdi172_p171_i8251.sv" \
  "$repo_root/rtl/tdi173_p172_i8254.sv" \
  "$repo_root/rtl/p173_jt8255.v" \
  "$repo_root/rtl/tdi175_p174_keyboard.sv" \
  "$repo_root/rtl/tdi176_ps2mouse.sv" \
  "$repo_root/rtl/tdi177_p176_rtc.sv" \
  "$repo_root/rtl/tdi178_ddram.sv" \
  "$repo_root/rtl/tdi179_p178_sdram.sv" \
  "$repo_root/rtl/tdi180_p179_tape.sv" \
  "$repo_root/rtl/tdi181_p180_flash.sv" \
  "$repo_root/rtl/p181_bram.vhd" \
  "$repo_root/rtl/tdi183_p182_crc32.sv" \
  "$repo_root/rtl/tdi184_reset_sync.sv" \
  "$repo_root/rtl/tdi185_p184_blockDevMux.sv" \
  "$repo_root/rtl/tdi186_p185_cfg_report.sv" \
  "$repo_root/rtl/tdi187_clock.sv" \
  "$repo_root/rtl/tdi188_p187_memory_upload.sv" \
  "$repo_root/rtl/tdi189_p188_led_overlay.sv" \
  "$repo_root/rtl/tdi190_midi_port.sv" \
  "$repo_root/rtl/tdi191_msx.sv" \
  "$repo_root/rtl/tdi192_p191_msx_cpu.sv" \
  "$repo_root/rtl/tdi193_td_msx_config.sv" \
  "$repo_root/rtl/tdi194_p193_msx_system.sv" \
  "$repo_root/rtl/tdi195_p194_nvram.sv" \
  "$repo_root/rtl/tdi196_p195_nvram_hps.sv" \
  "$repo_root/rtl/td_package.sv" \
  "$repo_root/rtl/tdi198_p197_spi_divmmc.sv" \
  "$repo_root/rtl/tdi199_p198_system_memory.sv" \
  "$repo_root/rtl/tdi200_p199_math.sv" \
  "$repo_root/rtl/kbd.mem" \
  "$repo_root/rtl/kbd_pc.mem" \
]
add_files -norecurse $rtl_files

foreach f [get_files -filter {FILE_TYPE == Verilog && NAME !~ *bd_wrapper.v}] {
  set fh [open $f r]; set ftxt [read $fh]; close $fh
  regsub -all -line {//.*$} $ftxt "" ftxt_nc
  if { ![regexp {\mdo\M} $ftxt_nc] } {
    set_property file_type SystemVerilog $f
  }
}
catch { set_property library altera_mf [get_files *altera_mf_components.vhd] }
catch { set_property file_type {VHDL 2008} [get_files -quiet *bram.vhd] }
catch { set_property file_type {Memory Initialization Files} [get_files -quiet *.hex] }
set_property include_dirs [list "$repo_root/rtl" "$upstream_core_dir" "$upstream_core_dir/rtl" "$upstream_core_dir/sys" "$upstream_core_dir/rtl/msx/devices" "$upstream_core_dir/rtl/msx/msx_slots/mappers" "$upstream_core_dir/rtl/msx" "$upstream_core_dir/rtl/peripheral/VIDEO/VDP" "$upstream_core_dir/rtl/peripheral/SOUND/jt49/hdl" "$upstream_core_dir/rtl/peripheral/SOUND" "$upstream_core_dir/rtl/peripheral/SOUND/jt51/hdl" "$upstream_core_dir/rtl/peripheral/SOUND/opl4" "$upstream_core_dir/rtl/peripheral/FDC" "$upstream_core_dir/rtl/peripheral/FDC/modem" "$upstream_core_dir/rtl/peripheral/FDC/WD279x" "$upstream_core_dir/rtl/peripheral/FDC/TC8566AF" "$upstream_core_dir/rtl/peripheral/FDD" "$upstream_core_dir/rtl/peripheral/CPU" "$upstream_core_dir/rtl/peripheral/UART" "$upstream_core_dir/rtl/peripheral" "$upstream_core_dir/rtl/lib"] [current_fileset]

add_files -fileset constrs_1 -norecurse "$krister_template_dir/vivado/kv260_template.xdc"
update_compile_order -fileset sources_1
create_bd_design "mister_msx_kv260_bd"
set ps [create_bd_cell -type ip -vlnv xilinx.com:ip:zynq_ultra_ps_e:* zynq_ps]
catch { apply_bd_automation -rule xilinx.com:bd_rule:zynq_ultra_ps_e -config {apply_board_preset "1"} $ps }
set_property -dict [list \
  CONFIG.PSU__DDRC__CWL {12} CONFIG.PSU__FPGA_PL0_ENABLE {1} CONFIG.PSU__CRL_APB__PL0_REF_CTRL__FREQMHZ {100} \
  CONFIG.PSU__FPGA_PL1_ENABLE {1} CONFIG.PSU__CRL_APB__PL1_REF_CTRL__FREQMHZ {100} \
  CONFIG.PSU__USE__M_AXI_GP0 {0} CONFIG.PSU__USE__M_AXI_GP1 {0} CONFIG.PSU__USE__M_AXI_GP2 {1} \
  CONFIG.PSU__USE__S_AXI_GP2 {1} CONFIG.PSU__USE__S_AXI_GP3 {1} CONFIG.PSU__USE__S_AXI_GP4 {0} CONFIG.PSU__USE__S_AXI_GP5 {0} \
  CONFIG.PSU__SAXIGP2__DATA_WIDTH {64} CONFIG.PSU__SAXIGP3__DATA_WIDTH {64} \
  CONFIG.PSU__DISPLAYPORT__PERIPHERAL__ENABLE {1} CONFIG.PSU__USE__VIDEO {1} CONFIG.PSU__USE__AUDIO {1} ] $ps
set tmpl [create_bd_cell -type module -reference kv260_template_bd_wrapper template_0]
set rst_ps [create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:* rst_ps_100m]
connect_bd_net [get_bd_pins zynq_ps/pl_clk0] [get_bd_pins rst_ps_100m/slowest_sync_clk]
connect_bd_net [get_bd_pins zynq_ps/pl_resetn0] [get_bd_pins rst_ps_100m/ext_reset_in]
connect_bd_net [get_bd_pins zynq_ps/pl_clk0] [get_bd_pins template_0/pl_clk0] [get_bd_pins zynq_ps/maxihpm0_lpd_aclk] [get_bd_pins zynq_ps/saxihp0_fpd_aclk] [get_bd_pins zynq_ps/saxihp1_fpd_aclk]
connect_bd_net [get_bd_pins zynq_ps/pl_clk1] [get_bd_pins template_0/pl_clk1]
connect_bd_net [get_bd_pins template_0/clk_dp_out] [get_bd_pins zynq_ps/dp_video_in_clk]
connect_bd_net [get_bd_pins zynq_ps/pl_resetn0] [get_bd_pins template_0/pl_resetn]
connect_bd_net [get_bd_pins template_0/dp_live_video_in_pixel1] [get_bd_pins zynq_ps/dp_live_video_in_pixel1]
connect_bd_net [get_bd_pins template_0/dp_live_video_in_hsync] [get_bd_pins zynq_ps/dp_live_video_in_hsync]
connect_bd_net [get_bd_pins template_0/dp_live_video_in_vsync] [get_bd_pins zynq_ps/dp_live_video_in_vsync]
connect_bd_net [get_bd_pins template_0/dp_live_video_in_de] [get_bd_pins zynq_ps/dp_live_video_in_de]
connect_bd_net [get_bd_pins template_0/clk_aud_out] [get_bd_pins zynq_ps/dp_s_axis_audio_clk]
connect_bd_intf_net [get_bd_intf_pins template_0/dp_audio] [get_bd_intf_pins zynq_ps/S_AXIS_AUDIO]
set sc_ctrl [create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:* sc_ctrl]
set_property -dict [list CONFIG.NUM_SI {1} CONFIG.NUM_MI {1} CONFIG.NUM_CLKS {2}] $sc_ctrl
connect_bd_net [get_bd_pins zynq_ps/pl_clk0] [get_bd_pins sc_ctrl/aclk]
connect_bd_net [get_bd_pins template_0/clk_sys_out] [get_bd_pins sc_ctrl/aclk1]
connect_bd_net [get_bd_pins rst_ps_100m/peripheral_aresetn] [get_bd_pins sc_ctrl/aresetn]
connect_bd_intf_net [get_bd_intf_pins zynq_ps/M_AXI_HPM0_LPD] [get_bd_intf_pins sc_ctrl/S00_AXI]
connect_bd_intf_net [get_bd_intf_pins sc_ctrl/M00_AXI] [get_bd_intf_pins template_0/s_axi]
set sc_ddram [create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:* sc_ddram]
set_property -dict [list CONFIG.NUM_SI {1} CONFIG.NUM_MI {1} CONFIG.NUM_CLKS {2}] $sc_ddram
connect_bd_net [get_bd_pins zynq_ps/pl_clk0] [get_bd_pins sc_ddram/aclk]
connect_bd_net [get_bd_pins template_0/ddram_clk_out] [get_bd_pins sc_ddram/aclk1]
connect_bd_net [get_bd_pins rst_ps_100m/peripheral_aresetn] [get_bd_pins sc_ddram/aresetn]
connect_bd_intf_net [get_bd_intf_pins template_0/m_axi_ddram] [get_bd_intf_pins sc_ddram/S00_AXI]
connect_bd_intf_net [get_bd_intf_pins sc_ddram/M00_AXI] [get_bd_intf_pins zynq_ps/S_AXI_HP0_FPD]
set sc_sdram [create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:* sc_sdram]
set_property -dict [list CONFIG.NUM_SI {1} CONFIG.NUM_MI {1} CONFIG.NUM_CLKS {2}] $sc_sdram
connect_bd_net [get_bd_pins zynq_ps/pl_clk0] [get_bd_pins sc_sdram/aclk]
connect_bd_net [get_bd_pins template_0/clk_sys_out] [get_bd_pins sc_sdram/aclk1]
connect_bd_net [get_bd_pins rst_ps_100m/peripheral_aresetn] [get_bd_pins sc_sdram/aresetn]
connect_bd_intf_net [get_bd_intf_pins template_0/m_axi_sdram] [get_bd_intf_pins sc_sdram/S00_AXI]
connect_bd_intf_net [get_bd_intf_pins sc_sdram/M00_AXI] [get_bd_intf_pins zynq_ps/S_AXI_HP1_FPD]
assign_bd_address
set ctrl_seg [get_bd_addr_segs -of_objects [get_bd_addr_spaces zynq_ps/Data] -filter {NAME =~ *template_0*}]
if { [llength $ctrl_seg] > 0 } { set_property offset 0x80000000 $ctrl_seg; set_property range 16K $ctrl_seg }
validate_bd_design
save_bd_design
make_wrapper -files [get_files $build_dir/$proj_name.srcs/sources_1/bd/mister_msx_kv260_bd/mister_msx_kv260_bd.bd] -top
add_files -norecurse $build_dir/$proj_name.gen/sources_1/bd/mister_msx_kv260_bd/hdl/mister_msx_kv260_bd_wrapper.v
set_property top mister_msx_kv260_bd_wrapper [current_fileset]
set xdc_clk "$build_dir/core_async_clks.xdc"
set xfh [open $xdc_clk w]
puts $xfh {set_clock_groups -asynchronous -group [get_clocks -quiet -of_objects [get_pins -quiet -hier -filter {NAME =~ *u_clk/u_mmcm/CLKOUT0}]] -group [get_clocks -quiet -include_generated_clocks -of_objects [get_pins -quiet -hier -filter {NAME =~ *u_clk/u_mmcm_dp/CLKOUT0}]] -group [get_clocks -quiet -include_generated_clocks -of_objects [get_pins -quiet -hier -filter {NAME =~ *u_core_emu*/u_mmcm/CLKOUT*}]]}
close $xfh
add_files -fileset constrs_1 -norecurse $xdc_clk
launch_runs synth_1 -jobs 4
wait_on_run synth_1
if { [get_property PROGRESS [get_runs synth_1]] != "100%" } { error "synth_1 failed for msx" }
set tmpl_dcp_src "$build_dir/$proj_name.runs/mister_msx_kv260_bd_template_0_0_synth_1/mister_msx_kv260_bd_template_0_0.dcp"
set tmpl_dcp_dst "$build_dir/$proj_name.gen/sources_1/bd/mister_msx_kv260_bd/ip/mister_msx_kv260_bd_template_0_0/mister_msx_kv260_bd_template_0_0.dcp"
if { [file exists $tmpl_dcp_src] && ![file exists $tmpl_dcp_dst] } { file copy -force $tmpl_dcp_src $tmpl_dcp_dst; add_files -norecurse $tmpl_dcp_src }
set_property STEPS.WRITE_BITSTREAM.ARGS.BIN_FILE true [get_runs impl_1]
launch_runs impl_1 -to_step write_bitstream -jobs 4
wait_on_run impl_1
if { [get_property PROGRESS [get_runs impl_1]] != "100%" } { error "impl_1 failed for msx" }
open_run impl_1
report_utilization -file $build_dir/utilization_summary.rpt
report_timing_summary -file $build_dir/timing_summary.rpt
set wns [get_property SLACK [get_timing_paths -max_paths 1 -nworst 1 -setup]]
puts "KV260_BUILD_OK msx WNS=${wns}"
