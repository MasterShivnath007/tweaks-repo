#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <substrate.h>
#import <objc/runtime.h>
#import <objc/message.h>

// Rewrite the outgoing PhonePe version/build fields so the server treats this
// build as current. All header/body rewrites from the working fix are kept.
static NSURLRequest *pp_fixReq(NSURLRequest *req) {
    @try {
        if (!req) return req;
        NSMutableURLRequest *m = [req mutableCopy];
        NSDictionary *h = [m allHTTPHeaderFields] ?: @{};
        for (NSString *k in [h allKeys]) {
            NSString *v = [h objectForKey:k];
            if (!v) continue;
            NSString *fv = [v stringByReplacingOccurrencesOfString:@"26112700" withString:@"26112703"];
            if (![fv isEqualToString:v]) [m setValue:fv forHTTPHeaderField:k];
        }
        [m setValue:@"26112703" forHTTPHeaderField:@"X-SOURCE-VERSION-NUMBER"];
        [m setValue:@"26.1127.00" forHTTPHeaderField:@"X-SOURCE-BUILD-VERSION"];
        NSData *body = [m HTTPBody];
        if (body && [body length]) {
            NSString *s = [[[NSString alloc] initWithData:body encoding:NSUTF8StringEncoding] autorelease];
            if (s) {
                NSString *fixed = [s stringByReplacingOccurrencesOfString:@"26.1127.00.26.1127.00" withString:@"26.1127.00.26112703"];
                fixed = [fixed stringByReplacingOccurrencesOfString:@"26112700" withString:@"26112703"];
                fixed = [fixed stringByReplacingOccurrencesOfString:@"\"versionCode\":\"26.1127.00\"" withString:@"\"versionCode\":\"26112703\""];
                fixed = [fixed stringByReplacingOccurrencesOfString:@"\"appVersionCode\":\"26.1127.00\"" withString:@"\"appVersionCode\":\"26112703\""];
                if (![fixed isEqualToString:s]) [m setHTTPBody:[fixed dataUsingEncoding:NSUTF8StringEncoding]];
            }
        }
        return [m autorelease];
    } @catch (id e) {
        return req;
    }
}

// NSURLSession hooks: apply the rewrite, then call through unchanged.
static id (*pp_orig_dtrCH)(id, SEL, NSURLRequest *, void (^)(NSData *, NSURLResponse *, NSError *)) = NULL;
static id pp_dtrCH(id self, SEL _cmd, NSURLRequest *req, void (^completion)(NSData *, NSURLResponse *, NSError *)) {
    req = pp_fixReq(req);
    return pp_orig_dtrCH ? pp_orig_dtrCH(self, _cmd, req, completion) : nil;
}
static id (*pp_orig_dtr)(id, SEL, NSURLRequest *) = NULL;
static id pp_dtr(id self, SEL _cmd, NSURLRequest *req) {
    req = pp_fixReq(req);
    return pp_orig_dtr ? pp_orig_dtr(self, _cmd, req) : nil;
}
static id (*pp_orig_upload)(id, SEL, NSURLRequest *, NSData *, void (^)(NSData *, NSURLResponse *, NSError *)) = NULL;
static id pp_upload(id self, SEL _cmd, NSURLRequest *req, NSData *data, void (^completion)(NSData *, NSURLResponse *, NSError *)) {
    req = pp_fixReq(req);
    return pp_orig_upload ? pp_orig_upload(self, _cmd, req, data, completion) : nil;
}

// Bundle + OS spoof: make the app see 26.1127.00 / 26112703 / iOS 17.1.
static NSString *(*pp_orig_bundleObj)(id, SEL, NSString *) = NULL;
static NSString *pp_bundleObj(id self, SEL _cmd, NSString *key) {
    @try {
        if ([key isEqualToString:@"CFBundleShortVersionString"]) return @"26.1127.00";
        if ([key isEqualToString:@"CFBundleVersion"]) return @"26112703";
    } @catch (id e) {
    }
    return pp_orig_bundleObj ? pp_orig_bundleObj(self, _cmd, key) : nil;
}

