#include <Timer.h>
#include "printf.h"

module TempandhumidC
{
  uses interface Boot;
  uses interface Leds;
  uses interface Timer<TMilli> as Timer0;
  uses interface Timer<TMilli> as Timer1;
  uses interface Read<uint16_t> as ReadTemp;
  uses interface Read<uint16_t> as ReadHumidity;

}

implementation
{
  void requestSensorValue();

  event void Boot.booted()  {
     requestSensorValue(); 
  }


  //Requests the temperature sample value
  void requestSensorValue()  {
      call ReadTemp.read(); 
  }

  
  //Displays the temperature on the screen and the temp status on the leds
  void displayTemp(uint16_t val)  {
    printf("Temp: %u ",val);

    //Prints all it has in its print buffer 
    printfflush(); 
    
    //Starts the timer and sets it to 1 second. Timer0.fired event will
    //be called after 1 second.
    call Timer0.startOneShot(1000);
  }



  //This function is executed when the temperature is measured from the sensor
  event void ReadTemp.readDone(error_t error, uint16_t value)  {
    displayTemp(value);    
  }


  //This function is executed when the humidity is measured from the sensor
  event void ReadHumidity.readDone(error_t error, uint16_t value)  {
  }

  
  event void Timer0.fired(){
    call Leds.led0Toggle(); //Turns the led on and off
    requestSensorValue(); //Requests sensor value
  }


  event void Timer1.fired(){
  }
 
}
