//
//  SceneDelegate.m
//
#import "SceneDelegate.h"
#import "XYXRouter.h"

@implementation SceneDelegate

- (void)scene:(UIScene *)scene willConnectToSession:(UISceneSession *)session
      options:(UISceneConnectionOptions *)connectionOptions API_AVAILABLE(ios(13.0)) {
    if (![scene isKindOfClass:[UIWindowScene class]]) return;
    UIWindowScene *ws = (UIWindowScene *)scene;
    self.window = [[UIWindow alloc] initWithWindowScene:ws];
    self.window.frame = ws.coordinateSpace.bounds;

    UIViewController *root = nil;

    // 原包用 Main.storyboard 作为入口，这里优先走 storyboard
    NSBundle *b = [NSBundle mainBundle];
    if ([b pathForResource:@"Main" ofType:@"storyboardc"]) {
        UIStoryboard *sb = [UIStoryboard storyboardWithName:@"Main" bundle:b];
        @try {
            root = [sb instantiateInitialViewController];
        } @catch (NSException *e) {
            root = nil;
        }
    }
    // storyboard 里是空 VC（原包也是），实际页面用路由补上
    if (!root || [root isMemberOfClass:[UIViewController class]]) {
        UIViewController *page = [XYXRouter pageNamed:@"ZFBHomeViewController"];
        if (page) root = page;
    }
    if (!root) {
        root = [[UIViewController alloc] init];
        root.view.backgroundColor = [UIColor whiteColor];
    }

    UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:root];
    nav.navigationBar.translucent = NO;
    self.window.rootViewController = nav;
    [self.window makeKeyAndVisible];
}

@end