static NSDictionary *(*pp_orig_infoDict)(id, SEL) = NULL;
static NSDictionary *pp_infoDict(id self, SEL _cmd) {
    NSDictionary *d = pp_orig_infoDict ? pp_orig_infoDict(self, _cmd) : nil;
    NSMutableDictionary *m = d ? [d mutableCopy] : [NSMutableDictionary dictionary];
    [m setObject:@"26.1127.00" forKey:@"CFBundleShortVersionString"];
    [m setObject:@"26112703" forKey:@"CFBundleVersion"];
    return [m autorelease];
}

static NSOperatingSystemVersion (*pp_orig_osver)(id, SEL) = NULL;
static NSOperatingSystemVersion pp_osver(id self, SEL _cmd) {
    NSOperatingSystemVersion v; v.majorVersion = 17; v.minorVersion = 1; v.patchVersion = 0;
    return v;
}

static NSString *(*pp_orig_osverstr)(id, SEL) = NULL;
static NSString *pp_osverstr(id self, SEL _cmd) { return @"17.1.0"; }

static BOOL (*pp_orig_isAtLeast)(id, SEL, NSOperatingSystemVersion) = NULL;
static BOOL pp_isAtLeast(id self, SEL _cmd, NSOperatingSystemVersion v) { return YES; }

