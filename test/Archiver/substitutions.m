#import <MulleObjCArchiverFoundation/MulleObjCArchiverFoundation.h>


@interface Base : NSObject < NSCoding>
{
@public
   int   _x;
}
@end


@implementation Base

- (void) encodeWithCoder:(NSCoder *) coder
{
   [coder encodeValueOfObjCType:@encode( int)
                             at:&_x];
}


- (id) initWithCoder:(NSCoder *) decoder
{
   self = [self init];
   [decoder decodeValueOfObjCType:@encode( int)
                               at:&_x];
   return( self);
}

@end


@interface Derived : Base
@end


@implementation Derived
@end


int   main( int argc, const char *argv[])
{
   NSData               *data;
   NSArchiver           *archiver;
   MulleObjCUnarchiver  *unarchiver;
   Derived              *derived;
   Base                 *base;
   NSString             *name;
   id                   obj;

   @autoreleasepool
   {
      // encoder: substitute the runtime class name "Derived" with "Base"
      archiver = [[[NSArchiver alloc] init] autorelease];

      name = [archiver classNameEncodedForTrueClassName:@"Derived"];
      mulle_printf( "encoded-unsubstituted=%s\n", name ? [name UTF8String] : "(nil)");

      [archiver encodeClassName:@"Derived"
                  intoClassName:@"Base"];

      name = [archiver classNameEncodedForTrueClassName:@"Derived"];
      mulle_printf( "encoded-name=%s\n", name ? [name UTF8String] : "(nil)");

      derived      = [[Derived new] autorelease];
      derived->_x  = 42;
      [archiver encodeRootObject:derived];
      data = [archiver archiverData];

      obj = [NSUnarchiver unarchiveObjectWithData:data];
      mulle_printf( "encoded-as-Base isBase=%d x=%d\n",
                    (int) ([obj isKindOfClass:[Base class]] &&
                           ![obj isKindOfClass:[Derived class]]),
                    ((Base *) obj)->_x);

      // decoder: the archive name mapping is looked up via the unarchiver
      base     = [[Base new] autorelease];
      base->_x = 18;
      data     = [NSArchiver archivedDataWithRootObject:base];

      unarchiver = [[[NSUnarchiver alloc] initForReadingWithData:data] autorelease];

      name = [unarchiver classNameDecodedForArchiveClassName:@"Base"];
      mulle_printf( "decoded-unsubstituted=%s\n", name ? [name UTF8String] : "(nil)");

      [unarchiver decodeClassName:@"Base"
                      asClassName:@"Derived"];

      name = [unarchiver classNameDecodedForArchiveClassName:@"Base"];
      mulle_printf( "decoded-name=%s\n", name ? [name UTF8String] : "(nil)");

      obj = [unarchiver decodeObject];
      mulle_printf( "decoded-as-Derived isDerived=%d x=%d\n",
                    (int) [obj isKindOfClass:[Derived class]],
                    ((Base *) obj)->_x);

      // class level substitution (Apple class API), applies to
      // +unarchiveObjectWithData:
      [NSUnarchiver decodeClassName:@"Base"
                        asClassName:@"Derived"];

      name = [NSUnarchiver classNameDecodedForArchiveClassName:@"Base"];
      mulle_printf( "class-decoded-name=%s\n", name ? [name UTF8String] : "(nil)");

      obj = [NSUnarchiver unarchiveObjectWithData:data];
      mulle_printf( "class-decoded-as-Derived isDerived=%d x=%d\n",
                    (int) [obj isKindOfClass:[Derived class]],
                    ((Base *) obj)->_x);

      // decoder object substitution: swap an object by equality
      data       = [NSArchiver archivedDataWithRootObject:@"hello"];
      unarchiver = [[[NSUnarchiver alloc] initForReadingWithData:data] autorelease];
      [unarchiver replaceObject:@"hello"
                     withObject:@"world"];
      obj = [unarchiver decodeObject];
      mulle_printf( "replaced=%s\n", [obj UTF8String]);
   }

   return( 0);
}
