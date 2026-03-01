#define NEW_PRINTF_SEMANTICS
#include <Timer.h>
#include "printf.h"

configuration TempandhumidAppC {
}
implementation
{
  components MainC, 
    LedsC,
    PrintfC, 
    TempandhumidC,
		SerialStartC,
    new TimerMilliC() as Timer0,
    new TimerMilliC() as Timer1,
    new SensirionSht11C() as Temp, //Component used for measuring temp
    new SensirionSht11C() as Humidity;//Component used for measuring humidity

  TempandhumidC -> MainC.Boot;
  
  //On-board leds
  TempandhumidC.Leds -> LedsC;
  
  //Timers
  TempandhumidC.Timer0 -> Timer0;
  TempandhumidC.Timer1 -> Timer1;
  
  //PrintfFlush 
  //TempandhumidC.PrintfControl -> PrintfC;
  //TempandhumidC.PrintfFlush -> PrintfC;
  
  //Temperature and Humidity
  TempandhumidC.ReadTemp -> Temp.Temperature;
  TempandhumidC.ReadHumidity -> Humidity.Humidity;
}
