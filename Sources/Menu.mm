#import <UIKit/UIKit.h>
#import <WebKit/WebKit.h>
#import "Bridge.h"

// Web view host component. Connect this controller to an authorized host
// application's presentation flow when integrating the project.
@interface YWPMenuController : UIViewController
@end

@implementation YWPMenuController {
    WKWebView *_webView;
    YWPBridge *_bridge;
}

- (void)viewDidLoad {
    [super viewDidLoad];

    WKWebViewConfiguration *configuration = [WKWebViewConfiguration new];
    _bridge = [YWPBridge new];
    [configuration.userContentController addScriptMessageHandler:_bridge
                                                            name:@"ywp"];

    _webView = [[WKWebView alloc] initWithFrame:self.view.bounds
                                 configuration:configuration];
    _webView.autoresizingMask = UIViewAutoresizingFlexibleWidth |
                                UIViewAutoresizingFlexibleHeight;
    [self.view addSubview:_webView];

    NSURL *url = [[NSBundle mainBundle] URLForResource:@"original"
                                          withExtension:@"html"
                                           subdirectory:nil];
    if (url) {
        [_webView loadFileURL:url
      allowingReadAccessToURL:url.URLByDeletingLastPathComponent];
    }
}
@end
