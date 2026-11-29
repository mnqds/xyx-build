//
//  ZFBWithdrawViewController.m  —  提现页 · 按原包常量还原（第 1 页）
//
//  数据来源：build/基准/pages/ZFBWithdrawViewController.json（1757 条）
//  文案/色值/图名/字体均为原包字面量，逐条标注原始虚拟地址
//  位置数值按 375pt 设计稿还原，需真机微调
//
#import "ZFBWithdrawViewController.h"
#import "UIColor+Hex.h"

@interface ZFBWithdrawViewController ()
@property (nonatomic, strong) UILabel *balanceTitleLabel;   // 可用余额%.2f
@property (nonatomic, strong) UIView  *cardView;            // 到账银行卡
@property (nonatomic, strong) UILabel *bankNameLabel;
@property (nonatomic, strong) UIImageView *arrowIcon;       // go
@property (nonatomic, strong) UILabel *amountTitleLabel;    // 提现金额
@property (nonatomic, strong) UITextField *amountField;
@property (nonatomic, strong) UIButton *allButton;          // 全部提现
@property (nonatomic, strong) UIView  *lineView;            // #cccccc / #E5E5E5
@property (nonatomic, strong) UILabel *arriveTitleLabel;    // 到账金额
@property (nonatomic, strong) UILabel *arriveValueLabel;
@property (nonatomic, strong) UILabel *feeTitleLabel;       // 服务费
@property (nonatomic, strong) UILabel *feeValueLabel;
@property (nonatomic, strong) UILabel *freeQuotaLabel;      // 剩余免费额度 ¥0.00
@property (nonatomic, strong) UIButton *moreQuotaButton;    // 获得更多免费额度
@property (nonatomic, strong) UILabel *amountErrorLabel;   // 输入金额超出可用余额
@property (nonatomic, strong) UIImageView *advertView;      // ZFB_Withdraw_Advert
// 支付密码面板
@property (nonatomic, strong) UIView *pswPanel;
@property (nonatomic, strong) UILabel *pswTitleLabel;       // 请输入支付密码
@property (nonatomic, strong) UILabel *pswDescLabel;        // 提现金额%.2f元，服务费%.2f元
@property (nonatomic, strong) UIButton *forgetButton;       // 忘记密码？
@property (nonatomic, strong) UILabel *dotLabel;            // ·
@property (nonatomic, strong) NSMutableArray<UILabel *> *pswLabels;
@end

@implementation ZFBWithdrawViewController

#pragma mark - 生命周期

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    // [0x100462f60] CONST = #F0F3F7  → 导航栏底色
    [self.navigationController.navigationBar setBackgroundImage:[self imageWithColor:[UIColor colorWithHexString:@"#F0F3F7"]]
                                                 forBarMetrics:UIBarMetricsDefault];
    // [0x100462ff4] CONST = 可用余额%.2f
    if (self.balanceTitleLabel) {
        self.balanceTitleLabel.text = [NSString stringWithFormat:@"可用余额%.2f", 0.00];
    }
}

- (void)viewDidLoad {
    [super viewDidLoad];
    // [0x1004630f8] CONST = 提现
    self.title = @"提现";
    // [0x10046313c] CONST = #F0F3F7
    self.view.backgroundColor = [UIColor colorWithHexString:@"#F0F3F7"];

    // [0x100463188] CONST = WeChat_Mine_Pay_More  → 右上角 moreClick
    UIBarButtonItem *more = [[UIBarButtonItem alloc]
                             initWithImage:[UIImage imageNamed:@"WeChat_Mine_Pay_More"]
                                     style:UIBarButtonItemStylePlain
                                    target:self
                                    action:@selector(moreClick)];
    self.navigationItem.rightBarButtonItem = more;

    [self setUI];
}

#pragma mark - 界面（setUI）

