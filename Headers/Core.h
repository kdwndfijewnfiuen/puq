#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <WebKit/WebKit.h>

@interface YWPModCore : NSObject
+ (instancetype)shared;
- (void)start;
@end
