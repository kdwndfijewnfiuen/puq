#import "../Headers/Features.h"

@implementation YWPFeatureRegistry {
    NSMutableDictionary<NSString *, NSNumber *> *_states;
}

+ (instancetype)shared {
    static YWPFeatureRegistry *instance;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [YWPFeatureRegistry new];
    });
    return instance;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _states = [NSMutableDictionary dictionary];
        NSDictionary *saved = [[NSUserDefaults standardUserDefaults]
                                dictionaryForKey:@"YWPMod.Settings"][@"features"];
        [saved enumerateKeysAndObjectsUsingBlock:^(id key, id value, BOOL *stop) {
            self->_states[key] = value;
        }];
    }
    return self;
}

- (NSArray<NSString *> *)featureNames {
    return @[@"speed", @"delay", @"damage", @"battle", @"puni", @"other"];
}

- (void)setEnabled:(BOOL)enabled forFeature:(NSString *)name {
    if (name.length == 0) return;
    _states[name] = @(enabled);
}

- (BOOL)isEnabled:(NSString *)name {
    return [_states[name] boolValue];
}

@end