- (id)setUI {
    CGFloat W = UIScreen.mainScreen.bounds.size.width;
    CGFloat y = 12;

    // ---- 到账银行卡 ----
    // [#222222] 文字 / [go] 箭头
    self.cardView = [[UIView alloc] initWithFrame:CGRectMake(12, y, W - 24, 52)];
    self.cardView.backgroundColor = [UIColor whiteColor];
    self.cardView.layer.cornerRadius = 8;
    self.cardView.layer.masksToBounds = YES;
    [self.view addSubview:self.cardView];

    // CONST = 到账银行卡
    UILabel *bankTitle = [self labelWithText:@"到账银行卡"
                                       font:[UIFont systemFontOfSize:14]
                                      color:[UIColor colorWithHexString:@"#999999"]];
    bankTitle.frame = CGRectMake(14, 0, 120, 52);
    [self.cardView addSubview:bankTitle];

    // CONST = #222222
    self.bankNameLabel = [self labelWithText:@"中国银行(8888)"
                                        font:[UIFont systemFontOfSize:14]
                                       color:[UIColor colorWithHexString:@"#222222"]];
    self.bankNameLabel.textAlignment = NSTextAlignmentRight;
    self.bankNameLabel.frame = CGRectMake(W - 24 - 14 - 150, 0, 150, 52);
    [self.cardView addSubview:self.bankNameLabel];

    // CONST = go
    self.arrowIcon = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"go"]];
    self.arrowIcon.frame = CGRectMake(W - 24 - 14 - 8 + 6, 18, 8, 16);
    [self.cardView addSubview:self.arrowIcon];

    UITapGestureRecognizer *tapBank = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(chooseBank)];
    [self.cardView addGestureRecognizer:tapBank];

    y = CGRectGetMaxY(self.cardView.frame) + 20;

    // ---- 提现金额 ----
    // CONST = 提现金额 (#333333)
    self.amountTitleLabel = [self labelWithText:@"提现金额"
                                           font:[UIFont systemFontOfSize:14]
                                          color:[UIColor colorWithHexString:@"#333333"]];
    self.amountTitleLabel.frame = CGRectMake(16, y, 100, 20);
    [self.view addSubview:self.amountTitleLabel];

    // CONST = 全部提现 (#1678FF)
    self.allButton = [UIButton buttonWithType:UIButtonTypeCustom];
    [self.allButton setTitle:@"全部提现" forState:UIControlStateNormal];
    [self.allButton setTitleColor:[UIColor colorWithHexString:@"#1678FF"] forState:UIControlStateNormal];
    self.allButton.titleLabel.font = [UIFont systemFontOfSize:14];
    self.allButton.frame = CGRectMake(W - 16 - 70, y, 70, 20);
    self.allButton.contentHorizontalAlignment = UIControlContentHorizontalAlignmentRight;
    [self.allButton addTarget:self action:@selector(allSelect) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:self.allButton];

    // 金额输入行：字体 DINPro-Medium、字号取自原包 [%i] 串联
    self.amountField = [[UITextField alloc] initWithFrame:CGRectMake(16, y + 30, W - 32, 52)];
    self.amountField.font = [UIFont fontWithName:@"DINPro-Medium" size:36] ?: [UIFont boldSystemFontOfSize:36];
    self.amountField.textColor = [UIColor colorWithHexString:@"#333333"];
    self.amountField.keyboardType = UIKeyboardTypeDecimalPad;
    self.amountField.placeholder = @"0.00";
    [self.amountField addTarget:self action:@selector(textChangedJudge) forControlEvents:UIControlEventEditingChanged];
    [self.view addSubview:self.amountField];

    // 下划线 #cccccc / 选中 #E5E5E5
    self.lineView = [[UIView alloc] initWithFrame:CGRectMake(0, CGRectGetMaxY(self.amountField.frame), W, 0.5)];
    self.lineView.backgroundColor = [UIColor colorWithHexString:@"#cccccc"];
    [self.view addSubview:self.lineView];

    // CONST = 输入金额超出可用余额 (#f04848)
    self.amountErrorLabel = [self labelWithText:@"输入金额超出可用余额"
                                     font:[UIFont systemFontOfSize:12]
                                    color:[UIColor colorWithHexString:@"#f04848"]];
    self.amountErrorLabel.frame = CGRectMake(16, CGRectGetMaxY(self.lineView.frame) + 6, W - 32, 16);
    self.amountErrorLabel.hidden = YES;
    [self.view addSubview:self.amountErrorLabel];

    y = CGRectGetMaxY(self.amountErrorLabel.frame) + 16;

    // ---- 到账金额 / 服务费 ----
    // [#999999] 标题 + [#333333] 数值
    self.arriveTitleLabel = [self labelWithText:@"到账金额"
                                           font:[UIFont systemFontOfSize:14]
                                          color:[UIColor colorWithHexString:@"#999999"]];
    self.arriveTitleLabel.frame = CGRectMake(16, y, 80, 20);
    [self.view addSubview:self.arriveTitleLabel];

    self.feeTitleLabel = [self labelWithText:@"服务费"
                                        font:[UIFont systemFontOfSize:14]
                                       color:[UIColor colorWithHexString:@"#999999"]];
    self.feeTitleLabel.frame = CGRectMake(16, y + 26, 80, 20);
    [self.view addSubview:self.feeTitleLabel];

    self.arriveValueLabel = [self labelWithText:@"¥0.00"
                                           font:[UIFont fontWithName:@"DINPro-Medium" size:14] ?: [UIFont systemFontOfSize:14]
                                          color:[UIColor colorWithHexString:@"#333333"]];
    self.arriveValueLabel.textAlignment = NSTextAlignmentRight;
    self.arriveValueLabel.frame = CGRectMake(W - 116, y, 100, 20);
    [self.view addSubview:self.arriveValueLabel];

    self.feeValueLabel = [self labelWithText:@"¥0.00"
                                        font:[UIFont fontWithName:@"DINPro-Medium" size:14] ?: [UIFont systemFontOfSize:14]
                                       color:[UIColor colorWithHexString:@"#333333"]];
    self.feeValueLabel.textAlignment = NSTextAlignmentRight;
    self.feeValueLabel.frame = CGRectMake(W - 116, y + 26, 100, 20);
    [self.view addSubview:self.feeValueLabel];

    y += 60;

    // ---- 免费额度行 ----
    // CONST = 剩余免费额度 ¥0.00 (#999999) + ZFB_Withdraw_Question
    self.freeQuotaLabel = [self labelWithText:@"剩余免费额度 ¥0.00"
                                        font:[UIFont systemFontOfSize:12]
                                       color:[UIColor colorWithHexString:@"#999999"]];
    self.freeQuotaLabel.frame = CGRectMake(16, y, 200, 18);
    [self.view addSubview:self.freeQuotaLabel];

    UIImageView *question = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"ZFB_Withdraw_Question"]];
    question.frame = CGRectMake(16 + 200 + 4, y + 1, 14, 14);
    [self.view addSubview:question];

    // CONST = 获得更多免费额度 (#4A6B97)
    self.moreQuotaButton = [UIButton buttonWithType:UIButtonTypeCustom];
    [self.moreQuotaButton setTitle:@"获得更多免费额度" forState:UIControlStateNormal];
    [self.moreQuotaButton setTitleColor:[UIColor colorWithHexString:@"#4A6B97"] forState:UIControlStateNormal];
    self.moreQuotaButton.titleLabel.font = [UIFont systemFontOfSize:12];
    self.moreQuotaButton.frame = CGRectMake(W - 16 - 110, y, 110, 18);
    self.moreQuotaButton.contentHorizontalAlignment = UIControlContentHorizontalAlignmentRight;
    [self.view addSubview:self.moreQuotaButton];

    y += 30;

    // ---- ZFB_Withdraw_Note 说明图 ----
    UIImage *noteImg = [UIImage imageNamed:@"ZFB_Withdraw_Note"];
    if (noteImg) {
        CGFloat nw = W - 32;
        CGFloat nh = noteImg.size.height * nw / MAX(noteImg.size.width, 1);
        UIImageView *note = [[UIImageView alloc] initWithImage:noteImg];
        note.frame = CGRectMake(16, y, nw, nh);
        [self.view addSubview:note];
        y += nh + 16;
    }

    // ---- ZFB_Withdraw_Advert 广告图 ----
    UIImage *adImg = [UIImage imageNamed:@"ZFB_Withdraw_Advert"];
    if (adImg) {
        CGFloat aw = W - 32;
        CGFloat ah = adImg.size.height * aw / MAX(adImg.size.width, 1);
        self.advertView = [[UIImageView alloc] initWithImage:adImg];
        self.advertView.frame = CGRectMake(16, y, aw, ah);
        [self.view addSubview:self.advertView];
        y += ah + 20;
    }

    // ---- 提现按钮 ----
    UIButton *submit = [UIButton buttonWithType:UIButtonTypeCustom];
    [submit setTitle:@"提现" forState:UIControlStateNormal];
    [submit setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    submit.titleLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightMedium];
    submit.frame = CGRectMake(16, y, W - 32, 46);
    submit.layer.cornerRadius = 23;
    submit.layer.masksToBounds = YES;
    [submit setBackgroundImage:[self imageWithColor:[UIColor colorWithHexString:@"#1678FF"]] forState:UIControlStateNormal];
    [submit addTarget:self action:@selector(withDraw) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:submit];

    return nil;
}

