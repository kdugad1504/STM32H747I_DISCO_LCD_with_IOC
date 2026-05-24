
/**
  ******************************************************************************
  * @file    app_x-cube-ai.c
  * @author  X-CUBE-AI C code generator
  * @brief   AI program body
  ******************************************************************************
  * @attention
  *
  * Copyright (c) 2026 STMicroelectronics.
  * All rights reserved.
  *
  * This software is licensed under terms that can be found in the LICENSE file
  * in the root directory of this software component.
  * If no LICENSE file comes with this software, it is provided AS-IS.
  *
  ******************************************************************************
  */

 /*
  * Description
  *   v1.0 - Minimum template to show how to use the Embedded Client API
  *          model. Only one input and one output is supported. All
  *          memory resources are allocated statically (AI_NETWORK_XX, defines
  *          are used).
  *          Re-target of the printf function is out-of-scope.
  *   v2.0 - add multiple IO and/or multiple heap support
  *
  *   For more information, see the embeded documentation:
  *
  *       [1] %X_CUBE_AI_DIR%/Documentation/index.html
  *
  *   X_CUBE_AI_DIR indicates the location where the X-CUBE-AI pack is installed
  *   typical : C:\Users\[user_name]\STM32Cube\Repository\STMicroelectronics\X-CUBE-AI\7.1.0
  */

