#import <UIKit/UIKit.h>
@interface VC:UIViewController<UIDocumentPickerDelegate>@end
@implementation VC
- (void)viewDidLoad{ [super viewDidLoad]; self.view.backgroundColor=[UIColor systemGroupedBackgroundColor]; self.title=@"原生输入法皮肤";
 NSArray *titles=@[@"启用皮肤",@"导入微信输入法皮肤 zip…",@"清除导入皮肤"];
 for(int i=0;i<3;i++){ UIButton *b=[UIButton buttonWithType:UIButtonTypeSystem]; b.frame=CGRectMake(16,120+i*64,self.view.bounds.size.width-32,52); b.backgroundColor=[UIColor whiteColor]; b.layer.cornerRadius=12; [b setTitle:titles[i] forState:0]; b.tag=i; [b addTarget:self action:@selector(tap:) forControlEvents:UIControlEventTouchUpInside]; [self.view addSubview:b]; } }
- (void)tap:(UIButton*)b{ if(b.tag==1){ UIDocumentPickerViewController *p=[[UIDocumentPickerViewController alloc] initWithDocumentTypes:@[@"public.zip-archive",@"public.data"] inMode:UIDocumentPickerModeImport]; p.delegate=self; [self presentViewController:p animated:YES completion:nil]; }
 else { NSMutableDictionary *p=[NSMutableDictionary dictionaryWithDictionary:[NSDictionary dictionaryWithContentsOfFile:@"/var/mobile/Library/Preferences/com.songzihao.nativeskin.plist"]?:@{}]; p[@"enabled"]=b.tag==0?@YES:@NO; [p writeToFile:@"/var/mobile/Library/Preferences/com.songzihao.nativeskin.plist" atomically:YES]; } }
- (void)documentPicker:(UIDocumentPickerViewController*)c didPickDocumentsAtURLs:(NSArray<NSURL*>*)urls{ NSString *dst=@"/var/mobile/Library/NativeSkin/skin.zip"; [[NSFileManager defaultManager] createDirectoryAtPath:@"/var/mobile/Library/NativeSkin" withIntermediateDirectories:YES attributes:nil error:nil]; [[NSFileManager defaultManager] removeItemAtPath:dst error:nil]; [[NSFileManager defaultManager] copyItemAtURL:urls.firstObject toURL:[NSURL fileURLWithPath:dst] error:nil]; }
@end
@interface App:UIResponder<UIApplicationDelegate>@property UIWindow*window;@end
@implementation App
- (BOOL)application:(UIApplication*)a didFinishLaunchingWithOptions:(NSDictionary*)o{ self.window=[[UIWindow alloc]initWithFrame:[UIScreen mainScreen].bounds]; self.window.rootViewController=[[UINavigationController alloc]initWithRootViewController:[VC new]]; [self.window makeKeyAndVisible]; return YES; }
@end
int main(int argc,char**argv){ @autoreleasepool{ return UIApplicationMain(argc,argv,nil,NSStringFromClass([App class])); } }
