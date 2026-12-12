#import "../Headers/Core.h"

%ctor {
    @autoreleasepool {
        [[YWPModCore shared] start];
    }
}
