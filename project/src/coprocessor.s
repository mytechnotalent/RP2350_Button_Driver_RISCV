/**
 * FILE: coprocessor.s
 *
 * DESCRIPTION:
 * RP2350 Coprocessor Access Functions (RISC-V). Provides a compatibility
 * stub for the ARM coprocessor setup API. Coprocessor access control is
 * not required on RISC-V.
 *
 * AUTHOR: Kevin Thomas
 * CREATION DATE: November 27, 2025
 * UPDATE DATE: December 4, 2026
 */

.include "constants.s"

/**
 * Initialize the .text section.
 * The .text section contains executable code.
 */
.section .text                                        # code section
.align 2                                              # align to 4-byte boundary

/**
 * @brief   Enables coprocessor access.
 *
 * @details No-op on RISC-V. Kept for structural parity with the ARM
 *          project, where this function grants privileged access to
 *          coprocessor 0 via CPACR.
 *
 * @param   None
 * @retval  None
 */
.type Enable_Coprocessor, %function
.global Enable_Coprocessor
Enable_Coprocessor:
.Enable_Coprocessor_Push_Registers:
  addi  sp, sp, -16                                   # allocate stack frame
  sw    ra, 12(sp)                                    # save return address
.Enable_Coprocessor_NoOp:
  nop                                                 # no-op on RISC-V (kept for parity)
.Enable_Coprocessor_Pop_Registers:
  lw    ra, 12(sp)                                    # restore return address
  addi  sp, sp, 16                                    # deallocate stack frame
  ret                                                 # return to caller
