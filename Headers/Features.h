#import <Foundation/Foundation.h>

@interface YWPFeatureRegistry : NSObject
+ (instancetype)shared;
- (NSArray<NSString *> *)featureNames;
- (void)setEnabled:(BOOL)enabled forFeature:(NSString *)name;
- (BOOL)isEnabled:(NSString *)name;
@end
