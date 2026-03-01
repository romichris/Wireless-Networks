#include <Timer.h>
#include "RadioToLeds.h"

configuration RadioToLedsAppC {
}
implementation {
  components MainC,
    LedsC,
    RadioToLedsC as App,
    ActiveMessageC,
    new TimerMilliC() as Timer0,
    new AMSenderC(AM_RADIOTOLEDS),
    new AMReceiverC(AM_RADIOTOLEDS);

  
  App.Boot -> MainC;
  App.Leds -> LedsC;
  App.Timer0 -> Timer0;

  App.Packet -> AMSenderC;
  App.AMSend -> AMSenderC;
  App.Receive -> AMReceiverC;
  App.AMControl -> ActiveMessageC;
 }
