
#import <UIKit/UIKit.h>
@interface PSListController:UIViewController @end
@interface NativeSkinController:PSListController<UIDocumentPickerDelegate>
@property UIScrollView*scroll; @property UILabel*skinValue; @property UILabel*cornerValue; @property UILabel*statusLabel; @property UIView*preview; @property NSMutableArray*keys; @property UISwitch*enableSwitch;
@end
@implementation NativeSkinController
- (NSString*)prefsPath{return @"/var/mobile/Library/Preferences/com.songzihao.nativeskin.plist";}
- (NSMutableDictionary*)prefs{return [NSMutableDictionary dictionaryWithContentsOfFile:[self prefsPath]]?:[NSMutableDictionary dictionary];}
- (void)save:(NSDictionary*)updates{NSMutableDictionary*p=[self prefs];[p addEntriesFromDictionary:updates];[p writeToFile:[self prefsPath] atomically:YES];}
- (UILabel*)label:(NSString*)t y:(CGFloat)y h:(CGFloat)h size:(CGFloat)s bold:(BOOL)b color:(UIColor*)c{
 CGFloat w=[UIScreen mainScreen].bounds.size.width;
 UILabel*l=[[UILabel alloc]initWithFrame:CGRectMake(32,y,w-64,h)];l.text=t;l.numberOfLines=0;
 l.font=b?[UIFont boldSystemFontOfSize:s]:[UIFont systemFontOfSize:s];l.textColor=c;[self.scroll addSubview:l];return l;}
- (UIView*)cardY:(CGFloat)y h:(CGFloat)h{
 CGFloat w=[UIScreen mainScreen].bounds.size.width;
 UIView*v=[[UIView alloc]initWithFrame:CGRectMake(16,y,w-32,h)];v.backgroundColor=[UIColor whiteColor];v.layer.cornerRadius=14;[self.scroll addSubview:v];return v;}
- (UIButton*)rowButton:(UIView*)card y:(CGFloat)y title:(NSString*)t tag:(NSInteger)tag{
 CGFloat w=[UIScreen mainScreen].bounds.size.width;
 UIButton*b=[UIButton buttonWithType:UIButtonTypeSystem];b.frame=CGRectMake(0,y,w-32,52);
 b.contentHorizontalAlignment=UIControlContentHorizontalAlignmentLeft;b.titleEdgeInsets=UIEdgeInsetsMake(0,16,0,0);
 [b setTitle:t forState:UIControlStateNormal];b.titleLabel.font=[UIFont systemFontOfSize:16];b.tag=tag;
 [b addTarget:self action:@selector(tap:) forControlEvents:UIControlEventTouchUpInside];[card addSubview:b];return b;}
