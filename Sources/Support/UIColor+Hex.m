//
//  UIColor+Hex.m
//
#import "UIColor+Hex.h"

@implementation UIColor (Hex)

+ (instancetype)colorWithHexString:(NSString *)hex {
    return [self colorWithHexString:hex alpha:1.0];
}

+ (instancetype)colorWithHexString:(NSString *)hex alpha:(CGFloat)alpha {
    if (![hex isKindOfClass:[NSString class]]) return [UIColor clearColor];
    NSString *s = [[hex stringByTrimmingCharactersInSet:
                    [NSCharacterSet whitespaceAndNewlineCharacterSet]] uppercaseString];
    if ([s hasPrefix:@"#"]) s = [s substringFromIndex:1];
    if ([s hasPrefix:@"0X"]) s = [s substringFromIndex:2];
    if (s.length == 3) {
        s = [NSString stringWithFormat:@"%c%c%c%c%c%c",
             [s characterAtIndex:0], [s characterAtIndex:0],
             [s characterAtIndex:1], [s characterAtIndex:1],
             [s characterAtIndex:2], [s characterAtIndex:2]];
    }
    unsigned long long v = 0;
    NSScanner *sc = [NSScanner scannerWithString:s];
    if (![sc scanHexLongLong:&v]) return [UIColor clearColor];
    CGFloat r, g, b, a = alpha;
    if (s.length == 8) {
        a = ((v >> 24) & 0xFF) / 255.0;
        r = ((v >> 16) & 0xFF) / 255.0;
        g = ((v >> 8) & 0xFF) / 255.0;
        b = (v & 0xFF) / 255.0;
    } else {
        r = ((v >> 16) & 0xFF) / 255.0;
        g = ((v >> 8) & 0xFF) / 255.0;
        b = (v & 0xFF) / 255.0;
    }
    return [UIColor colorWithRed:r green:g blue:b alpha:a];
}

@end
