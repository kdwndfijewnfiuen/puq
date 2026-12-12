#import "../Headers/Core.h"
#import "MenuController.h"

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
    // Entry point reserved for app-specific integration.
    // Presently this scaffold does not inject into or modify game memory.
}

@end
