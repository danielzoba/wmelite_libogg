LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)

LOCAL_MODULE := ogg

LOCAL_C_INCLUDES += $(LOCAL_PATH)/include

LOCAL_CFLAGS += -DOGG_MUSIC -DOGG_USE_TREMOR -DOGG_HEADER="<ivorbisfile.h>"

ifeq ($(TARGET_ARCH_ABI),armeabi)
	LOCAL_CFLAGS += -D_ARM_ASSEM_
endif
ifeq ($(TARGET_ARCH_ABI),armeabi-v7a)
	LOCAL_CFLAGS += -D_ARM_ASSEM_
endif
ifeq ($(TARGET_ARCH_ABI),armeabi-v7a-hard)
	LOCAL_CFLAGS += -D_ARM_ASSEM_
endif
ifeq ($(TARGET_ARCH_ABI),arm64-v8a_DISABLED)
	LOCAL_CFLAGS += -D_ARM_ASSEM_
endif

LOCAL_SRC_FILES += \
        $(LOCAL_PATH)/src/framing.c \
        $(LOCAL_PATH)/src/bitwise.c

LOCAL_CFLAGS += \
-Wall -Wextra -Wno-unused-label -Wno-unused-function -Wno-unused-parameter \
-Wno-unused-variable -Wno-unused-const-variable -Wno-uninitialized \
-Wno-sign-compare -Wno-main -Wno-parentheses -Wno-switch -Wno-array-bounds \
-Wno-narrowing -Wno-format -Wno-write-strings -Wno-unused-value

include $(BUILD_SHARED_LIBRARY)
