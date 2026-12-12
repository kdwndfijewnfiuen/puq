
#import "Bridge.h"
#import "../Headers/Features.h"
#import "Settings.h"

@implementation YWPBridge

- (void)userContentController:(WKUserContentController *)userContentController
      didReceiveScriptMessage:(WKScriptMessage *)message {

    if (![message.name isEqualToString:@"ywp"]) {
        return;
    }

    if (![message.body isKindOfClass:[NSDictionary class]]) {
        return;
    }

    NSDictionary *body = (NSDictionary *)message.body;

    NSString *action = body[@"action"];
    NSString *feature = body[@"feature"];

    if (![action isKindOfClass:[NSString class]]) {
        return;
    }

    if (![feature isKindOfClass:[NSString class]]) {
        return;
    }

    if ([action isEqualToString:@"setFeature"]) {
        BOOL enabled = [body[@"enabled"] boolValue];

        [[YWPFeatureRegistry shared]
            setEnabled:enabled
            forFeature:feature];

        [[YWPSettings shared] save];
    }
}

@end
