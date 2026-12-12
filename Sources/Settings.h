#import <Foundation/Foundation.h>

@interface YWPSettings : NSObject
+ (instancetype)shared;
- (void)save;
@end
