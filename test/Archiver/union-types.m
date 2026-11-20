#import <MulleObjCArchiverFoundation/MulleObjCArchiverFoundation.h>
#include <string.h>


// largest member first: @encode -> "(IntUnion=ic)"
typedef union
{
   int    i;
   char   c;
} IntUnion;


// largest member last: @encode -> "(CharFirstUnion=ci)"
typedef union
{
   char   c;
   int    i;
} CharFirstUnion;


// float / pointer sized union
typedef union
{
   double   d;
   char     bytes[ 8];
} DoubleUnion;


@interface Unions : NSObject < NSCoding>
{
@public
   IntUnion        _u1;
   CharFirstUnion  _u2;
   DoubleUnion     _u3;
}
@end


@implementation Unions

- (void) encodeWithCoder:(NSCoder *) coder
{
   [coder encodeValueOfObjCType:@encode( IntUnion)
                             at:&_u1];
   [coder encodeValueOfObjCType:@encode( CharFirstUnion)
                             at:&_u2];
   [coder encodeValueOfObjCType:@encode( DoubleUnion)
                             at:&_u3];
}


- (id) initWithCoder:(NSCoder *) decoder
{
   self = [self init];

   [decoder decodeValueOfObjCType:@encode( IntUnion)
                               at:&_u1];
   [decoder decodeValueOfObjCType:@encode( CharFirstUnion)
                               at:&_u2];
   [decoder decodeValueOfObjCType:@encode( DoubleUnion)
                               at:&_u3];
   return( self);
}

@end


int   main( int argc, const char *argv[])
{
   Unions   *unions;
   Unions   *copy;
   NSData   *data;

   @autoreleasepool
   {
      unions = [[Unions new] autorelease];

      unions->_u1.i = 0x11223344;
      unions->_u2.i = -777;
      unions->_u3.d = 3.25;

      @try
      {
         data = [NSArchiver archivedDataWithRootObject:unions];
         copy = [NSUnarchiver unarchiveObjectWithData:data];
      }
      @catch( NSException *exception)
      {
         mulle_printf( "exception: %s\n", [[exception reason] UTF8String]);
         return( 1);
      }

      mulle_printf( "u1=%08x u2=%i u3=%.2f\n",
                    (unsigned int) copy->_u1.i,
                    copy->_u2.i,
                    copy->_u3.d);
   }

   return( 0);
}
