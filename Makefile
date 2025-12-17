# Makefile for creating an Apple II binary using Merlin32

# Compiler and target
ASM = ~/bin/merlin32 -V ~/share/merlin32
TARGET = cout1
ORG = 0x300
DSK = dos33init.dsk

# Disk management
DEL = ~/bin/java -jar ~/lib/AppleCommander.jar -d $(DSK) $(TARGET)
COPY = ~/bin/java -jar ~/lib/AppleCommander.jar -p $(DSK) $(TARGET) B $(ORG) < $(TARGET)

# Source file
SOURCE = cout1.s

# Default target
all: $(TARGET)

# Rule to create the binary
$(TARGET): $(SOURCE)
	$(ASM) $(SOURCE);$(DEL);$(COPY)

# Clean target to remove the binary
clean:
	rm -f $(TARGET) _FileInformation.txt $(TARGET)_*

# run target in bobbin
run:
	~/bin/bobbin -simple -m plus -disk $(DSK)
