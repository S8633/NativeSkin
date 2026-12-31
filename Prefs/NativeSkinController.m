#import <UIKit/UIKit.h>
@interface PSListController:UIViewController @end
@interface NativeSkinController:PSListController<UIDocumentPickerDelegate>@property UISwitch*sw;@end
@implementation NativeSkinController
- (UILabel*)label:(NSString*)t frame:(CGRect)f size:(CGFloat)s bold:(BOOL)b color:(UIColor*)c{ UILabel*l=[[UILabel alloc]initWithFrame:f]; l.text=t; l.font=b?[UIFont boldSystemFontOfSize:s]:[UIFont systemFontOfSize:s]; l.textColor=c; l.numberOfLines=0; [self.view addSubview:l]; return l; }
- (UIView*)card:(CGRect)f{ UIView*v=[[UIView alloc]initWithFrame:f]; v.backgroundColor=[UIColor whiteColor]; v.layer.cornerRadius=16; [self.view addSubview:v]; return v; }
- (void)viewDidLoad{ [super viewDidLoad]; self.view.backgroundColor=[UIColor colorWithRed:.95 green:.95 blue:.97 alpha:1]; self.title=@"原皮换装术"; CGFloat w=[UIScreen mainScreen].bounds.size.width;
 UIImageView*icon=[[UIImageView alloc]initWithFrame:CGRectMake(w/2-32,100,64,64)]; icon.image=[UIImage imageNamed:@"AppIcon29x29@3x"]; icon.layer.cornerRadius=14; icon.clipsToBounds=YES; [self.view addSubview:icon];
 [self label:@"原皮换装术" frame:CGRectMake(16,172,w-32,32) size:26 bold:YES color:[UIColor blackColor]].textAlignment=NSTextAlignmentCenter;
 [self label:@"给微信输入法换皮肤，适配9键和26键" frame:CGRectMake(16,206,w-32,22) size:14 bold:NO color:[UIColor grayColor]].textAlignment=NSTextAlignmentCenter;
 [self label:@"插件设置" frame:CGRectMake(32,244,w-64,20) size:13 bold:NO color:[UIColor grayColor]];
 UIView*c1=[self card:CGRectMake(16,268,w-32,56)];
 UILabel*l1=[[UILabel alloc]initWithFrame:CGRectMake(16,0,w-120,56)]; l1.text=@"启用皮肤"; l1.font=[UIFont boldSystemFontOfSize:16]; [c1 addSubview:l1];
 self.sw=[[UISwitch alloc]initWithFrame:CGRectMake(w-32-66,12,51,31)]; [self.sw addTarget:self action:@selector(toggle:) forControlEvents:UIControlEventValueChanged]; [c1 addSubview:self.sw];
 [self label:@"给微信输入法换皮肤，适配9键和26键。修改后重新打开键盘即可生效，无需注销。" frame:CGRectMake(32,332,w-64,36) size:12 bold:NO color:[UIColor grayColor]];
 [self label:@"导入皮肤" frame:CGRectMake(32,380,w-64,20) size:13 bold:NO color:[UIColor grayColor]];
 UIView*c2=[self card:CGRectMake(16,404,w-32,112)];
 NSArray*t=@[@"导入微信输入法皮肤…",@"清除导入皮肤"];
 for(int i=0;i<2;i++){ UIButton*b=[UIButton buttonWithType:UIButtonTypeSystem]; b.frame=CGRectMake(0,i*56,w-32,56); b.contentHorizontalAlignment=UIControlContentHorizontalAlignmentLeft; b.titleEdgeInsets=UIEdgeInsetsMake(0,16,0,0); [b setTitle:t[i] forState:0]; b.tag=i+1; [b addTarget:self action:@selector(tap:) forControlEvents:UIControlEventTouchUpInside]; [c2 addSubview:b]; }
 [self label:@"直接选择微信输入法皮肤 zip 压缩包，按皮肤 ini 配置识别每个按键的键帽图与字色，导入后重新打开键盘生效。" frame:CGRectMake(32,524,w-64,36) size:12 bold:NO color:[UIColor grayColor]];
 [self label:@"预设皮肤" frame:CGRectMake(32,560,w-64,20) size:13 bold:NO color:[UIColor grayColor]];
 UIView*cp=[self card:CGRectMake(16,584,w-32,56)]; UILabel*lp=[[UILabel alloc]initWithFrame:CGRectMake(16,0,120,56)]; lp.text=@"皮肤"; lp.font=[UIFont boldSystemFontOfSize:16]; [cp addSubview:lp];
 UILabel*lv=[[UILabel alloc]initWithFrame:CGRectMake(w-180,0,140,56)]; lv.text=@"浅米白毛绒 ›"; lv.textColor=[UIColor grayColor]; lv.textAlignment=NSTextAlignmentRight; [cp addSubview:lv];
 [self label:@"按键样式" frame:CGRectMake(32,652,w-64,20) size:13 bold:NO color:[UIColor grayColor]];
 UIView*cs=[self card:CGRectMake(16,676,w-32,112)];
 UISlider*sl=[[UISlider alloc]initWithFrame:CGRectMake(16,8,w-110,40)]; sl.minimumValue=0; sl.maximumValue=16; sl.value=8; [cs addSubview:sl];
 UILabel*lc=[[UILabel alloc]initWithFrame:CGRectMake(w-80,8,40,40)]; lc.text=@"8.0"; lc.textColor=[UIColor grayColor]; [cs addSubview:lc];
 UILabel*lf=[[UILabel alloc]initWithFrame:CGRectMake(16,56,w-140,56)]; lf.text=@"功能键单独配色"; lf.font=[UIFont boldSystemFontOfSize:16]; [cs addSubview:lf];
 UISwitch*sw2=[[UISwitch alloc]initWithFrame:CGRectMake(w-32-66,68,51,31)]; [cs addSubview:sw2];
 [self label:@"当前导入皮肤：未导入" frame:CGRectMake(32,800,w-64,20) size:13 bold:NO color:[UIColor grayColor]];
 [self label:@"皮肤预览" frame:CGRectMake(32,832,w-64,20) size:13 bold:NO color:[UIColor grayColor]];
 UIView*pv=[self card:CGRectMake(16,856,w-32,150)]; pv.backgroundColor=[UIColor colorWithRed:.92 green:.92 blue:.94 alpha:1];
 NSArray*rows=@[@"QWERTYUIOP",@"ASDFGHJKL",@"ZXCVBNM"];
 for(int r=0;r<3;r++){ NSString*row=rows[r]; CGFloat kw=(w-64)/10; for(int i=0;i<row.length;i++){ UILabel*k=[[UILabel alloc]initWithFrame:CGRectMake(16+i*kw+(10-row.length)*kw/2,12+r*44,kw-6,36)]; k.text=[row substringWithRange:NSMakeRange(i,1)]; k.textAlignment=NSTextAlignmentCenter; k.backgroundColor=[UIColor whiteColor]; k.layer.cornerRadius=8; k.clipsToBounds=YES; [pv addSubview:k]; } }
 [self label:@"导入原理：读取皮肤zip里的ini配置，按键位RECT和键帽图文件名匹配原生键盘按键，替换键帽背景与字色；导入后保存到本地，重新打开键盘时注入生效，无需注销。" frame:CGRectMake(32,1014,w-64,54) size:12 bold:NO color:[UIColor grayColor]];
 [self label:@"原皮换装术 1.0.8 · 作者 songzihao · 适配 iOS 15-16 / Dopamine" frame:CGRectMake(32,1074,w-64,20) size:12 bold:NO color:[UIColor grayColor]]; }
