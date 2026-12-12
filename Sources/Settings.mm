
#import "Settings.h"
#import "../Headers/Features.h"

@implementation YWPSettings

+ (instancetype)shared {
    static YWPSettings *instance;
    static dispatch_once_t onceToken;

    dispatch_once(&onceToken, ^{
        instance = [YWPSettings new];
    });

    return instance;
}

- (void)save {
    NSDictionary *state = @{
        @"features": @{
            @"speed": @([[YWPFeatureRegistry shared] isEnabled:@"speed"]),
            @"delay": @([[YWPFeatureRegistry shared] isEnabled:@"delay"]),
            @"damage": @([[YWPFeatureRegistry shared] isEnabled:@"damage"])
        }
    };

    [[NSUserDefaults standardUserDefaults]
        setObject:state
        forKey:@"YWPMod.Settings"];
}

@end
