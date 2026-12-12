
#import "../Headers/Core.h"

@implementation YWPModCore

+ (instancetype)shared {
    static YWPModCore *instance;
    static dispatch_once_t onceToken;

    dispatch_once(&onceToken, ^{
        instance = [YWPModCore new];
    });

    return instance;
}

- (void)start {
    // Menu UI integration entry point.
}

@end
