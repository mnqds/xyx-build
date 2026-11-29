//
//  ZFBHomeViewController.m  —  第4轮：容器层级 + 渐变
//  基准 551 条 / 控件 6 个 / 容器 2 个
//
#import "ZFBHomeViewController.h"
#import "UIColor+Hex.h"

@implementation ZFBHomeViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = @"晴 20℃";
    CGFloat W = UIScreen.mainScreen.bounds.size.width;
    CGFloat flowY = 80;

    UIView *vNavView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, W, 400)];
    [self.view addSubview:vNavView];
    UIView *vTopBgV = [[UIView alloc] initWithFrame:CGRectMake(0, 0, W, 400)];
    [self.view addSubview:vTopBgV];

    // [0x10034f110] 图片 ZFB_Home_Bg
    UIImageView *iv0 = [[UIImageView alloc] init];
    iv0.frame = CGRectMake(16, flowY, 60, 60);
    iv0.image = [UIImage imageNamed:@"ZFB_Home_Bg"];
    iv0.contentMode = UIViewContentModeScaleAspectFit;
    [self.view addSubview:iv0];
    flowY = CGRectGetMaxY(iv0.frame) + 8;

    // [0x100350434] 图片 ZFB_Home_Top_Bg
    UIImageView *iv1 = [[UIImageView alloc] init];
    iv1.frame = CGRectMake(16, flowY, 60, 60);
    iv1.image = [UIImage imageNamed:@"ZFB_Home_Top_Bg"];
    iv1.contentMode = UIViewContentModeScaleAspectFit;
    [self.view addSubview:iv1];
    flowY = CGRectGetMaxY(iv1.frame) + 8;

    // [0x1003504e4] 图片 ZFB_BlackCard_Home_Top
    UIImageView *iv2 = [[UIImageView alloc] init];
    iv2.frame = CGRectMake(16, flowY, 60, 60);
    iv2.image = [UIImage imageNamed:@"ZFB_BlackCard_Home_Top"];
    iv2.contentMode = UIViewContentModeScaleAspectFit;
    [vNavView addSubview:iv2];
    flowY = CGRectGetMaxY(iv2.frame) + 8;

    // [0x100350434] 图片 ZFB_Home_Top_Bg
    UIImageView *iv3 = [[UIImageView alloc] init];
    iv3.frame = CGRectMake(16, flowY, 60, 60);
    iv3.image = [UIImage imageNamed:@"ZFB_Home_Top_Bg"];
    iv3.contentMode = UIViewContentModeScaleAspectFit;
    [vTopBgV addSubview:iv3];
    flowY = CGRectGetMaxY(iv3.frame) + 8;

    // [0x1003504e4] 图片 ZFB_BlackCard_Home_Top
    UIImageView *iv4 = [[UIImageView alloc] init];
    iv4.frame = CGRectMake(16, flowY, 60, 60);
    iv4.image = [UIImage imageNamed:@"ZFB_BlackCard_Home_Top"];
    iv4.contentMode = UIViewContentModeScaleAspectFit;
    [vNavView addSubview:iv4];
    flowY = CGRectGetMaxY(iv4.frame) + 8;

    // [0x100350d0c] 图片 WeChat_Static_Down
    UIImageView *iv5 = [[UIImageView alloc] init];
    iv5.frame = CGRectMake(16, flowY, 60, 60);
    iv5.image = [UIImage imageNamed:@"WeChat_Static_Down"];
    iv5.contentMode = UIViewContentModeScaleAspectFit;
    [vTopBgV addSubview:iv5];
    flowY = CGRectGetMaxY(iv5.frame) + 8;

}