- (void)toggle:(UISwitch*)s{ NSMutableDictionary*p=[NSMutableDictionary dictionary]; p[@"enabled"]=@(s.on); [p writeToFile:@"/var/mobile/Library/Preferences/com.songzihao.nativeskin.plist" atomically:YES]; }
- (void)tap:(UIButton*)b{ if(b.tag==1){ UIDocumentPickerViewController*p=[[UIDocumentPickerViewController alloc]initWithDocumentTypes:@[@"public.zip-archive",@"public.data"] inMode:UIDocumentPickerModeImport]; p.delegate=self; [self presentViewController:p animated:YES completion:nil]; } }
- (void)documentPicker:(UIDocumentPickerViewController*)c didPickDocumentsAtURLs:(NSArray<NSURL*>*)urls{ NSURL*u=urls.firstObject; BOOL ok=[u startAccessingSecurityScopedResource]; NSData*d=[NSData dataWithContentsOfURL:u]; if(ok)[u stopAccessingSecurityScopedResource]; NSString*dir=@"/var/mobile/Library/NativeSkin"; [[NSFileManager defaultManager]createDirectoryAtPath:dir withIntermediateDirectories:YES attributes:nil error:nil]; BOOL saved=d&&[d writeToFile:[dir stringByAppendingPathComponent:@"skin.zip"] atomically:YES]; UIAlertController*a=[UIAlertController alertControllerWithTitle:saved?@"导入成功":@"导入失败" message:saved?@"重新打开键盘生效":@"没读到文件" preferredStyle:1]; [a addAction:[UIAlertAction actionWithTitle:@"好" style:0 handler:nil]]; [self presentViewController:a animated:YES completion:nil]; }
@end
