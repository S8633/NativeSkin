#import <UIKit/UIKit.h>
#import <objc/runtime.h>
static UIColor* presetColor(NSString*n){
 if([n isEqualToString:@"奶油黄"])return [UIColor colorWithRed:1 green:.96 blue:.86 alpha:1];
 if([n isEqualToString:@"薄荷绿"])return [UIColor colorWithRed:.90 green:.98 blue:.93 alpha:1];
 if([n isEqualToString:@"樱花粉"])return [UIColor colorWithRed:1 green:.92 blue:.95 alpha:1];
 return [UIColor whiteColor];
}
static void applySkin(UIView*v){
 NSDictionary*p=[NSDictionary dictionaryWithContentsOfFile:@"/var/mobile/Library/Preferences/com.songzihao.nativeskin.plist"]?:@{};
 if(![p[@"enabled"] boolValue])return;
 NSString*cls=NSStringFromClass([v class]);
 if([cls containsString:@"Key"]||[cls containsString:@"UIKB"]){
   if(v.bounds.size.width>20&&v.bounds.size.height>20&&v.bounds.size.height<120){
     v.backgroundColor=presetColor(p[@"preset"]?:@"默认白");
     v.layer.cornerRadius=p[@"corner"]?[p[@"corner"] floatValue]:8;
   }
 }
}
@interface UIView(NativeSkin)@end
@implementation UIView(NativeSkin)
+(void)load{static dispatch_once_t once;dispatch_once(&once,^{Method a=class_getInstanceMethod([UIView class],@selector(didMoveToWindow));Method b=class_getInstanceMethod([UIView class],@selector(ns_didMoveToWindow));method_exchangeImplementations(a,b);});}
-(void)ns_didMoveToWindow{[self ns_didMoveToWindow];applySkin(self);}
@end
