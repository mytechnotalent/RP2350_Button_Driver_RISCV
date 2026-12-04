/**
 * FILE: main.s
 *
 * DESCRIPTION:
 * RP2350 Button Driver Main Application (RISC-V). Main application entry
 * point for the RP2350 RISC-V button driver. Monitors a button on GPIO15
 * and controls an LED on GPIO16 based on the button state.
 *
 * AUTHOR: Kevin Thomas
 * CREATION DATE: November 2, 2025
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
 * @brief  Entry point for initialization and setup of specific functions.
 *
 *         This function is the entry point for initializing and setting up
 *         specific functions. It configures GPIO16, initializes the button
 *         on GPIO15 and then enters a loop for further execution.
 *
 * @param  None
 * @retval None
 */
.type main, %function
.global main
main:
.GPIO16_Config:
  li    a0, PADS_BANK0_GPIO16_OFFSET                  # load GPIO16 pad offset
  li    a1, IO_BANK0_GPIO16_CTRL_OFFSET               # load GPIO16 control offset
  li    a2, 16                                        # GPIO16
  call  GPIO_Config                                   # call function
.Button_Init:
  call  Button_Init                                   # call function
.Loop:
  call  Loop                                          # call function

/**
 * @brief   Infinite loop function.
 *
 * @details This function implements an infinite loop that reads the button
 *          on GPIO15 and sets or clears GPIO16 accordingly, with a 10 ms
 *          debounce delay between each iteration.
 *
 * @param   None
 * @retval  None
 */
.type Loop, %function
.global Loop
Loop:
.Loop_Read_Button:
  call  Button_Read                                   # call function
  beqz  a0, .Loop_Button_Pressed                      # branch if button pressed
.Loop_Button_Released:
  li    a0, 16                                        # GPIO16
  call  GPIO_Clear                                    # call function
  j     .Loop_Delay                                   # jump to delay
.Loop_Button_Pressed:
  li    a0, 16                                        # GPIO16
  call  GPIO_Set                                      # call function
.Loop_Delay:
  li    a0, 10                                        # load 10 ms debounce delay
  call  Delay_MS                                      # call function
  j     Loop                                          # jump to loop again forever

/**
 * Test data and constants.
 * The .rodata section is used for constants and static data.
 */
.section .rodata                                      # read-only data section

/**
 * Initialized global data.
 * The .data section is used for initialized global or static variables.
 */
.section .data                                        # data section

/**
 * Uninitialized global data.
 * The .bss section is used for uninitialized global or static variables.
 */
.section .bss                                         # BSS section