- (void)viewDidLoad{[super viewDidLoad];self.title=@"原皮换装术";
 self.view.backgroundColor=[UIColor colorWithRed:.95 green:.95 blue:.97 alpha:1];
 CGFloat w=[UIScreen mainScreen].bounds.size.width; CGFloat h=[UIScreen mainScreen].bounds.size.height;
 self.scroll=[[UIScrollView alloc]initWithFrame:CGRectMake(0,0,w,h)];self.scroll.backgroundColor=self.view.backgroundColor;
 [self.view addSubview:self.scroll]; self.keys=[NSMutableArray array];
 NSDictionary*p=[self prefs];
 CGFloat y=96;
 UIImageView*icon=[[UIImageView alloc]initWithFrame:CGRectMake(w/2-32,y,64,64)];
 icon.image=[UIImage imageNamed:@"AppIcon29x29@3x"];icon.layer.cornerRadius=14;icon.clipsToBounds=YES;[self.scroll addSubview:icon];y+=76;
 [self label:@"原皮换装术" y:y h:34 size:26 bold:YES color:[UIColor blackColor]].textAlignment=NSTextAlignmentCenter;y+=38;
 [self label:@"给微信输入法换皮肤，适配9键和26键" y:y h:22 size:14 bold:NO color:[UIColor grayColor]].textAlignment=NSTextAlignmentCenter;y+=36;
 [self label:@"插件设置" y:y h:20 size:13 bold:NO color:[UIColor grayColor]];y+=24;
 UIView*c1=[self cardY:y h:52];
 UILabel*l1=[[UILabel alloc]initWithFrame:CGRectMake(16,0,160,52)];l1.text=@"启用皮肤";l1.font=[UIFont boldSystemFontOfSize:16];[c1 addSubview:l1];
 self.enableSwitch=[[UISwitch alloc]initWithFrame:CGRectMake(w-32-67,10,51,31)];
 self.enableSwitch.on=[p[@"enabled"] boolValue];
 [self.enableSwitch addTarget:self action:@selector(toggle:) forControlEvents:UIControlEventValueChanged];[c1 addSubview:self.enableSwitch];y+=60;
 [self label:@"给微信输入法换皮肤，适配9键和26键。打开键盘立即生效，无需注销。" y:y h:34 size:12 bold:NO color:[UIColor grayColor]];y+=42;
 [self label:@"导入皮肤" y:y h:20 size:13 bold:NO color:[UIColor grayColor]];y+=24;
 UIView*c2=[self cardY:y h:104];
 [self rowButton:c2 y:0 title:@"导入微信输入法皮肤…" tag:1];
 [self rowButton:c2 y:52 title:@"清除导入皮肤" tag:2];y+=112;
 [self label:@"直接选择zip后缀的皮肤文件导入即可使用。按皮肤ini配置识别9键与26键每个按键的键帽图与字色，导入后打开键盘立即生效。" y:y h:50 size:12 bold:NO color:[UIColor grayColor]];y+=58;
 BOOL imported=[[NSFileManager defaultManager]fileExistsAtPath:@"/var/mobile/Library/NativeSkin/skin.zip"];
 self.statusLabel=[self label:imported?@"当前导入皮肤：已导入":@"当前导入皮肤：未导入" y:y h:20 size:13 bold:NO color:[UIColor grayColor]];y+=32;
 [self label:@"预设皮肤" y:y h:20 size:13 bold:NO color:[UIColor grayColor]];y+=24;
 UIView*cp=[self cardY:y h:52];
 UIButton*skinBtn=[self rowButton:cp y:0 title:@"皮肤" tag:3];[skinBtn setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];skinBtn.titleLabel.font=[UIFont boldSystemFontOfSize:16];
 self.skinValue=[[UILabel alloc]initWithFrame:CGRectMake(w-190,0,140,52)];
 self.skinValue.text=[NSString stringWithFormat:@"%@ ›",p[@"preset"]?:@"默认白"];
 self.skinValue.textColor=[UIColor grayColor];self.skinValue.textAlignment=NSTextAlignmentRight;[cp addSubview:self.skinValue];y+=64;
 [self label:@"按键样式" y:y h:20 size:13 bold:NO color:[UIColor grayColor]];y+=24;
 UIView*cs=[self cardY:y h:104];
 UISlider*sl=[[UISlider alloc]initWithFrame:CGRectMake(16,6,w-110,40)];sl.minimumValue=0;sl.maximumValue=16;
 sl.value=p[@"corner"]?[p[@"corner"] floatValue]:8;
 [sl addTarget:self action:@selector(sliderChanged:) forControlEvents:UIControlEventValueChanged];[cs addSubview:sl];
 self.cornerValue=[[UILabel alloc]initWithFrame:CGRectMake(w-82,6,44,40)];
 self.cornerValue.text=[NSString stringWithFormat:@"%.1f",sl.value];self.cornerValue.textColor=[UIColor grayColor];[cs addSubview:self.cornerValue];
 UILabel*lf=[[UILabel alloc]initWithFrame:CGRectMake(16,52,180,52)];lf.text=@"功能键单独配色";lf.font=[UIFont boldSystemFontOfSize:16];[cs addSubview:lf];
 UISwitch*sw2=[[UISwitch alloc]initWithFrame:CGRectMake(w-32-67,62,51,31)];sw2.on=[p[@"funcColor"] boolValue];
 [sw2 addTarget:self action:@selector(funcToggle:) forControlEvents:UIControlEventValueChanged];[cs addSubview:sw2];y+=116;
 [self label:@"皮肤预览（26键）" y:y h:20 size:13 bold:NO color:[UIColor grayColor]];y+=24;
 self.preview=[self cardY:y h:150];self.preview.backgroundColor=[UIColor colorWithRed:.92 green:.92 blue:.94 alpha:1];
 NSArray*rows=@[@"QWERTYUIOP",@"ASDFGHJKL",@"ZXCVBNM"];
 for(int r=0;r<3;r++){NSString*row=rows[r];CGFloat kw=(w-64)/10;
  for(int i=0;i<(int)row.length;i++){
   UILabel*k=[[UILabel alloc]initWithFrame:CGRectMake(16+i*kw+(10-row.length)*kw/2,12+r*44,kw-6,36)];
   k.text=[row substringWithRange:NSMakeRange(i,1)];k.textAlignment=NSTextAlignmentCenter;
   k.backgroundColor=[UIColor whiteColor];k.layer.cornerRadius=sl.value;k.clipsToBounds=YES;
   [self.preview addSubview:k];[self.keys addObject:k];}}
 y+=162;
 [self label:@"导入原理：读取皮肤zip里的ini配置，按键位RECT和键帽图文件名匹配微信输入法9键与26键按键，替换键帽背景与字色；导入后保存到本地，打开键盘时注入生效，无需注销。" y:y h:66 size:12 bold:NO color:[UIColor grayColor]];y+=74;
 [self label:@"原皮换装术 1.1.1 · 作者 songzihao · 适配 iOS 15-16 / Dopamine" y:y h:20 size:12 bold:NO color:[UIColor grayColor]];y+=40;
 self.scroll.contentSize=CGSizeMake(w,y);
 [self applyPreset:p[@"preset"]?:@"默认白"];
}
- (void)applyPreset:(NSString*)name{
 UIColor*key=[UIColor whiteColor];UIColor*bg=[UIColor colorWithRed:.92 green:.92 blue:.94 alpha:1];
 if([name isEqualToString:@"奶油黄"]){key=[UIColor colorWithRed:1 green:.96 blue:.86 alpha:1];bg=[UIColor colorWithRed:.98 green:.92 blue:.78 alpha:1];}
 if([name isEqualToString:@"薄荷绿"]){key=[UIColor colorWithRed:.90 green:.98 blue:.93 alpha:1];bg=[UIColor colorWithRed:.78 green:.93 blue:.85 alpha:1];}
 if([name isEqualToString:@"樱花粉"]){key=[UIColor colorWithRed:1 green:.92 blue:.95 alpha:1];bg=[UIColor colorWithRed:.98 green:.84 blue:.90 alpha:1];}
 self.preview.backgroundColor=bg;
 for(UILabel*k in self.keys)k.backgroundColor=key;
 self.skinValue.text=[NSString stringWithFormat:@"%@ ›",name];
}
- (void)toggle:(UISwitch*)s{[self save:@{@"enabled":@(s.on)}];}
- (void)funcToggle:(UISwitch*)s{[self save:@{@"funcColor":@(s.on)}];}
- (void)sliderChanged:(UISlider*)sl{
 self.cornerValue.text=[NSString stringWithFormat:@"%.1f",sl.value];
 for(UILabel*k in self.keys)k.layer.cornerRadius=sl.value;
 [self save:@{@"corner":@(sl.value)}];
}
- (void)tap:(UIButton*)b{
 if(b.tag==1){
  UIDocumentPickerViewController*p=[[UIDocumentPickerViewController alloc]initWithDocumentTypes:@[@"public.zip-archive",@"public.data"] inMode:UIDocumentPickerModeImport];
  p.delegate=self;[self presentViewController:p animated:YES completion:nil];
 }else if(b.tag==2){
  [[NSFileManager defaultManager]removeItemAtPath:@"/var/mobile/Library/NativeSkin/skin.zip" error:nil];
  self.statusLabel.text=@"当前导入皮肤：未导入";
  [self alert:@"已清除" msg:@"导入皮肤已清除"];
 }else if(b.tag==3){
  UIAlertController*a=[UIAlertController alertControllerWithTitle:@"选择预设皮肤" message:nil preferredStyle:UIAlertControllerStyleActionSheet];
  for(NSString*name in @[@"默认白",@"奶油黄",@"薄荷绿",@"樱花粉"]){
   [a addAction:[UIAlertAction actionWithTitle:name style:UIAlertActionStyleDefault handler:^(UIAlertAction*act){
     [self applyPreset:name];[self save:@{@"preset":name}];
   }]];
  }
  [a addAction:[UIAlertAction actionWithTitle:@"取消" style:UIAlertActionStyleCancel handler:nil]];
  [self presentViewController:a animated:YES completion:nil];
 }
}
- (void)alert:(NSString*)t msg:(NSString*)m{
 UIAlertController*a=[UIAlertController alertControllerWithTitle:t message:m preferredStyle:UIAlertControllerStyleAlert];
 [a addAction:[UIAlertAction actionWithTitle:@"好" style:UIAlertActionStyleDefault handler:nil]];
 [self presentViewController:a animated:YES completion:nil];
}
- (void)documentPicker:(UIDocumentPickerViewController*)c didPickDocumentsAtURLs:(NSArray<NSURL*>*)urls{
 NSURL*u=urls.firstObject;BOOL ok=[u startAccessingSecurityScopedResource];
 NSData*d=[NSData dataWithContentsOfURL:u];if(ok)[u stopAccessingSecurityScopedResource];
 NSString*dir=@"/var/mobile/Library/NativeSkin";
 [[NSFileManager defaultManager]createDirectoryAtPath:dir withIntermediateDirectories:YES attributes:nil error:nil];
 BOOL saved=d.length>0&&[d writeToFile:[dir stringByAppendingPathComponent:@"skin.zip"] atomically:YES];
 if(saved)self.statusLabel.text=[NSString stringWithFormat:@"当前导入皮肤：%@",u.lastPathComponent];
 [self alert:saved?@"导入成功":@"导入失败" msg:saved?@"打开键盘立即生效":@"没读到文件，换个zip试试"];
}
@end