// ======== 原包常量（可回溯地址）========
- (void)xyx_restoreReference {
    // [0x10034db54] viewWillAppear: API = navigationController
    // [0x10034db64] viewWillAppear: API = navigationBar
    // [0x10034db74] viewWillAppear: IMM = 1
    // [0x10034db78] viewWillAppear: API = setHidden:
    // [0x10034db90] viewWillAppear: API = setData
    // [0x10034dba8] preferredStatusBarStyle IMM = 1
    // [0x10034dbe4] viewWillDisappear: API = navigationController
    // [0x10034dbf4] viewWillDisappear: API = navigationBar
    // [0x10034dc04] viewWillDisappear: IMM = 0
    // [0x10034dc08] viewWillDisappear: API = setHidden:
    // [0x10034dc5c] viewDidLoad IMM = 64
    // [0x10034dc70] viewDidLoad CONST = #f7f7f7
    // [0x10034dc74] viewDidLoad API = colorWithHexString:
    // [0x10034dc88] viewDidLoad API = view
    // [0x10034dc9c] viewDidLoad API = setBackgroundColor:
    // [0x10034dcb4] viewDidLoad API = view
    // [0x10034dcc8] viewDidLoad API = picView
    // [0x10034dce0] viewDidLoad API = addSubview:
    // [0x10034dcf8] viewDidLoad API = view
    // [0x10034dd0c] viewDidLoad API = topView
    // [0x10034dd24] viewDidLoad API = addSubview:
    // [0x10034dd3c] viewDidLoad API = topView
    // [0x10034dd50] viewDidLoad API = navView
    // [0x10034dd68] viewDidLoad API = addSubview:
    // [0x10034dd80] viewDidLoad API = view
    // [0x10034dd94] viewDidLoad API = topBgV
    // [0x10034ddac] viewDidLoad API = addSubview:
    // [0x10034ddc4] viewDidLoad API = topBgV
    // [0x10034ddd8] viewDidLoad API = addressLabel
    // [0x10034ddf0] viewDidLoad API = addSubview:
    // [0x10034de08] viewDidLoad API = topBgV
    // [0x10034de1c] viewDidLoad API = downIconV
    // [0x10034de34] viewDidLoad API = addSubview:
    // [0x10034de4c] viewDidLoad API = topBgV
    // [0x10034de60] viewDidLoad API = tempLabel
    // [0x10034de78] viewDidLoad API = addSubview:
    // [0x10034dec8] viewDidLoad IMM = 104
    // [0x10034decc] viewDidLoad API = mas_makeConstraints:
    // [0x10034defc] viewDidLoad IMM = 144
    // [0x10034df00] viewDidLoad API = mas_makeConstraints:
    // [0x10034e028] viewDidLoad API = initWithTarget:action:
    // [0x10034e034] viewDidLoad API = setDelegate:
    // [0x10034e03c] viewDidLoad API = delaysTouchesBegan
    // [0x10034e044] viewDidLoad IMM = 2
    // [0x10034e048] viewDidLoad API = setEdges:
    // [0x10034e050] viewDidLoad API = view
    // [0x10034e064] viewDidLoad API = addGestureRecognizer:
    // [0x10034f068] paningGestureReceive: API = view
    // [0x10034f080] paningGestureReceive: API = translationInView:
    // [0x10034f094] paningGestureReceive: API = state
    // [0x10034f098] paningGestureReceive: IMM = 3
    // [0x10034f0f0] paningGestureReceive: ANIM = animateWithDuration:animations:
    // [0x10034f0f4] paningGestureReceive: IMM = 16473
    // [0x10034f110] paningGestureReceive: API = init
    // [0x10034f120] paningGestureReceive: API = sharedApplication
    // [0x10034f130] paningGestureReceive: API = keyWindow
    // [0x10034f144] paningGestureReceive: API = setRootViewController:
    // [0x10034f170] paningGestureReceive: API = mainScreen
    // [0x10034f180] paningGestureReceive: API = bounds
    // [0x10034f18c] paningGestureReceive: API = mainScreen
    // [0x10034f19c] paningGestureReceive: API = bounds
    // [0x10034f1ac] paningGestureReceive: API = sharedApplication
    // [0x10034f1bc] paningGestureReceive: API = statusBarFrame
    // [0x10034f1e0] paningGestureReceive: API = view
    // [0x10034f200] paningGestureReceive: API = setFrame:
    // [0x10034f354] setData API = getCurrentUser
    // [0x10034f364] setData API = haveHomeCover
    // [0x10034f370] setData API = navView
    // [0x10034f388] setData IMM = 0
    // [0x10034f38c] setData API = setHidden:
    // [0x10034f3a0] setData API = bgData1
    // [0x10034f3b8] setData API = imageWithData:
    // [0x10034f3cc] setData API = picView
    // [0x10034f3e0] setData API = setChooseImg:
    // [0x10034f3f8] setData IMM = 1
    // [0x10034f3fc] setData API = setHidden:
    // [0x10034f40c] setData API = city
    // [0x10034f434] setData API = length
    // [0x10034f440] setData API = city
    // [0x10034f450] setData IMM = 1
    // [0x10034f458] setData IMM = 0
    // [0x10034f460] setData CONST = 金华
    // [0x10034f468] setData IMM = 0
    // [0x10034f470] setData CONST = 金华
    // [0x10034f478] setData API = addressLabel
    // [0x10034f48c] setData API = setText:
    // [0x10034f4bc] setData API = weather
    // [0x10034f4e4] setData API = length
    // [0x10034f4f0] setData API = weather
    // [0x10034f500] setData IMM = 1
    // [0x10034f508] setData IMM = 0
    // [0x10034f510] setData CONST = 晴 20℃
    // [0x10034f518] setData IMM = 0
    // [0x10034f520] setData CONST = 晴 20℃
    // [0x10034f528] setData API = tempLabel
    // [0x10034f53c] setData API = setText:
    // [0x10034f56c] setData API = picView
    // [0x10034f57c] setData IMM = 1
    // [0x10034f580] setData API = setIsAlipaySpecial:
    // [0x10034f594] setData API = standardUserDefaults
    // [0x10034f5a8] setData CONST = AlipayShowBlackCard
    // [0x10034f5ac] setData API = valueForKey:
    // [0x10034f5bc] setData API = intValue
    // [0x10034f5d8] setData API = picView
    // [0x10034f5e8] setData IMM = 1
    // [0x10034f5f4] setData API = setHidden:
    // [0x10034f604] setData API = topView
    // [0x10034f614] setData IMM = 1
    // [0x10034f618] setData API = setHidden:
    // [0x10034f628] setData API = navView
    // [0x10034f638] setData IMM = 1
    // [0x10034f63c] setData API = setHidden:
    // [0x10034f64c] setData API = topBgV
    // [0x10034f65c] setData IMM = 0
    // [0x10034f660] setData API = setHidden:
    // [0x10034f674] setData CONST = ZFB_BlackCard_Home_Top
    // [0x10034f678] setData API = imageNamed:
    // [0x10034f694] setData IMM = 0
    // [0x10034f698] setData API = setHidden:
    // [0x10034f6a8] setData API = haveHomeCover
    // [0x10034f6b4] setData API = topView
    // [0x10034f6c8] setData API = setHidden:
    // [0x10034f6d8] setData API = haveHomeCover
    // [0x10034f6e4] setData API = navView
    // [0x10034f6f8] setData API = setHidden:
    // [0x10034f708] setData API = haveHomeCover
    // [0x10034f714] setData API = topBgV
    // [0x10034f728] setData API = setHidden:
    // [0x10034f738] setData API = standardUserDefaults
    // [0x10034f74c] setData CONST = AlipayShowType
    // [0x10034f750] setData API = valueForKey:
    // [0x10034f760] setData API = intValue
    // [0x10034f77c] setData IMM = 1
    // [0x10034f788] setData CONST = ZFB_Home_Bg_New
    // [0x10034f78c] setData API = imageNamed:
    // [0x10034f7ac] setData CONST = ZFB_Home_Bg
    // [0x10034f7b0] setData API = imageNamed:
    // [0x10034f7cc] setData API = topBgV
    // [0x10034f7e0] setData API = setImage:
    // [0x10034f804] setData API = mas_updateConstraints:
    // [0x10034f844] setData API = height
    // [0x10034f854] setData API = equalTo
    // [0x10034f86c] setData API = mainScreen
    // [0x10034f87c] setData API = bounds
    // [0x10034f914] setData API = height
    // [0x10034f924] setData API = equalTo
    // [0x10034f93c] setData API = mainScreen
    // [0x10034f94c] setData API = bounds
    // [0x10034f9e4] setData API = height
    // [0x10034f9f4] setData API = equalTo
    // [0x10034fa0c] setData API = mainScreen
    // [0x10034fa1c] setData API = bounds
    // [0x10034faf8] setData API = standardUserDefaults
    // [0x10034fb0c] setData CONST = accountStatu
    // [0x10034fb10] setData API = valueForKey:
    // [0x10034fb20] setData API = intValue
    // [0x10034fb44] setData API = sharedApplication
    // [0x10034fb54] setData API = delegate
    // [0x10034fb64] setData API = waterMarkImg
    // [0x10034fb74] setData IMM = 0
    // [0x10034fb78] setData API = setHidden:
    // [0x10034fba4] setData API = objectForKey:
    // [0x10034fbbc] setData API = shareDatabase
    // [0x10034fbd0] setData CONST = bgData1
    // [0x10034fbf4] setData CONST = haveHomeCover
    // [0x10034fc04] setData IMM = 1
    // [0x10034fc08] setData API = numberWithBool:
    // [0x10034fc2c] setData IMM = 2
    // [0x10034fc30] setData API = dictionaryWithObjects:forKeys:count:
    // [0x10034fc4c] setData API = standardUserDefaults
    // [0x10034fc60] setData CONST = ZFBCurrentId
    // [0x10034fc64] setData API = valueForKey:
    // [0x10034fc7c] setData CONST = where pkid = '%@'
    // [0x10034fc84] setData API = stringWithFormat:
    // [0x10034fc98] setData CONST = zfb_user
    // [0x10034fca8] setData API = jq_updateTable:dicOrModel:whereFormat:
    // [0x10034fce0] setData API = picView
    // [0x10034fcf4] setData API = setChooseImg:
    // [0x10034fd04] setData IMM = 1
    // [0x10034fd08] setData IMM = 0
    // [0x10034fd0c] setData API = dismissViewControllerAnimated:completion:
    // [0x10034faf8] imagePickerController:didFinishPickingMediaWithInfo: API = standardUserDefaults
    // [0x10034fb0c] imagePickerController:didFinishPickingMediaWithInfo: CONST = accountStatu
    // [0x10034fb10] imagePickerController:didFinishPickingMediaWithInfo: API = valueForKey:
    // [0x10034fb20] imagePickerController:didFinishPickingMediaWithInfo: API = intValue
    // [0x10034fb44] imagePickerController:didFinishPickingMediaWithInfo: API = sharedApplication
    // [0x10034fb54] imagePickerController:didFinishPickingMediaWithInfo: API = delegate
    // [0x10034fb64] imagePickerController:didFinishPickingMediaWithInfo: API = waterMarkImg
    // [0x10034fb74] imagePickerController:didFinishPickingMediaWithInfo: IMM = 0
    // [0x10034fb78] imagePickerController:didFinishPickingMediaWithInfo: API = setHidden:
    // [0x10034fba4] imagePickerController:didFinishPickingMediaWithInfo: API = objectForKey:
    // [0x10034fbbc] imagePickerController:didFinishPickingMediaWithInfo: API = shareDatabase
    // [0x10034fbd0] imagePickerController:didFinishPickingMediaWithInfo: CONST = bgData1
    // [0x10034fbf4] imagePickerController:didFinishPickingMediaWithInfo: CONST = haveHomeCover
    // [0x10034fc04] imagePickerController:didFinishPickingMediaWithInfo: IMM = 1
    // [0x10034fc08] imagePickerController:didFinishPickingMediaWithInfo: API = numberWithBool:
    // [0x10034fc2c] imagePickerController:didFinishPickingMediaWithInfo: IMM = 2
    // [0x10034fc30] imagePickerController:didFinishPickingMediaWithInfo: API = dictionaryWithObjects:forKeys:count:
    // [0x10034fc4c] imagePickerController:didFinishPickingMediaWithInfo: API = standardUserDefaults
    // [0x10034fc60] imagePickerController:didFinishPickingMediaWithInfo: CONST = ZFBCurrentId
}

@end
