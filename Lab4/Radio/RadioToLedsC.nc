#include <Timer.h>
#include "RadioToLeds.h"

module RadioToLedsC {
  uses interface Boot;
  uses interface Leds;
  uses interface Timer<TMilli> as Timer0;
  uses interface Packet;
  uses interface AMSend;
  uses interface SplitControl as AMControl;
  uses interface Receive;
}

implementation {
  uint16_t counter = 0;  
  bool busy = FALSE; 
  message_t pkt;

  event void Boot.booted() {
    call AMControl.start(); 
  }


  event void Timer0.fired() {
    counter++;  
    if (!busy) {
      RadioAndAckMsg* btrpkt = (RadioAndAckMsg*)(call Packet.getPayload(&pkt, sizeof(RadioAndAckMsg)));
      btrpkt->nodeid = TOS_NODE_ID; 
      btrpkt->counter = counter; 
      if (call AMSend.send(AM_BROADCAST_ADDR, &pkt, sizeof(RadioAndAckMsg)) == SUCCESS) {
	busy = TRUE; 
      }
    } 
  }
  
  event message_t* Receive.receive(message_t* msg, void* payload, uint8_t len) {
    if (len == sizeof(RadioAndAckMsg)) {
      RadioAndAckMsg* btrpkt = (RadioAndAckMsg*)payload;
      call Leds.set(btrpkt->counter);
    }
    return msg; 
  }
  
  event void AMSend.sendDone(message_t* msg, error_t error) {
    if (&pkt == msg) {
      busy = FALSE;
    }
  }
  
  event void AMControl.startDone(error_t err) {
    if (err == SUCCESS) {
	call Timer0.startPeriodic(500);  
    }
    else {
      call AMControl.start(); 
    }
  }

  event void AMControl.stopDone(error_t err) {
  }
}
