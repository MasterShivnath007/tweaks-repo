THEOS := $(HOME)/theos
TARGET := iphone:clang:latest:14.0
ARCHS = arm64 arm64e
include $(THEOS)/makefiles/common.mk

TWEAK_NAME = PhonePeDiag
PhonePeDiag_FILES = PhonePeDiag.xm
PhonePeDiag_FRAMEWORKS = Foundation UIKit
PhonePeDiag_LIBRARIES = substrate

include $(THEOS_MAKE_PATH)/tweak.mk
