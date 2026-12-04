/**
 * FILE: button.s
 *
 * DESCRIPTION:
 * RP2350 Button Driver Functions (RISC-V). Provides button initialization
 * and reading functions for GPIO15. Configures the button pin as an input
 * with the pull-up resistor enabled and uses the SIO registers for GPIO
 * input reading.
 *
 * AUTHOR: Kevin Thomas
 * CREATION DATE: March 21, 2026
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
 * @brief   Initializes the button on GPIO15.
 *
 * @details Configures GPIO15 as an input with the pull-up resistor
 *          enabled. The button is active-low (pressed = 0, released = 1).
 *
 * @param   None
 * @retval  None
 */
.type Button_Init, %function
.global Button_Init
Button_Init:
.Button_Init_Push_Registers:
  addi  sp, sp, -16                                   # allocate stack frame
  sw    ra, 12(sp)                                    # save return address
.Button_Init_Modify_Pad:
  li    t0, PADS_BANK0_BASE                           # load PADS_BANK0 base address
  li    t1, PADS_BANK0_GPIO15_OFFSET                  # load GPIO15 pad offset
  add   t0, t0, t1                                    # add the pad register offset
  lw    t1, 0(t0)                                     # load value inside pad register
  li    t2, ~(1<<7)                                   # mask to clear OD bit
  and   t1, t1, t2                                    # clear the OD bit
  ori   t1, t1, (1<<6)                                # set the IE bit
  ori   t1, t1, (1<<3)                                # set the PUE bit
  li    t2, ~(1<<2)                                   # mask to clear PDE bit
  and   t1, t1, t2                                    # clear the PDE bit
  li    t2, ~(1<<8)                                   # mask to clear ISO bit
  and   t1, t1, t2                                    # clear the ISO bit
  sw    t1, 0(t0)                                     # store value into pad register
.Button_Init_Modify_CTRL:
  li    t0, IO_BANK0_BASE                             # load IO_BANK0 base address
  li    t1, IO_BANK0_GPIO15_CTRL_OFFSET               # load GPIO15 control offset
  add   t0, t0, t1                                    # add the control register offset
  lw    t1, 0(t0)                                     # load value inside control register
  andi  t1, t1, ~0x1F                                 # clear the FUNCSEL field
  ori   t1, t1, 0x05                                  # set FUNCSEL to SIO
  sw    t1, 0(t0)                                     # store value into control register
.Button_Init_Disable_OE:
  li    t0, SIO_GPIO_OE_CLR                           # load SIO GPIO_OE_CLR address
  li    t1, (1<<15)                                   # GPIO15 bit mask
  sw    t1, 0(t0)                                     # disable output for GPIO15
.Button_Init_Pop_Registers:
  lw    ra, 12(sp)                                    # restore return address
  addi  sp, sp, 16                                    # deallocate stack frame
  ret                                                 # return to caller

/**
 * @brief   Reads the button state.
 *
 * @details Reads the current state of the button on GPIO15 through the
 *          SIO GPIO_IN register.
 *
 * @param   None
 * @retval  a0  button state (0 = pressed, 1 = released)
 */
.type Button_Read, %function
.global Button_Read
Button_Read:
.Button_Read_Push_Registers:
  addi  sp, sp, -16                                   # allocate stack frame
  sw    ra, 12(sp)                                    # save return address
.Button_Read_Execute:
  li    t0, SIO_GPIO_IN                               # load SIO GPIO_IN address
  lw    t1, 0(t0)                                     # read all 32 GPIO input states
  srli  t1, t1, 15                                    # shift bit 15 to bit 0
  andi  a0, t1, 1                                     # mask to get just bit 0
.Button_Read_Pop_Registers:
  lw    ra, 12(sp)                                    # restore return address
  addi  sp, sp, 16                                    # deallocate stack frame
  ret                                                 # return to caller

/**
 * @brief   Checks if the button is pressed.
 *
 * @details Calls Button_Read and inverts the result so that a pressed
 *          button returns 1.
 *
 * @param   None
 * @retval  a0  1 if pressed, 0 if not pressed
 */
.type Button_IsPressed, %function
.global Button_IsPressed
Button_IsPressed:
.Button_IsPressed_Push_Registers:
  addi  sp, sp, -16                                   # allocate stack frame
  sw    ra, 12(sp)                                    # save return address
.Button_IsPressed_Read:
  call  Button_Read                                   # call function
  xori  a0, a0, 1                                     # invert (pressed = 1, released = 0)
.Button_IsPressed_Pop_Registers:
  lw    ra, 12(sp)                                    # restore return address
  addi  sp, sp, 16                                    # deallocate stack frame
  ret                                                 # return to caller
