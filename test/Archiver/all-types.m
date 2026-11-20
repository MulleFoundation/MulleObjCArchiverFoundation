#import <MulleObjCArchiverFoundation/MulleObjCArchiverFoundation.h>
#include <stdio.h>
#include <string.h>


typedef struct
{
   int   a;
   int   b;
} Range2;


@interface Everything : NSObject < NSCoding>
{
@public
   BOOL               _bool;
   char               _char;
   unsigned char      _uchar;
   short              _short;
   unsigned short     _ushort;
   int                _int;
   unsigned int       _uint;
   long               _long;
   unsigned long      _ulong;
   long long          _longlong;
   unsigned long long _ulonglong;
   float              _float;
   double             _double;
   char               *_string;
   id                 _object;
   Class              _class;
   SEL                _selector;
   Range2             _range;
   int                _array[ 4];
   unsigned char      _bytes[ 5];
   NSUInteger         _byteslen;
   int                _vint;
   double             _vdouble;
}
@end


@implementation Everything

- (void) dealloc
{
   MulleObjCInstanceDeallocateMemory( self, _string);
   [super dealloc];
}


- (void) encodeWithCoder:(NSCoder *) coder
{
   char   types[ 32];

   [coder encodeValueOfObjCType:@encode( BOOL)
                             at:&_bool];
   [coder encodeValueOfObjCType:@encode( char)
                             at:&_char];
   [coder encodeValueOfObjCType:@encode( unsigned char)
                             at:&_uchar];
   [coder encodeValueOfObjCType:@encode( short)
                             at:&_short];
   [coder encodeValueOfObjCType:@encode( unsigned short)
                             at:&_ushort];
   [coder encodeValueOfObjCType:@encode( int)
                             at:&_int];
   [coder encodeValueOfObjCType:@encode( unsigned int)
                             at:&_uint];
   [coder encodeValueOfObjCType:@encode( long)
                             at:&_long];
   [coder encodeValueOfObjCType:@encode( unsigned long)
                             at:&_ulong];
   [coder encodeValueOfObjCType:@encode( long long)
                             at:&_longlong];
   [coder encodeValueOfObjCType:@encode( unsigned long long)
                             at:&_ulonglong];
   [coder encodeValueOfObjCType:@encode( float)
                             at:&_float];
   [coder encodeValueOfObjCType:@encode( double)
                             at:&_double];
   [coder encodeValueOfObjCType:@encode( char *)
                             at:&_string];
   [coder encodeValueOfObjCType:@encode( id)
                             at:&_object];
   [coder encodeValueOfObjCType:@encode( Class)
                             at:&_class];
   [coder encodeValueOfObjCType:@encode( SEL)
                             at:&_selector];
   [coder encodeValueOfObjCType:@encode( Range2)
                             at:&_range];
   [coder encodeArrayOfObjCType:@encode( int)
                          count:4
                             at:_array];
   [coder encodeBytes:_bytes
               length:5];
   [coder encodePropertyList:@"a plist"];

   // these all funnel through encodeObject:
   [coder encodeBycopyObject:_object];
   [coder encodeByrefObject:_object];
   [coder encodeConditionalObject:_object];

   strcpy( types, @encode( int));
   strcat( types, @encode( double));
   [coder encodeValuesOfObjCTypes:types, &_vint, &_vdouble];
}


