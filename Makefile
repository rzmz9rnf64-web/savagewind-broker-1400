PS5_PAYLOAD_SDK ?= /opt/ps5-payload-sdk
export PS5_PAYLOAD_SDK
include $(PS5_PAYLOAD_SDK)/toolchain/prospero.mk

CFLAGS += -Wall -Wextra -O2 -pthread
ELF := storagebroker.elf

.PHONY: all clean
all: $(ELF)

$(ELF): broker.c client.c client.h protocol.h
	$(CC) $(CFLAGS) -o $@ broker.c client.c -lSceRegMgr

clean:
	rm -f $(ELF)
