
#import <UIKit/UIKit.h>
#import <WebKit/WebKit.h>
#import "Bridge.h"

@interface YWPMenuController : UIViewController
@end

@implementation YWPMenuController {
    WKWebView *_webView;
    YWPBridge *_bridge;
}

- (void)viewDidLoad {
    [super viewDidLoad];

    self.view.backgroundColor = UIColor.blackColor;

    // WebView configuration
    WKWebViewConfiguration *configuration =
        [[WKWebViewConfiguration alloc] init];

    WKUserContentController *contentController =
        [[WKUserContentController alloc] init];

    _bridge = [[YWPBridge alloc] init];

    [contentController addScriptMessageHandler:_bridge
                                          name:@"ywp"];

    configuration.userContentController = contentController;

    // WebView
    _webView = [[WKWebView alloc]
        initWithFrame:CGRectZero
        configuration:configuration];

    _webView.translatesAutoresizingMaskIntoConstraints = NO;
    _webView.backgroundColor = UIColor.clearColor;
    _webView.opaque = NO;
    _webView.scrollView.backgroundColor = UIColor.clearColor;
    _webView.scrollView.contentInsetAdjustmentBehavior =
        UIScrollViewContentInsetAdjustmentNever;

    [self.view addSubview:_webView];

    [NSLayoutConstraint activateConstraints:@[
        [_webView.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [_webView.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],
        [_webView.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [_webView.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor]
    ]];

    [self loadMenuHTML];
}

- (void)loadMenuHTML {
    NSBundle *bundle = [NSBundle mainBundle];

    NSURL *htmlURL =
        [bundle URLForResource:@"index"
                 withExtension:@"html"
                  subdirectory:@"Resources"];

    // Fallback: bundle root
    if (!htmlURL) {
        htmlURL = [bundle URLForResource:@"index"
                            withExtension:@"html"];
    }

    if (!htmlURL) {
        NSLog(@"[YWPMod] index.html not found");
        return;
    }

    NSURL *readAccessURL = [htmlURL URLByDeletingLastPathComponent];

    [_webView loadFileURL:htmlURL
    allowingReadAccessToURL:readAccessURL];
}

- (void)dealloc {
    [_webView.configuration.userContentController
        removeScriptMessageHandlerForName:@"ywp"];
}

@end