#pragma mark - 支付密码面板（setWithdraw）

- (id)setWithdraw {
    CGFloat W = UIScreen.mainScreen.bounds.size.width;
    CGFloat H = UIScreen.mainScreen.bounds.size.height;

    self.pswPanel = [[UIView alloc] initWithFrame:CGRectMake(0, H, W, 300)];
    // CONST = #f5f5f5
    self.pswPanel.backgroundColor = [UIColor colorWithHexString:@"#f5f5f5"];
    [self.view addSubview:self.pswPanel];

    // CONST = close（关闭按钮）
    UIButton *close = [UIButton buttonWithType:UIButtonTypeCustom];
    [close setImage:[UIImage imageNamed:@"close"] forState:UIControlStateNormal];
    close.frame = CGRectMake(12, 8, 32, 32);
    [close addTarget:self action:@selector(hideWithdraw) forControlEvents:UIControlEventTouchUpInside];
    [self.pswPanel addSubview:close];

    // CONST = 请输入支付密码 (#333333)
    self.pswTitleLabel = [self labelWithText:@"请输入支付密码"
                                        font:[UIFont systemFontOfSize:16 weight:UIFontWeightMedium]
                                       color:[UIColor colorWithHexString:@"#333333"]];
    self.pswTitleLabel.textAlignment = NSTextAlignmentCenter;
    self.pswTitleLabel.frame = CGRectMake(0, 10, W, 24);
    [self.pswPanel addSubview:self.pswTitleLabel];

    // CONST = 提现金额%.2f元，服务费%.2f元 (#000000)
    self.pswDescLabel = [self labelWithText:[NSString stringWithFormat:@"提现金额%.2f元，服务费%.2f元", 0.0, 0.0]
                                       font:[UIFont systemFontOfSize:13]
                                      color:[UIColor colorWithHexString:@"#000000"]];
    self.pswDescLabel.textAlignment = NSTextAlignmentCenter;
    self.pswDescLabel.frame = CGRectMake(0, 40, W, 18);
    [self.pswPanel addSubview:self.pswDescLabel];

    // CONST = ·（密码占位点，#c5c5c5 → #000000）
    self.pswLabels = [NSMutableArray array];
    CGFloat dotStartX = (W - 6 * 40) / 2.0;
    for (int i = 0; i < 6; i++) {
        UILabel *dot = [self labelWithText:@"·"
                                      font:[UIFont systemFontOfSize:28 weight:UIFontWeightBold]
                                     color:[UIColor colorWithHexString:@"#c5c5c5"]];
        dot.textAlignment = NSTextAlignmentCenter;
        dot.frame = CGRectMake(dotStartX + i * 40, 72, 40, 32);
        [self.pswPanel addSubview:dot];
        [self.pswLabels addObject:dot];
    }

    // CONST = 忘记密码？(#1677FE)
    self.forgetButton = [UIButton buttonWithType:UIButtonTypeCustom];
    [self.forgetButton setTitle:@"忘记密码？" forState:UIControlStateNormal];
    [self.forgetButton setTitleColor:[UIColor colorWithHexString:@"#1677FE"] forState:UIControlStateNormal];
    self.forgetButton.titleLabel.font = [UIFont systemFontOfSize:13];
    self.forgetButton.frame = CGRectMake(W - 16 - 90, 112, 90, 18);
    self.forgetButton.contentHorizontalAlignment = UIControlContentHorizontalAlignmentRight;
    [self.pswPanel addSubview:self.forgetButton];

    [self setKeyBoard];

    // ANIM animateWithDuration:animations:  → 面板上滑
    [UIView animateWithDuration:0.25 animations:^{
        self.pswPanel.frame = CGRectMake(0, H - 300, W, 300);
    }];
    return nil;
}

