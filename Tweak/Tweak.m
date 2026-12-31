#import <UIKit/UIKit.h>
#import <objc/runtime.h>
static NSDictionary *prefs(void){ return [NSDictionary dictionaryWithContentsOfFile:@"/var/mobile/Library/Preferences/com.songzihao.nativeskin.plist"] ?: @{}; }
static UIColor *hexColor(NSString *s){ unsigned v=0; [[NSScanner scannerWithString:[s stringByReplacingOccurrencesOfString:@"#" withString:@""]] scanHexInt:&v]; return [UIColor colorWithRed:((v>>16)&255)/255.0 green:((v>>8)&255)/255.0 blue:(v&255)/255.0 alpha:1]; }
static void applySkin(UIView *v){ NSDictionary *p=prefs(); if(p[@"enabled"] && ![p[@"enabled"] boolValue]) return; NSString *cls=NSStringFromClass([v class]); if([cls containsString:@"UIKB"]){ v.backgroundColor=hexColor(p[@"keyColor"]?:@"#FFF8EE"); v.layer.cornerRadius=p[@"corner"]?[p[@"corner"] floatValue]:8; v.layer.masksToBounds=YES; } }
@interface UIView (NativeSkin) @end
@implementation UIView (NativeSkin)
+ (void)load{ static dispatch_once_t once; dispatch_once(&once, ^{ Method a=class_getInstanceMethod([UIView class],@selector(layoutSubviews)); Method b=class_getInstanceMethod([UIView class],@selector(ns_layoutSubviews)); method_exchangeImplementations(a,b); }); }
- (void)ns_layoutSubviews{ [self ns_layoutSubviews]; applySkin(self); }
@end
