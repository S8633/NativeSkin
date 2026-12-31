#import <UIKit/UIKit.h>
@interface VC:UIViewController<UIDocumentPickerDelegate>@end
@implementation VC
- (void)viewDidLoad{ [super viewDidLoad]; self.view.backgroundColor=[UIColor systemGroupedBackgroundColor]; self.title=@"原生输入法皮肤";
 NSArray *titles=@[@"启用皮肤",@"导入微信输入法皮肤 zip…",@"清除导入皮肤"];
 for(int i=0;i<3;i++){ UIButton *b=[UIButton buttonWithType:UIButtonTypeSystem]; b.frame=CGRectMake(16,120+i*64,self.view.bounds.size.width-32,52); b.backgroundColor=[UIColor whiteColor]; b.layer.cornerRadius=12; [b setTitle:titles[i] forState:0]; b.tag=i; [b addTarget:self action:@selector(tap:) forControlEvents:UIControlEventTouchUpInside]; [self.view addSubview:b]; } }
- (void)tap:(UIButton*)b{ if(b.tag==1){ UIDocumentPickerViewController *p=[[UIDocumentPickerViewController alloc] initWithDocumentTypes:@[@"public.zip-archive",@"public.data"] inMode:UIDocumentPickerModeImport]; p.delegate=self; [self presentViewController:p animated:YES completion:nil]; }
 else { NSMutableDictionary *p=[NSMutableDictionary dictionaryWithDictionary:[NSDictionary dictionaryWithContentsOfFile:@"/var/mobile/Library/Preferences/com.songzihao.nativeskin.plist"]?:@{}]; p[@"enabled"]=b.tag==0?@YES:@NO; [p writeToFile:@"/var/mobile/Library/Preferences/com.songzihao.nativeskin.plist" atomically:YES]; } }
- (void)documentPicker:(UIDocumentPickerViewController*)c didPickDocumentsAtURLs:(NSArray<NSURL*>*)urls{ NSURL *u=urls.firstObject; BOOL ok=[u startAccessingSecurityScopedResource]; NSData *d=[NSData dataWithContentsOfURL:u]; if(ok)[u stopAccessingSecurityScopedResource]; NSString *dir=@"/var/mobile/Library/NativeSkin"; [[NSFileManager defaultManager] createDirectoryAtPath:dir withIntermediateDirectories:YES attributes:nil error:nil]; BOOL saved=d && [d writeToFile:[dir stringByAppendingPathComponent:@"skin.zip"] atomically:YES]; UIAlertController *a=[UIAlertController alertControllerWithTitle:saved?@"导入成功":@"导入失败" message:saved?[NSString stringWithFormat:@"%@（%.1f MB）已导入，重新打开键盘生效",u.lastPathComponent,d.length/1048576.0]:@"没读到文件，换个zip试试" preferredStyle:UIAlertControllerStyleAlert]; [a addAction:[UIAlertAction actionWithTitle:@"好" style:0 handler:nil]]; [self presentViewController:a animated:YES completion:nil]; }
@end
@interface App:UIResponder<UIApplicationDelegate>@property UIWindow*window;@end
@implementation App
- (BOOL)application:(UIApplication*)a didFinishLaunchingWithOptions:(NSDictionary*)o{ self.window=[[UIWindow alloc]initWithFrame:[UIScreen mainScreen].bounds]; self.window.rootViewController=[[UINavigationController alloc]initWithRootViewController:[VC new]]; [self.window makeKeyAndVisible]; return YES; }
@end
int main(int argc,char**argv){ @autoreleasepool{ return UIApplicationMain(argc,argv,nil,NSStringFromClass([App class])); } }