#pragma mark - 数字键盘

- (id)setKeyBoard {
    CGFloat W = UIScreen.mainScreen.bounds.size.width;
    UIView *kb = [[UIView alloc] initWithFrame:CGRectMake(0, 300 - 216, W, 216)];
    kb.backgroundColor = [UIColor colorWithHexString:@"#f5f5f5"];
    [self.pswPanel addSubview:kb];

    NSArray *titles = @[@"1", @"2", @"3", @"4", @"5", @"6", @"7", @"8", @"9", @"", @"0", @"del"];
    CGFloat bw = W / 3.0, bh = 54;
    for (int i = 0; i < titles.count; i++) {
        NSString *t = titles[i];
        UIButton *b = [UIButton buttonWithType:UIButtonTypeCustom];
        b.frame = CGRectMake((i % 3) * bw, (i / 3) * bh, bw, bh);
        // CONST = DINPro-Medium
        b.titleLabel.font = [UIFont fontWithName:@"DINPro-Medium" size:24] ?: [UIFont systemFontOfSize:24];
        [b setTitleColor:[UIColor colorWithHexString:@"#000000"] forState:UIControlStateNormal];
        if ([t isEqualToString:@"del"]) {
            // CONST = ZFB_Keyboard_Delete
            [b setImage:[UIImage imageNamed:@"ZFB_Keyboard_Delete"] forState:UIControlStateNormal];
        } else {
            [b setTitle:t forState:UIControlStateNormal];
        }
        b.tag = i;
        [b addTarget:self action:@selector(numClick:) forControlEvents:UIControlEventTouchUpInside];
        [kb addSubview:b];
    }
    return nil;
}

