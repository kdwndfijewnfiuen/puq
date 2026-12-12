TARGET := iphone:clang:latest:14.0
ARCHS = arm64 arm64e
THEOS_PACKAGE_SCHEME = rootless

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = YWPMod
YWPMod_FILES = Sources/Tweak.xm Sources/Core.mm Sources/Menu.mm Sources/Bridge.mm Sources/Settings.mm Sources/Features.mm Sources/Offsets.mm
YWPMod_CFLAGS = -fobjc-arc
YWPMod_CCFLAGS = -std=c++17 -fobjc-arc
YWPMod_FRAMEWORKS = UIKit WebKit
YWPMod_RESOURCE_DIRS = Resources

include $(THEOS_MAKE_PATH)/tweak.mk
