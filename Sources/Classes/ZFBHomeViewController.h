//  ZFBHomeViewController.h  —  由 Mach-O ObjC 元数据还原
//  class_t @ 0x102134878   super=BaseViewController

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

#import "BaseViewController.h"

@interface ZFBHomeViewController : BaseViewController

- (void)viewWillAppear:(BOOL)a0;
- (void)viewWillDisappear:(BOOL)a0;
- (void)viewDidLoad;
- (void)paningGestureReceive:(id)a0;
- (id)setData;
- (void)imagePickerController:(id)a0 didFinishPickingMediaWithInfo:(id)a1;
- (void)imagePickerControllerDidCancel:(id)a0;
- (id)picView;
- (id)topView;
- (id)navView;
- (id)topBgV;
- (id)addressLabel;
- (id)downIconV;
- (id)tempLabel;
- (void)setPicView:(id)a0;
- (void)setTopView:(id)a0;
- (void)setNavView:(id)a0;
- (void)setTopBgV:(id)a0;
- (void)setAddressLabel:(id)a0;
- (void)setDownIconV:(id)a0;
- (void)setTempLabel:(id)a0;

@end
