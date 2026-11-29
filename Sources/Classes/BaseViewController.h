//  BaseViewController.h  —  由 Mach-O ObjC 元数据还原
//  class_t @ 0x102134558   super=?

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@interface BaseViewController : UIViewController

- (void)dealloc;
- (void)viewDidLoad;
- (void)rt_customBackItemWithTarget:(id)a0 action:(id)a1;
- (void)viewWillAppear:(BOOL)a0;
- (void)touchesBegan:(id)a0 withEvent:(id)a1;
- (id)backImage;
- (void)setBackImage:(id)a0;

@end
