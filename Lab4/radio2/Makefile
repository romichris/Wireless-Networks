COMPONENT=RadioAndAckAppC
PFLAGS = -DCC2420_DEF_CHANNEL=26
CFLAGS += -I$(TOSDIR)/lib/printf

BUILD_EXTRA_DEPS +=RadioAndAckMsg.class Monitor_output.class
CLEAN_EXTRA = *.class RadioAndAckMsg.java

%.class: %.java
	javac $<

RadioAndAckMsg.java: $(TOSDIR)/lib/printf/printf.h
	mig java -target=$(PLATFORM) $(CFLAGS) \
                -java-classname=RadioAndAckMsg \
                $(TOSDIR)/lib/printf/printf.h printf_msg -o $@

include $(MAKERULES)