// Strip server-supplied HTML from labels/attributed text so home tiles render
// as plain text instead of raw markup.
static NSString *pp_cleanHTML(NSString *s) {
    if (!s) return s;
    if ([s rangeOfString:@"<"].location == NSNotFound && [s rangeOfString:@"&"].location == NSNotFound) return s;
    NSString *r = s;
    NSRegularExpression *br = [NSRegularExpression regularExpressionWithPattern:@"<br\\s*/?>" options:NSRegularExpressionCaseInsensitive error:NULL];
    r = [br stringByReplacingMatchesInString:r options:0 range:NSMakeRange(0, [r length]) withTemplate:@" "];
    NSRegularExpression *tag = [NSRegularExpression regularExpressionWithPattern:@"<[^>]+>" options:0 error:NULL];
    r = [tag stringByReplacingMatchesInString:r options:0 range:NSMakeRange(0, [r length]) withTemplate:@""];
    r = [r stringByReplacingOccurrencesOfString:@"&nbsp;" withString:@" "];
    r = [r stringByReplacingOccurrencesOfString:@"&amp;" withString:@"&"];
    r = [r stringByReplacingOccurrencesOfString:@"&#39;" withString:@"'"];
    r = [r stringByReplacingOccurrencesOfString:@"&lt;" withString:@"<"];
    r = [r stringByReplacingOccurrencesOfString:@"&gt;" withString:@">"];
    r = [r stringByReplacingOccurrencesOfString:@"&quot;" withString:@"\""];
    NSArray *parts = [r componentsSeparatedByCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSMutableArray *kept = [NSMutableArray array];
    for (NSString *p in parts) if ([p length]) [kept addObject:p];
    return [kept componentsJoinedByString:@" "];
}

static void (*pp_origSetText)(id, SEL, NSString *) = NULL;
static void pp_setText(id self, SEL _cmd, NSString *text) {
    if (pp_origSetText) pp_origSetText(self, _cmd, pp_cleanHTML(text));
}
static void (*pp_origSetAttr)(id, SEL, NSAttributedString *) = NULL;
static void pp_setAttr(id self, SEL _cmd, NSAttributedString *attr) {
    NSString *s = [attr string];
    if (s && ([s rangeOfString:@"<"].location != NSNotFound || [s rangeOfString:@"&"].location != NSNotFound)) {
        NSString *clean = pp_cleanHTML(s);
        if (pp_origSetText) { pp_origSetText(self, @selector(setText:), clean); return; }
    }
    if (pp_origSetAttr) pp_origSetAttr(self, _cmd, attr);
}

// Dismiss the "App not supported" / force-update alert and hide raw-HTML tiles.
static BOOL pp_isUpdateText(NSString *s) {
    if (!s) return NO;
    NSArray *keys = @[@"App not supported", @"no longer supported", @"App Update Required", @"update the app", @"update the App", @"new version"];
    for (NSString *k in keys) if ([s rangeOfString:k].location != NSNotFound) return YES;
    return NO;
}

static void pp_hideRawTiles(UIView *root, int depth) {
    if (!root || depth > 12) return;
    @try {
        if ([root isKindOfClass:[UILabel class]]) {
            NSString *t = [(UILabel *)root text];
            if (t && [t rangeOfString:@"<"].location != NSNotFound &&
                ([t rangeOfString:@"PhonePe"].location != NSNotFound ||
                 [t rangeOfString:@"Explore"].location != NSNotFound ||
                 [t rangeOfString:@"Invite"].location != NSNotFound)) {
                UIView *tile = [root superview];
                if (tile && [tile isKindOfClass:[UIView class]]) {
                    CGRect f = [tile frame];
                    if (f.size.width >= 80 && f.size.width <= 420 && f.size.height >= 30) {
                        [(UIView *)tile setHidden:YES];
                    }
                }
            }
        }
        for (UIView *s in [root subviews]) pp_hideRawTiles(s, depth + 1);
    } @catch (id e) {
    }
}

// Minimize -> restore fix: when the app returns from background PhonePe leaves a
// foreground TouchID/lock window and blur snapshot in place. Hide it so the app
// is usable again. Runs on didBecomeActive and from the poll loop.
static BOOL pp_viewHasText(UIView *v, NSArray *needles, int depth) {
    if (!v || depth > 12) return NO;
    @try {
        NSString *t = nil;
        if ([v isKindOfClass:[UILabel class]]) t = [(UILabel *)v text];
        else if ([v isKindOfClass:[UIButton class]]) t = [(UIButton *)v currentTitle];
        if (t) {
            for (NSString *n in needles) if ([t rangeOfString:n].location != NSNotFound) return YES;
        }
        for (UIView *s in [v subviews]) if (pp_viewHasText(s, needles, depth + 1)) return YES;
    } @catch (id e) {
    }
    return NO;
}

static void pp_clearLockWindows(void) {
    @try {
        NSArray *needles = @[@"PhonePe Locked", @"relaunch the app to unlock"];
        for (UIWindow *w in [UIApplication sharedApplication].windows) {
            UIViewController *r = [w rootViewController];
            BOOL lock = NO;
            NSString *rc = r ? NSStringFromClass([r class]) : @"";
            if ([rc rangeOfString:@"TouchID"].location != NSNotFound || [rc rangeOfString:@"Lock"].location != NSNotFound) lock = YES;
            if (!lock) lock = pp_viewHasText([r view], needles, 0);
            if (lock) {
                [w setHidden:YES];
                [w setAlpha:0.0];
                [w setUserInteractionEnabled:NO];
                [[r view] setUserInteractionEnabled:NO];
            }
        }
    } @catch (id e) {
    }
}

static void pp_pollTick(int attempt) {
    @autoreleasepool {
        @try {
            pp_clearLockWindows();
            for (UIWindow *w in [UIApplication sharedApplication].windows) {
                UIViewController *c = [w rootViewController];
                for (int i = 0; i < 8 && c; i++) {
                    if ([c isKindOfClass:[UIAlertController class]]) {
                        UIAlertController *a = (UIAlertController *)c;
                        if (pp_isUpdateText([a title]) || pp_isUpdateText([a message])) {
                            ((void (*)(id, SEL, BOOL, void (^)(void)))objc_msgSend)(c, sel_registerName("dismissViewControllerAnimated:completion:"), NO, nil);
                        }
                    }
                    c = [c presentedViewController];
                }
                pp_hideRawTiles([w rootViewController] ? [[w rootViewController] view] : w, 0);
            }
        } @catch (id e) {
        }
        if (attempt < 200) {
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.15 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                pp_pollTick(attempt + 1);
            });
        }
    }
}

