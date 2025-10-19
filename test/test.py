# SPDX-FileCopyrightText: © 2024 Tiny Tapeout
# SPDX-License-Identifier: Apache-2.0

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles


@cocotb.test()
async def test_project(dut):
    dut._log.info("Start")

    # Set the clock period to 10 us (100 KHz)
    clock = Clock(dut.clk, 10, unit="us")
    cocotb.start_soon(clock.start())

    # Reset
    dut._log.info("Reset")
    dut.ena.value = 1
    dut.ui_in.value = 0
    dut.uio_in.value = 0
    dut.rst_n.value = 0
    await ClockCycles(dut.clk, 10)
    dut.rst_n.value = 1

    dut._log.info("Test project behavior")

    # Attendre un peu pour laisser tourner la LED
    previous = int(dut.uo_out.value)
    toggled = False

    # Sur 200 000 ns (200 µs), vérifier que la LED change d’état au moins une fois
    for _ in range(200):
        await ClockCycles(dut.clk, 1)
        current = int(dut.uo_out.value)
        if current != previous:
            toggled = True
            break
        previous = current

    assert toggled, "LED did not toggle during simulation"
    dut._log.info("LED toggled successfully ✅")

