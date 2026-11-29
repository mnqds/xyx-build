//
//  AppDelegate.m
//  说明：这里只是「可跑的壳」，真正的界面逻辑在 Sources/Classes/ 里按页还原。
//  启动页优先用 ZFBHomeViewController（原包首页），找不到就退到 ZFBWithdrawViewController。
//
#import "AppDelegate.h"
#import "XYXRouter.h"
#import "UIColor+Hex.h"

@implementation AppDelegate

- (BOOL)application:(UIApplication *)app didFinishLaunchingWithOptions:(NSDictionary *)opts {
    self.window = [[UIWindow alloc] initWithFrame:[UIScreen mainScreen].bounds];

    UIViewController *root = [XYXRouter pageNamed:@"ZFBHomeViewController"];
    if (!root) root = [XYXRouter pageNamed:@"ZFBWithdrawViewController"];
    if (!root) {
        root = [[UIViewController alloc] init];
        root.view.backgroundColor = [UIColor whiteColor];
    }

    UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:root];
    nav.navigationBar.translucent = NO;
    self.window.rootViewController = nav;
    [self.window makeKeyAndVisible];
    return YES;
}

@end
