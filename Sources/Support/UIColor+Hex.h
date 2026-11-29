//
//  UIColor+Hex.h  —  原包用的是 colorWithHexString:，这里补齐同一套接口
//
#import <UIKit/UIKit.h>

@interface UIColor (Hex)
+ (instancetype)colorWithHexString:(NSString *)hex;      // #RRGGBB / RRGGBB / #AARRGGBB
+ (instancetype)colorWithHexString:(NSString *)hex alpha:(CGFloat)alpha;
@end
