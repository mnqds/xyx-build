//
//  XYXRouter.h  —  按类名实例化页面（原包 122 个 VC 的入口表）
//
#import <UIKit/UIKit.h>

@interface XYXRouter : NSObject
/// 传入类名（如 ZFBChatViewController），返回实例；类不存在返回 nil
+ (UIViewController *)pageNamed:(NSString *)name;
/// 原包全部 ViewController 类名
+ (NSArray<NSString *> *)allPageNames;
@end