#ifdef __cplusplus
 extern "C" {
#endif

/* Includes ------------------------------------------------------------------*/

#if defined ( __ICCARM__ )
#define AI_EXTERNAL_SDRAM   _Pragma("location=\"AI_EXTERNAL_SDRAM\"")
#elif defined ( __CC_ARM ) || ( __GNUC__ )
#define AI_EXTERNAL_SDRAM   __attribute__((section(".AI_EXTERNAL_SDRAM")))
#endif

/* System headers */
#include <stdint.h>
#include <stdlib.h>
#include <stdio.h>
#include <inttypes.h>
#include <string.h>

#include "app_x-cube-ai.h"
#include "main.h"
#include "ai_datatypes_defines.h"
#include "network.h"
#include "network_data.h"

/* USER CODE BEGIN includes */
 extern float model_input_buffer[];
#include "stm32h747i_discovery_lcd.h"
//#include "ai_input_data_pothole (2).h"

#include "stm32_lcd.h"
 extern const float g_aiInputData[];

/* USER CODE END includes */

/* IO buffers ----------------------------------------------------------------*/

#if !defined(AI_NETWORK_INPUTS_IN_ACTIVATIONS)
AI_ALIGNED(4) ai_i8 data_in_1[AI_NETWORK_IN_1_SIZE_BYTES];
ai_i8* data_ins[AI_NETWORK_IN_NUM] = {
data_in_1
};
#else
ai_i8* data_ins[AI_NETWORK_IN_NUM] = {
NULL
};
#endif

#if !defined(AI_NETWORK_OUTPUTS_IN_ACTIVATIONS)
AI_ALIGNED(4) ai_i8 data_out_1[AI_NETWORK_OUT_1_SIZE_BYTES];
ai_i8* data_outs[AI_NETWORK_OUT_NUM] = {
data_out_1
};
#else
ai_i8* data_outs[AI_NETWORK_OUT_NUM] = {
NULL
};
#endif

/* Activations buffers -------------------------------------------------------*/

ai_handle data_activations0[] = {(ai_handle)0xD0800000};

/* AI objects ----------------------------------------------------------------*/

static ai_handle network = AI_HANDLE_NULL;

static ai_buffer* ai_input;
static ai_buffer* ai_output;

static void ai_log_err(const ai_error err, const char *fct)
{
  /* USER CODE BEGIN log */
  if (fct)
    printf("TEMPLATE - Error (%s) - type=0x%02x code=0x%02x\r\n", fct,
        err.type, err.code);
  else
    printf("TEMPLATE - Error - type=0x%02x code=0x%02x\r\n", err.type, err.code);

  do {} while (1);
  /* USER CODE END log */
}

static int ai_boostrap(ai_handle *act_addr)
{
  ai_error err;

  /* Create and initialize an instance of the model */
  err = ai_network_create_and_init(&network, act_addr, NULL);
  if (err.type != AI_ERROR_NONE) {
    ai_log_err(err, "ai_network_create_and_init");
    return -1;
  }

  ai_input = ai_network_inputs_get(network, NULL);
  ai_output = ai_network_outputs_get(network, NULL);

#if defined(AI_NETWORK_INPUTS_IN_ACTIVATIONS)
  /*  In the case where "--allocate-inputs" option is used, memory buffer can be
   *  used from the activations buffer. This is not mandatory.
   */
  for (int idx=0; idx < AI_NETWORK_IN_NUM; idx++) {
	data_ins[idx] = ai_input[idx].data;
  }
#else
  for (int idx=0; idx < AI_NETWORK_IN_NUM; idx++) {
	  ai_input[idx].data = data_ins[idx];
  }
#endif

#if defined(AI_NETWORK_OUTPUTS_IN_ACTIVATIONS)
  /*  In the case where "--allocate-outputs" option is used, memory buffer can be
   *  used from the activations buffer. This is no mandatory.
   */
  for (int idx=0; idx < AI_NETWORK_OUT_NUM; idx++) {
	data_outs[idx] = ai_output[idx].data;
  }
#else
  for (int idx=0; idx < AI_NETWORK_OUT_NUM; idx++) {
	ai_output[idx].data = data_outs[idx];
  }
#endif

  return 0;
}

static int ai_run(void)
{
  ai_i32 batch;

  batch = ai_network_run(network, ai_input, ai_output);
  if (batch != 1) {
    ai_log_err(ai_network_get_error(network),
        "ai_network_run");
    return -1;
  }

  return 0;
}

/* USER CODE BEGIN 2 */
int acquire_and_process_data(ai_i8* data[])
{
	float *in_data = (float *)data[0];

	    /* * FAST COPY: Moves all 196KB in one highly optimized instruction.
	     * We multiply by sizeof(float) because AI_NETWORK_IN_1_SIZE is 49152 (number of elements),
	     * and memcpy needs the total number of BYTES.
	     */
//	    memcpy(in_data, model_input_buffer, AI_NETWORK_IN_1_SIZE * sizeof(float));
		  for (int i = 0; i < AI_NETWORK_IN_1_SIZE; i++) {
		    in_data[i] = g_aiInputData[i];
		  }
  return 0;
}

int post_process(ai_i8* data[])
{
  /* process the predictions
  for (int idx=0; idx < AI_NETWORK_OUT_NUM; idx++ )
  {
      data[idx] = ....
  }

  */
    float *out_data = (float *)data[0];
    float score = out_data[0];
    const float threshold = 0.5f;
    uint8_t predict_val = (uint8_t)(score * 100);

    /* 3. Compare the score to the threshold and control LEDs */
    /* 3. Compare the score to the threshold and update the LCD */
        if (score > threshold) {
            // POTHOLE DETECTED!
            // Draw a RED warning box at the top of the screen
        	char loc_string[60];
        	BSP_LCD_FillRect(0, 0, 0, 800, 120, 0xFFFF0000); // 0xFFFF0000 is ARGB Red
            UTIL_LCD_SetFont(&Font16);
            UTIL_LCD_DisplayStringAt(0, LINE(2), (uint8_t *)"Pothole Detection using Edge Device", CENTER_MODE);
            UTIL_LCD_DisplayStringAt(0, LINE(3), (uint8_t *)"Pothole Detected", CENTER_MODE);
            sprintf(loc_string, "Lat: 18.5913 | Lon: 73.7389");
            UTIL_LCD_DisplayStringAt(0, LINE(4), (uint8_t *)loc_string, CENTER_MODE);
            // Turn on the Red LED on the board (Usually LED2 or LED3 depending on BSP)
            HAL_GPIO_WritePin(GPIOI, GPIO_PIN_13, GPIO_PIN_SET);

        } else {
            // ROAD IS CLEAR!
            // Draw a GREEN safe box at the top of the screen
            BSP_LCD_FillRect(0, 0, 0, 800, 120, 0xFF00FF00); // 0xFF00FF00 is ARGB Green
            UTIL_LCD_SetFont(&Font16);
            UTIL_LCD_DisplayStringAt(0, LINE(2), (uint8_t *)"Pothole Detection using STM32H7", CENTER_MODE);
            UTIL_LCD_DisplayStringAt(0, LINE(3), (uint8_t *)"Pothole NOT Detected", CENTER_MODE);

            // Turn off the Red LED
            HAL_GPIO_WritePin(GPIOI, GPIO_PIN_13, GPIO_PIN_RESET);
        }
//    printf("--------------------\r\n\n");
  return 0;
}

/* USER CODE END 2 */

/* Entry points --------------------------------------------------------------*/

void MX_X_CUBE_AI_Init(void)
{
    BSP_SDRAM_Init(0);
    /* USER CODE BEGIN 5 */
  printf("\r\nTEMPLATE - initialization\r\n");

  ai_boostrap(data_activations0);
    /* USER CODE END 5 */
}

void MX_X_CUBE_AI_Process(void)
{
    /* USER CODE BEGIN 6 */
  int res = -1;

  printf("TEMPLATE - run - main loop\r\n");

  if (network) {

    do {
      /* 1 - acquire and pre-process input data */
      res = acquire_and_process_data(data_ins);
      /* 2 - process the data - call inference engine */
      if (res == 0)
        res = ai_run();
      /* 3- post-process the predictions */
      if (res == 0)
        res = post_process(data_outs);
    } while (res==0);
  }

  if (res) {
    ai_error err = {AI_ERROR_INVALID_STATE, AI_ERROR_CODE_NETWORK};
    ai_log_err(err, "Process has FAILED");
  }
    /* USER CODE END 6 */
}
#ifdef __cplusplus
}
#endif
