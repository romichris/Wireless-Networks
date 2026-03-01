COMPONENT=TempandhumidAppC
CFLAGS += -I$(TOSDIR)/lib/printf

BUILD_EXTRA_DEPS += MonitorMsg.class PrintfClient.class
CLEAN_EXTRA = *.class MonitorMsg.java

%.class: %.java
	javac $<

MonitorMsg.java: $(TOSDIR)/lib/printf/printf.h
	mig java -target=$(PLATFORM) $(CFLAGS) \
                -java-classname=MonitorMsg \
                $(TOSDIR)/lib/printf/printf.h printf_msg -o $@

include $(MAKERULES)