static void pp_installHooks(void) {
    @try {
        Method m = class_getInstanceMethod([NSBundle class], @selector(objectForInfoDictionaryKey:));
        if (m) { pp_orig_bundleObj = (NSString * (*)(id, SEL, NSString *))method_getImplementation(m); method_setImplementation(m, (IMP)pp_bundleObj); }
        Method im = class_getInstanceMethod([NSBundle class], @selector(infoDictionary));
        if (im) { pp_orig_infoDict = (NSDictionary * (*)(id, SEL))method_getImplementation(im); method_setImplementation(im, (IMP)pp_infoDict); }
        Method os1 = class_getInstanceMethod([NSProcessInfo class], @selector(operatingSystemVersion));
        if (os1) { pp_orig_osver = (NSOperatingSystemVersion (*)(id, SEL))method_getImplementation(os1); method_setImplementation(os1, (IMP)pp_osver); }
        Method os2 = class_getInstanceMethod([NSProcessInfo class], @selector(operatingSystemVersionString));
        if (os2) { pp_orig_osverstr = (NSString * (*)(id, SEL))method_getImplementation(os2); method_setImplementation(os2, (IMP)pp_osverstr); }
        Method os3 = class_getInstanceMethod([NSProcessInfo class], @selector(isOperatingSystemAtLeastVersion:));
        if (os3) { pp_orig_isAtLeast = (BOOL (*)(id, SEL, NSOperatingSystemVersion))method_getImplementation(os3); method_setImplementation(os3, (IMP)pp_isAtLeast); }
        Method q1 = class_getInstanceMethod([NSURLSession class], @selector(dataTaskWithRequest:completionHandler:));
        if (q1) { pp_orig_dtrCH = (id (*)(id, SEL, NSURLRequest *, void (^)(NSData *, NSURLResponse *, NSError *)))method_getImplementation(q1); method_setImplementation(q1, (IMP)pp_dtrCH); }
        Method q2 = class_getInstanceMethod([NSURLSession class], @selector(dataTaskWithRequest:));
        if (q2) { pp_orig_dtr = (id (*)(id, SEL, NSURLRequest *))method_getImplementation(q2); method_setImplementation(q2, (IMP)pp_dtr); }
        Method q3 = class_getInstanceMethod([NSURLSession class], @selector(uploadTaskWithRequest:fromData:completionHandler:));
        if (q3) { pp_orig_upload = (id (*)(id, SEL, NSURLRequest *, NSData *, void (^)(NSData *, NSURLResponse *, NSError *)))method_getImplementation(q3); method_setImplementation(q3, (IMP)pp_upload); }
        Method tx = class_getInstanceMethod([UILabel class], @selector(setText:));
        if (tx) { pp_origSetText = (void (*)(id, SEL, NSString *))method_getImplementation(tx); method_setImplementation(tx, (IMP)pp_setText); }
        Method ax = class_getInstanceMethod([UILabel class], @selector(setAttributedText:));
        if (ax) { pp_origSetAttr = (void (*)(id, SEL, NSAttributedString *))method_getImplementation(ax); method_setImplementation(ax, (IMP)pp_setAttr); }
    } @catch (id e) {
    }
}

__attribute__((constructor)) static void PPDiagStart(void) {
    @autoreleasepool {
        NSString *bid = [[NSBundle mainBundle] bundleIdentifier];
        if (![bid isEqualToString:@"com.phonepe.PhonePeApp"]) return;
        pp_installHooks();
        [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationDidBecomeActiveNotification object:nil queue:[NSOperationQueue mainQueue] usingBlock:^(NSNotification *note) {
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                pp_clearLockWindows();
            });
        }];
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            pp_pollTick(0);
        });
    }
}
