//
//  SceneDelegate.h / .m  —  原包 Info.plist 里 UISceneDelegateClassName = SceneDelegate，
//  因此必须提供同名类，否则启动即崩。
//
#import <UIKit/UIKit.h>

@interface SceneDelegate : UIResponder <UIWindowSceneDelegate>
@property (nonatomic, strong) UIWindow *window;
@end
