#ifndef RADIOANDACK_H
#define RADIOANDACK_H

enum {
  AM_RADIOANDACKMSG = 8, // Radio channel number.
};

//The message sent over the air.
//The default maximum payload is 28byte 
typedef nx_struct RadioAndAckMsg {
  nx_uint16_t nodeid;  //NODE ID of the node, 2byte
  nx_uint16_t counter; //A counter of number of sent packet, 2byte
} RadioAndAckMsg;

#endif