- (id) initWithCoder:(NSCoder *) decoder
{
   unsigned char   *bytes;
   char            types[ 32];

   self = [self init];

   [decoder decodeValueOfObjCType:@encode( BOOL)
                               at:&_bool];
   [decoder decodeValueOfObjCType:@encode( char)
                               at:&_char];
   [decoder decodeValueOfObjCType:@encode( unsigned char)
                               at:&_uchar];
   [decoder decodeValueOfObjCType:@encode( short)
                               at:&_short];
   [decoder decodeValueOfObjCType:@encode( unsigned short)
                               at:&_ushort];
   [decoder decodeValueOfObjCType:@encode( int)
                               at:&_int];
   [decoder decodeValueOfObjCType:@encode( unsigned int)
                               at:&_uint];
   [decoder decodeValueOfObjCType:@encode( long)
                               at:&_long];
   [decoder decodeValueOfObjCType:@encode( unsigned long)
                               at:&_ulong];
   [decoder decodeValueOfObjCType:@encode( long long)
                               at:&_longlong];
   [decoder decodeValueOfObjCType:@encode( unsigned long long)
                               at:&_ulonglong];
   [decoder decodeValueOfObjCType:@encode( float)
                               at:&_float];
   [decoder decodeValueOfObjCType:@encode( double)
                               at:&_double];
   [decoder decodeValueOfObjCType:@encode( char *)
                               at:&_string];
   [decoder decodeValueOfObjCType:@encode( id)
                               at:&_object];
   [decoder decodeValueOfObjCType:@encode( Class)
                               at:&_class];
   [decoder decodeValueOfObjCType:@encode( SEL)
                               at:&_selector];
   [decoder decodeValueOfObjCType:@encode( Range2)
                               at:&_range];
   [decoder decodeArrayOfObjCType:@encode( int)
                            count:4
                               at:_array];

   bytes = [decoder decodeBytesWithReturnedLength:&_byteslen];
   if( bytes)
   {
      NSUInteger   i;

      for( i = 0; i < _byteslen && i < 5; i++)
         _bytes[ i] = bytes[ i];
   }

   [decoder decodePropertyList];
   [decoder decodeObject];
   [decoder decodeObject];
   [decoder decodeObject];

   strcpy( types, @encode( int));
   strcat( types, @encode( double));
   [decoder decodeValuesOfObjCTypes:types, &_vint, &_vdouble];

   return( self);
}

@end


int   main( int argc, const char *argv[])
{
   Everything   *everything;
   Everything   *copy;
   NSData       *data;

   @autoreleasepool
   {
      everything = [[Everything new] autorelease];

      everything->_bool      = YES;
      everything->_char      = 'A';
      everything->_uchar     = 200;
      everything->_short     = -1234;
      everything->_ushort    = 54321;
      everything->_int       = -123456;
      everything->_uint      = 123456;
      everything->_long      = -1234567890L;
      everything->_ulong     = 1234567890UL;
      everything->_longlong  = -1234567890123LL;
      everything->_ulonglong = 1234567890123ULL;
      everything->_float     = 1.5f;
      everything->_double    = 2.5;
      everything->_string    = MulleObjCInstanceDuplicateUTF8String( everything, "world");
      everything->_object    = @"object";
      everything->_class     = [Everything class];
      everything->_selector  = @selector( encodeWithCoder:);
      everything->_range.a   = 3;
      everything->_range.b   = 4;
      everything->_array[0]  = 10;
      everything->_array[1]  = 11;
      everything->_array[2]  = 12;
      everything->_array[3]  = 13;
      everything->_bytes[0]  = 1;
      everything->_bytes[1]  = 2;
      everything->_bytes[2]  = 3;
      everything->_bytes[3]  = 4;
      everything->_bytes[4]  = 5;
      everything->_vint      = 99;
      everything->_vdouble   = 9.5;

      data = [NSArchiver archivedDataWithRootObject:everything];
      copy = [NSUnarchiver unarchiveObjectWithData:data];
      if( ! copy)
      {
         mulle_printf( "copy is nil\n");
         return( 1);
      }

      mulle_printf( "bool=%d char=%d uchar=%d\n",
                    (int) copy->_bool, copy->_char, copy->_uchar);
      mulle_printf( "short=%d ushort=%d int=%d uint=%u\n",
                    copy->_short, copy->_ushort, copy->_int, copy->_uint);
      mulle_printf( "long=%ld ulong=%lu\n", copy->_long, copy->_ulong);
      mulle_printf( "longlong=%lld ulonglong=%llu\n",
                    copy->_longlong, copy->_ulonglong);
      mulle_printf( "float=%.1f double=%.1f\n", copy->_float, copy->_double);
      mulle_printf( "string=%s object=%s\n", copy->_string, [copy->_object UTF8String]);
      mulle_printf( "class=%d selector=%d\n",
                    (int) (copy->_class == [Everything class]),
                    (int) (copy->_selector == @selector( encodeWithCoder:)));
      mulle_printf( "range=%d,%d array=%d,%d,%d,%d\n",
                    copy->_range.a, copy->_range.b,
                    copy->_array[0], copy->_array[1], copy->_array[2], copy->_array[3]);
      mulle_printf( "byteslen=%lu bytes=%d,%d,%d,%d,%d\n",
                    (unsigned long) copy->_byteslen,
                    copy->_bytes[0], copy->_bytes[1], copy->_bytes[2],
                    copy->_bytes[3], copy->_bytes[4]);
      mulle_printf( "vint=%d vdouble=%.1f\n", copy->_vint, copy->_vdouble);
   }

   return( 0);
}
