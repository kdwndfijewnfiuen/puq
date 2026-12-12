#import "Bridge.h"
#import "Features.h"
#import "Settings.h"

@implementation YWPBridge

- (void)userContentController:(WKUserContentController *)userContentController
      didReceiveScriptMessage:(WKScriptMessage *)message {
    if (![message.name isEqualToString:@"ywp"] ||
        ![message.body isKindOfClass:[NSDictionary class]]) {
        return;
    }

    NSDictionary *body = (NSDictionary *)message.body;
    NSString *action = body[@"action"];
    NSString *feature = body[@"feature"];

    if (![action isKindOfClass:NSString.class] ||
        ![feature isKindOfClass:NSString.class]) {
        return;
    }

    if ([action isEqualToString:@"setFeature"]) {
        BOOL enabled = [body[@"enabled"] boolValue];
        [[YWPFeatureRegistry shared] setEnabled:enabled forFeature:feature];
        [[YWPSettings shared] save];
    }
}

@end
