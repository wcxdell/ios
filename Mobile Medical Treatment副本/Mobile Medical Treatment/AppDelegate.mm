//
//  AppDelegate.m
//  Mobile Medical Treatment
//
//  Created by appel on 15/9/6.
//  Copyright (c) 2015年 appel. All rights reserved.
//

#import "AppDelegate.h"
#import "AppCoordinator.h"
#import "LoginViewController.h"
#import "FirstPageViewController.h"
#import "HospitalRegisterViewController.h"
#import "ConsultViewController.h"
#import "FriendsViewController.h"
#import "AboutMyViewController.h"

@interface AppDelegate ()

@end

//BMKMapManager* _mapManager;

@implementation AppDelegate


- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    // Override point for customization after application launch.
    if (!self.window) self.window = [[UIWindow alloc] initWithFrame:[UIScreen mainScreen].bounds];
    LoginViewController *loginViewController = [[LoginViewController alloc]initWithNibName:@"LoginViewController" bundle:nil];
    self.navigationController = [[UINavigationController alloc]initWithRootViewController:loginViewController];
    self.window.rootViewController = self.navigationController;
    
    [[UINavigationBar appearance] setBackgroundImage:[[UIImage imageNamed:@"green.jpg"] resizableImageWithCapInsets:UIEdgeInsetsMake(10, 0, 11, 0)]  //????????
                                       forBarMetrics:UIBarMetricsDefault];
    [[UINavigationBar appearance] setTitleTextAttributes:@{UITextAttributeTextColor:[UIColor whiteColor],
                                                           UITextAttributeFont:[UIFont systemFontOfSize:19]}];
    [[UINavigationBar appearance] setTintColor:[UIColor whiteColor]];
    
    [[UITabBar appearance] setBackgroundImage:[UIImage imageNamed:@"tab_background"]];
    [[UITabBar appearance] setSelectionIndicatorImage:[UIImage imageNamed:@"tab_selected_background"]];//????
    if ([[[UIDevice currentDevice] systemVersion] floatValue] >= 8.0) {
        [[UITabBar appearance] setSelectedImageTintColor:RGBACOLOR(0, 181, 255, 1.0)];
    }
    //[[UITabBarItem appearance] setTitleTextAttributes:@{UITextAttributeTextColor:RGBACOLOR(20, 153, 227, 1.0)} forState:UIControlStateSelected];
    [[UITableView appearance] setSectionIndexColor:RGBACOLOR(0, 181, 255, 1.0)];
    if ([[[UIDevice currentDevice] systemVersion] floatValue] >= 7.0) {
        [[UITableView appearance] setSectionIndexBackgroundColor:[UIColor clearColor]];
    }
    
//    // 要使用百度地图，请先启动BaiduMapManager
//    _mapManager = [[BMKMapManager alloc]init];
//    BOOL ret = [_mapManager start:@"bqM3gbKuMjZ0sb9WL10231QL" generalDelegate:self];
//    if (!ret) {
//        NSLog(@"manager start failed!");
//    }
    
    [self.window makeKeyAndVisible];
    
    return YES;
}

- (void)applicationWillResignActive:(UIApplication *)application {
    // Sent when the application is about to move from active to inactive state. This can occur for certain types of temporary interruptions (such as an incoming phone call or SMS message) or when the user quits the application and it begins the transition to the background state.
    // Use this method to pause ongoing tasks, disable timers, and throttle down OpenGL ES frame rates. Games should use this method to pause the game.
}

- (void)applicationDidEnterBackground:(UIApplication *)application {
    // Use this method to release shared resources, save user data, invalidate timers, and store enough application state information to restore your application to its current state in case it is terminated later.
    // If your application supports background execution, this method is called instead of applicationWillTerminate: when the user quits.
}

- (void)applicationWillEnterForeground:(UIApplication *)application {
    // Called as part of the transition from the background to the inactive state; here you can undo many of the changes made on entering the background.
}

- (void)applicationDidBecomeActive:(UIApplication *)application {
    // Restart any tasks that were paused (or not yet started) while the application was inactive. If the application was previously in the background, optionally refresh the user interface.
}

- (void)applicationWillTerminate:(UIApplication *)application {
    // Called when the application is about to terminate. Save data if appropriate. See also applicationDidEnterBackground:.
}

- (UITabBarItem *)itemWithTitle:(NSString *)title image:(UIImage *)image selectedImage:(UIImage *)selectedImage
{
    UITabBarItem *tabBarItem = nil;
    if ([[[UIDevice currentDevice] systemVersion] floatValue] >=7) {
        image = [image imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];  //这两个地方一定要加上
        selectedImage = [selectedImage imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
        tabBarItem = [[UITabBarItem alloc] initWithTitle:title image:image selectedImage:selectedImage];
    } else {
        tabBarItem = [[UITabBarItem alloc] init];
        [tabBarItem setFinishedSelectedImage:selectedImage withFinishedUnselectedImage:image];
    }
    return tabBarItem;
}

- (void)loginSuccessfulCompleteBlock:(void (^) (void))block
{
    [self fillViews:0];
    if (block) block();
}

- (void)fillViews:(NSInteger)i
{
    self.tabBar = [AppCoordinator mainInterfaceWithSelectedIndex:i < 0 ? 0 : (NSUInteger)i];
    self.window.rootViewController = self.tabBar;
}

- (UIImage *)reSizeImage:(UIImage *)image toSize:(CGSize)reSize

{
    UIGraphicsBeginImageContext(CGSizeMake(reSize.width, reSize.height));
    [image drawInRect:CGRectMake(0, 0, reSize.width, reSize.height)];
    UIImage *reSizeImage = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    
    return reSizeImage;
    
}

@end
