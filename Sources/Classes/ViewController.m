//
//  ViewController.m
//
#import "ViewController.h"
#import "XYXRouter.h"

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor whiteColor];
    UIViewController *home = [XYXRouter pageNamed:@"ZFBHomeViewController"];
    if (home) {
        [self addChildViewController:home];
        home.view.frame = self.view.bounds;
        [self.view addSubview:home.view];
        [home didMoveToParentViewController:self];
    }
}

@end
