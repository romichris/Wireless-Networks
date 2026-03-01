/*
FILE: RadioAndAckC.nc
################################################################################
#Sends a packet containg the NODE_ID and a counter every 500ms. The counter    #
#increment for every packet it sends.                                          #
#It also receives a packet containg a counter value and displays the least     #
#signifigant bits of the counter on the leds.                                  #
################################################################################
*/ 
#include <Timer.h>
#include "RadioAndAck.h"
#include "printf.h"

module RadioAndAckC {
  uses interface Boot;
  uses interface Leds;
  uses interface Timer<TMilli> as Timer0;
  uses interface Packet;
  uses interface AMPacket;
  uses interface AMSend;
  uses interface SplitControl as AMControl;
  uses interface Receive;
}

implementation {
  uint16_t counter = 0;  //A counter used for counting the sent packets.
  bool busy = FALSE; //TRUE if the radio is used
  message_t pkt;

  event void Boot.booted() {
    call AMControl.start(); //Starts the radio
    call Timer0.startOneShot(500); //Start the timer which will activate the app.
  }


  //Event used for sending a packet when Timer0 times out
  event void Timer0.fired() {
    counter++;  
    if (!busy) {
      RadioAndAckMsg* btrpkt = (RadioAndAckMsg *)(call Packet.getPayload(&pkt, sizeof(RadioAndAckMsg)));
      btrpkt->nodeid = TOS_NODE_ID; //Node ID
      btrpkt->counter = counter; //Counter for count of sent packet
      if (call AMSend.send(AM_BROADCAST_ADDR, &pkt, sizeof(RadioAndAckMsg)) == SUCCESS) {
	busy = TRUE; //TRUE if the radio has resourse to send a packet
      }
    }
    call Timer0.startOneShot(250); //Times out every 250ms and the timer sends a packet
  }


  //When a packet is received, this event will be called
  event message_t* Receive.receive(message_t* msg, void* payload, uint8_t len) {
    if (len == sizeof(RadioAndAckMsg)) {
      RadioAndAckMsg* btrpkt = (RadioAndAckMsg*)payload;
      call Leds.set(btrpkt->counter);
      printf("NODE ID: %u Counter: %u\n",btrpkt->nodeid ,btrpkt->counter);
      printfflush();
    }
    return msg; 
  }
  

  //When the packet has been sent successfully
  event void AMSend.sendDone(message_t* msg, error_t error) {
    if (&pkt == msg) {
      busy = FALSE; //Sets that the radio is not busy.
    }
  }


  //When the radio signals that it may have been started
  event void AMControl.startDone(error_t err) {
    if (err == SUCCESS) { //The radio has been started successfully
    }
    else {
      call AMControl.start(); //The radio has not been started. It tries again to start.
    }
  }


  //When the radio has been turned off successfully
  event void AMControl.stopDone(error_t err) {
  }

}
