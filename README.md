# MSX / MSX2 / MSX2+ for KriSTer (AMD Kria KV260)

KV260 port of **MSX / MSX2 / MSX2+** (`msx`) built on the [`KriSTer-devel`](https://github.com/KriSTer-devel) FPGA framework.

## Verification Status

- **Category:** Computer
- **Status:** **VERIFIED LIVE HDMI PASS**
- **Live HDMI Output:** 640x192 (MSX2+) @ 59.92 Hz, AXI_ERR=0
- **Test Media:** Open-source C-BIOS MSX2+ pack + Brain Games Westen House (westen1.3.1.rom) via 64 MB reserved DDR4 *(no ROMs or BIOS files are included in this repository)*
- **PLL:** VCO `1181.250 MHz` (err `0.0000%`)

## Upstream Attribution

- **Upstream MiSTer Core:** [https://github.com/MiSTer-devel/MSX_MiSTer](https://github.com/MiSTer-devel/MSX_MiSTer)
- **Upstream Commit:** `0aac8a51d36d`

## Repository Layout

- `rtl/` — KV260-ported HDL sources (`pll.sv`, `emu_patched.sv`, `kv260_core_emu_adapter.sv`, and Vivado-patched upstream RTL)
- `kv260/` — Portable Vivado 2024.1 build Tcl (`build_msx_kv260.tcl`), clock-domain constraints (`core_async_clks.xdc`), drop-in core manifest (`msx.kvcore`), and `manifest.json`

## Building & Deploying

1. Clone the shared KriSTer base repositories alongside this core:
   ```bash
   git clone https://github.com/KriSTer-devel/Template_KriSTer.git
   git clone https://github.com/KriSTer-devel/Main_KriSTer.git
   git clone https://github.com/KriSTer-devel/MSX_KriSTer.git
   ```
2. Clone the upstream MiSTer core at commit `0aac8a51d36d`:
   ```bash
   git clone https://github.com/MiSTer-devel/MSX_MiSTer.git MSX_KriSTer/upstream
   git -C MSX_KriSTer/upstream checkout 0aac8a51d36d
   ```
3. Run Vivado 2024.1 in batch mode:
   ```bash
   export KRISTER_TEMPLATE_DIR="$(pwd)/Template_KriSTer"
   export UPSTREAM_CORE_DIR="$(pwd)/MSX_KriSTer/upstream"
   vivado -mode batch -source MSX_KriSTer/kv260/build_msx_kv260.tcl
   ```
4. Deploy the generated `.bit.bin` and `kv260/msx.kvcore` using `Main_KriSTer` (`kv260-hps-daemon` / `kv260-menu`), providing your own legally obtained ROMs on `/media/fat/games`.

## License & Media Policy

This repository contains **source code only**. No copyrighted ROMs, BIOSes, bitstreams, or screenshots are distributed here. Upstream RTL retains its original open-source license from `https://github.com/MiSTer-devel/MSX_MiSTer`.
