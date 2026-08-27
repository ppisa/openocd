ifneq ($(MAKECMDGOALS), clean)
ifeq ($(FAPI_PATH),)
$(warning FAPI_PATH is not defined. See README for more information.)
FAPI_PATH = F021FLASHAPI/02.01.01/
$(warning using default FAPI_PATH=$(FAPI_PATH))
endif
endif

F021_API_LIB ?= F021_API_CortexR4_BE.lib

ifneq ($(filter %_BE %_be,$(basename $(F021_API_LIB))),)
TARGET_BE = 1
endif

MCU    ?= tms570
DEVICE  = $(shell echo $(MCU) | tr a-z A-Z)
TARGET  = $(MCU)-helper

SRCS    = main.c printf.c start.S
SOBJS   = $(filter %.o,$(SRCS:%.S=%.o))
COBJS   = $(filter %.o,$(SRCS:%.c=%.o))
OBJS    = $(SOBJS) $(COBJS)
PREFIX ?= arm-none-eabi-

OBJCOPY = $(PREFIX)objcopy
CC      = $(PREFIX)gcc
OBJDUMP = $(PREFIX)objdump

RM = rm
CP = cp

CFLAGS  = -Wall -std=gnu99 -O0 -fno-lto -fshort-wchar -g -D$(DEVICE)
CPU_FLAGS = -mthumb -march=armv7-r -mtune=cortex-r4 -nostdlib
ifeq ($(TARGET_BE),1)
CPU_FLAGS += -mbe32 -mbig-endian
endif

CFLAGS += $(CPU_FLAGS)

ifneq ($(DEBUG),)
CFLAGS += -DDEBUG
endif

ifeq ($(wildcard $(FAPI_PATH)/include/F021.h),)
$(error FAPI_PATH incorrect, no file include/F021.h found there)
endif

ifeq ($(wildcard $(FAPI_PATH)/$(F021_API_LIB)),)
$(error FAPI_PATH incorrect, no file $(F021_API_LIB) found there)
endif

LDFLAGS =  $(CPU_FLAGS) -g -gdwarf-2 \
	   -T$(MCU).ld -Tsections.ld \
	   -Wl,-Map=$(TARGET).map


INCDIR = -I${FAPI_PATH}/include -I../../../../src -I../../../../src/helper  -I../../../../jimtcl

all:	 compiled/$(TARGET).h $(TARGET).lss

compiled/$(TARGET).h: $(TARGET).elf
	python elf-to-h.py $< > $@

$(COBJS): %.o: %.c
	$(CC) $(CFLAGS) $(INCDIR) -c $<

$(SOBJS): %.o: %.S
	$(CC) $(CFLAGS) $(INCDIR) -c $<

$(TARGET).elf: $(OBJS) $(FAPI_PATH)/$(F021_API_LIB)
	$(Q)$(CC) $^ $(LDFLAGS) -o $@

$(TARGET).lss: $(TARGET).elf
	$(OBJDUMP) -h -S $< > $@

.PHONY: clean
clean:
	$(RM) -rf $(OBJS) *.elf *.lss compiled/$(TARGET).h
