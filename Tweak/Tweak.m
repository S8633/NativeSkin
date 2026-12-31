#import <UIKit/UIKit.h>
#import <objc/runtime.h>
static void applySkin(UIView *v){
  NSDictionary *p=[NSDictionary dictionaryWithContentsOfFile:@"/var/mobile/Library/Preferences/com.songzihao.nativeskin.plist"]?:@{};
  if(![p[@"enabled"] boolValue]) return;
  if([NSStringFromClass([v class]) isEqualToString:@"UIKBKeyView"]){
    v.backgroundColor=[UIColor colorWithRed:1 green:.97 blue:.93 alpha:1];
  }
}
@interface UIView (NativeSkin) @end
@implementation UIView (NativeSkin)
+ (void)load{ static dispatch_once_t once; dispatch_once(&once, ^{ Method a=class_getInstanceMethod([UIView class],@selector(didMoveToWindow)); Method b=class_getInstanceMethod([UIView class],@selector(ns_didMoveToWindow)); method_exchangeImplementations(a,b); }); }
- (void)ns_didMoveToWindow{ [self ns_didMoveToWindow]; applySkin(self); }
@end