#pragma mark - 交互

- (void)numClick:(id)sender {
    UIButton *b = (UIButton *)sender;
    NSString *t = b.titleLabel.text ?: @"";
    NSMutableString *s = [NSMutableString stringWithString:self.amountField.text ?: @""];
    if (b.tag == 11) {                       // 删除
        if (s.length) [s deleteCharactersInRange:NSMakeRange(s.length - 1, 1)];
    } else if (t.length) {
        [s appendString:t];
    }
    self.amountField.text = s;
    [self textChangedJudge];
}

- (id)allSelect {
    // CONST = %.2f
    self.amountField.text = [NSString stringWithFormat:@"%.2f", 0.00];
    [self textChangedJudge];
    return nil;
}

- (id)textChangedJudge {
    double v = self.amountField.text.doubleValue;
    self.amountErrorLabel.hidden = (v <= 0);
    // CONST = %.2f
    self.arriveValueLabel.text = [NSString stringWithFormat:@"¥%.2f", v];
    self.feeValueLabel.text = [NSString stringWithFormat:@"¥%.2f", 0.0];
    return nil;
}

- (id)withDraw {
    if (!self.amountField.text.length) return nil;
    [self setWithdraw];
    return nil;
}

- (id)hideWithdraw {
    CGFloat W = UIScreen.mainScreen.bounds.size.width;
    CGFloat H = UIScreen.mainScreen.bounds.size.height;
    [UIView animateWithDuration:0.25 animations:^{
        self.pswPanel.frame = CGRectMake(0, H, W, 300);
    } completion:^(BOOL f) {
        [self.pswPanel removeFromSuperview];
        self.pswPanel = nil;
    }];
    return nil;
}

- (id)moreClick   { return nil; }
- (id)cancelClick { [self hideWithdraw]; return nil; }
- (id)chooseBank  { return nil; }
- (id)deleteClick { return nil; }
- (id)setPsw      { return nil; }
- (id)hideKeyBoard { return nil; }
- (id)deleteInput { return nil; }
- (id)bankIcon    { return nil; }
- (void)pswTextChanged:(id)a0 { }
- (void)textFieldDidBeginEditing:(id)a0 { [self setWithdraw]; }
- (void)editInput:(id)a0 { }
- (void)viewWillDisappear:(BOOL)animated { [super viewWillDisappear:animated]; }

#pragma mark - 工具

- (UILabel *)labelWithText:(NSString *)text font:(UIFont *)font color:(UIColor *)color {
    UILabel *l = [[UILabel alloc] init];
    l.text = text;
    l.font = font ?: [UIFont systemFontOfSize:14];
    l.textColor = color ?: [UIColor colorWithHexString:@"#333333"];
    return l;
}

- (UIImage *)imageWithColor:(UIColor *)color {
    CGRect r = CGRectMake(0, 0, 1, 1);
    UIGraphicsBeginImageContext(r.size);
    [color setFill];
    UIRectFill(r);
    UIImage *img = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    return img;
}

@end

