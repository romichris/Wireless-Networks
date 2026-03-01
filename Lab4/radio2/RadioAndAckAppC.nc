#define NEW_PRINTF_SEMANTICS
#include <Timer.h>
#include "RadioAndAck.h"
#include "printf.h"

configuration RadioAndAckAppC {
}
implementation {
  components MainC,
    LedsC,
    RadioAndAckC,
    ActiveMessageC,PrintfC, SerialStartC,
    new TimerMilliC() as Timer0,
    new AMSenderC(AM_RADIOANDACKMSG),
    new AMReceiverC(AM_RADIOANDACKMSG);

  
  RadioAndAckC.Boot -> MainC;
  RadioAndAckC.Leds -> LedsC;
  RadioAndAckC.Timer0 -> Timer0;

  RadioAndAckC.Packet -> AMSenderC;
  RadioAndAckC.AMPacket -> AMSenderC;
  RadioAndAckC.AMSend -> AMSenderC;
  RadioAndAckC.AMControl -> ActiveMessageC;
  RadioAndAckC.Receive -> AMReceiverC;
}
