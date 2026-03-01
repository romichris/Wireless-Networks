//Prints the received msgs from node on the computer screen
//If you want to manipulate the values received from the node,
//the important part is class ReceiveMsg  implements MessageListener.......
import java.io.*;
import net.tinyos.util.*;
import net.tinyos.message.*;
import net.tinyos.packet.*;
import net.tinyos.*;

import java.io.*;

public class Monitor_output {
	public void receive(MoteIF mote){
	    mote.registerListener(new RadioAndAckMsg(), new ReceiveMsg());
	}
    
    //Receives the msg from the node and prints on the screen
    class ReceiveMsg implements MessageListener{
	public void messageReceived(int dest_addr, Message message) { 
	    String str;
	    RadioAndAckMsg msg = (RadioAndAckMsg)message;
	    str = msg.getString_buffer(); //Gets the string from the buffer.
	    System.out.println(str); //Displays the string on the screen.
	}
    }
    
    //Don't bother to understand this part.
    public static void main(String[] args){
	PhoenixSource phoenix; 
	phoenix = BuildSource.makePhoenix(args[1], PrintStreamMessenger.err);
	MoteIF mote = new MoteIF(phoenix);
	Monitor_output new_inst = new Monitor_output();
	new_inst.receive(mote);   
    }
}
