#import <MulleObjCArchiverFoundation/MulleObjCArchiverFoundation.h>
#include <stdio.h>


@interface Holder : NSObject < NSCoding>
{
   id   _value;
   id   _snapshot;
}
- (id) value;
- (id) snapshot;
@end


@implementation Holder

- (void) dealloc
{
   [_snapshot release];
   [_value release];
   [super dealloc];
}


- (id) value
{
   return( _value);
}


- (id) snapshot
{
   return( _snapshot);
}


- (void) encodeWithCoder:(NSCoder *) coder
{
   [coder encodeObject:@{ @"x": @{ @"y": @"z" } }];
}


- (id) initWithCoder:(NSCoder *) decoder
{
   self = [self init];

   _value = [[decoder decodeObject] retain];
   mulle_printf( "decode-time count=%lu\n", (unsigned long) [_value count]);

   // a value derived from the decoded object while still decoding
   _snapshot = [[[_value objectForKey:@"x"] objectForKey:@"y"] retain];
   mulle_printf( "snapshot=%s\n",
           _snapshot ? [[_snapshot description] UTF8String] : "(nil)");
   return( self);
}

@end


int   main( int argc, const char *argv[])
{
   NSDictionary   *dictionary;
   NSDictionary   *copy;
   NSData         *data;
   Holder         *holder;

   @autoreleasepool
   {
      dictionary = @{ @"x": @{ @"y": @"z" } };
      data       = [NSArchiver archivedDataWithRootObject:dictionary];
      copy       = [NSUnarchiver unarchiveObjectWithData:data];
      mulle_printf( "root copy[x][y]=%s\n",
              [[[copy objectForKey:@"x"] objectForKey:@"y"] UTF8String]);

      data   = [NSArchiver archivedDataWithRootObject:[[Holder new] autorelease]];
      holder = [NSUnarchiver unarchiveObjectWithData:data];
      mulle_printf( "after count=%lu\n", (unsigned long) [[holder value] count]);
      mulle_printf( "after value[x][y]=%s\n",
              [[[[holder value] objectForKey:@"x"] objectForKey:@"y"] UTF8String]);
      mulle_printf( "after snapshot=%s\n",
              [holder snapshot] ? [[[holder snapshot] description] UTF8String] : "(nil)");
   }

   return( 0);
}
