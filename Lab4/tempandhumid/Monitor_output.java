import java.io.*;
import net.tinyos.util.*;
import net.tinyos.message.*;
import net.tinyos.packet.*;
import net.tinyos.*;

import java.io.*;

public class Monitor_output {
	public void receive(MoteIF mote){
	    mote.registerListener(new MonitorMsg(), new ReceiveMsg());
	}

    class ReceiveMsg implements MessageListener{
	
	public void messageReceived(int dest_addr, Message message) { 
	    String str;
	    MonitorMsg msg = (MonitorMsg)message;
	    str = msg.getString_buffer();
	    System.out.println(str);
	}
    }
   
    public static void main(String[] args){
	PhoenixSource phoenix; 
	phoenix = BuildSource.makePhoenix(args[1], PrintStreamMessenger.err);
	MoteIF mote = new MoteIF(phoenix);
	Monitor_output new_inst = new Monitor_output();
	new_inst.receive(mote);   
    }
}
