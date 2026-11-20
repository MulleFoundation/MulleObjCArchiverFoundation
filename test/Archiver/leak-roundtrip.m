#import <MulleObjCArchiverFoundation/MulleObjCArchiverFoundation.h>
#include <mulle-testallocator/mulle-testallocator.h>
#include <stdio.h>

@interface Plain : NSObject < NSCoding>
{
   NSString   *_s;
}
- (void) setS:(NSString *) s;
@end

@implementation Plain
- (void) encodeWithCoder:(NSCoder *)coder { [coder encodeObject:_s]; }
- (id) initWithCoder:(NSCoder *)decoder { self = [super init]; _s = [[decoder decodeObject] retain]; return( self); }
- (void) dealloc { [_s release]; [super dealloc]; }
- (void) setS:(NSString *) s { [_s autorelease]; _s = [s retain]; }
@end

int   main( int argc, char *argv[])
{
   Plain   *p;
   Plain   *q;
   NSData  *d;

   p = [Plain new];
   [p setS:@"hello"];

   d = [NSArchiver archivedDataWithRootObject:p];
   mulle_printf( "len=%ld\n", (long) [d length]);

   q = [NSUnarchiver unarchiveObjectWithData:d];
   mulle_printf( "decoded=%s\n", q ? "yes" : "no");

   [p release];
   return( 0);
}
