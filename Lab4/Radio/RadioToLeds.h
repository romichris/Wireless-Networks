#ifndef RADIOTOLEDS_H
#define RADIOTOLEDS_H

enum {
  AM_RADIOTOLEDS = 8, // AM type number.
};

//The message sent over the air.
//The default maximum payload is 28byte 
typedef nx_struct RadioAndAckMsg {
  nx_uint16_t nodeid;  //NODE ID of the node, 2byte
  nx_uint16_t counter; //A counter of number of sent packet, 2byte
} RadioAndAckMsg;

#endif
