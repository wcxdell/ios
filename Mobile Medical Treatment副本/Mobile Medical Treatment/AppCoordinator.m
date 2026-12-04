#import "AppCoordinator.h"
#import "FirstPageViewController.h"
#import "HospitalRegisterViewController.h"
#import "ConsultViewController.h"
#import "FriendsViewController.h"
#import "AboutMyViewController.h"
@implementation AppCoordinator
+ (UITabBarController *)mainInterfaceWithSelectedIndex:(NSUInteger)index {
    NSArray *classes = @[[FirstPageViewController class], [HospitalRegisterViewController class], [ConsultViewController class], [FriendsViewController class], [AboutMyViewController class]];
    NSArray *titles = @[@"首页", @"挂号", @"咨询", @"友圈", @"我的"];
    NSArray *images = @[@"tab_mainservice_gray", @"tab_guahao_icon_gray", @"ask_white", @"friend_gray", @"me_white"];
    NSArray *selected = @[@"tab_mainservice_blue", @"tab_guahao_icon_blue", @"ask_blue", @"friend_green", @"me_blue"];
    NSMutableArray *controllers = [NSMutableArray array];
    for (NSUInteger i = 0; i < classes.count; i++) {
        Class controllerClass = classes[i];
        UIViewController *screen = [[controllerClass alloc] initWithNibName:NSStringFromClass(controllerClass) bundle:nil];
        UINavigationController *navigation = [[UINavigationController alloc] initWithRootViewController:screen];
        navigation.tabBarItem = [[UITabBarItem alloc] initWithTitle:titles[i] image:[self icon:images[i]] selectedImage:[self icon:selected[i]]];
        [controllers addObject:navigation];
    }
    UITabBarController *tabs = [[UITabBarController alloc] init];
    tabs.viewControllers = controllers; tabs.selectedIndex = index < controllers.count ? index : 0;
    return tabs;
}
+ (UIImage *)icon:(NSString *)name {
    UIImage *image = [UIImage imageNamed:name]; if (!image) return nil;
    CGSize size = CGSizeMake(32, 32); UIGraphicsBeginImageContextWithOptions(size, NO, 0);
    [image drawInRect:(CGRect){CGPointZero, size}]; UIImage *result = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext(); return [result imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
}
@end
