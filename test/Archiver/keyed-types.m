#import <MulleObjCArchiverFoundation/MulleObjCArchiverFoundation.h>
#include <stdio.h>
#include <string.h>


// a value object that uses keyed coding (NSKeyedArchiver can only archive
// objects whose -encodeWithCoder: uses keyed methods)
@interface KeyedValue : NSObject < NSCoding>
{
@public
   int   _value;
}
@end


@implementation KeyedValue

- (void) encodeWithCoder:(NSCoder *) coder
{
   [coder encodeInt:_value
             forKey:@"value"];
}


- (id) initWithCoder:(NSCoder *) coder
{
   self   = [self init];
   _value = [coder decodeIntForKey:@"value"];
   return( self);
}

@end


@interface Keyed : NSObject < NSCoding>
{
@public
   BOOL          _bool;
   int           _int;
   int32_t       _int32;
   int64_t       _int64;
   float         _float;
   double        _double;
   KeyedValue    *_object;
   unsigned char _bytes[ 5];
   NSUInteger    _byteslen;
   BOOL          _has;
}
@end


@implementation Keyed

- (void) dealloc
{
   [_object release];
   [super dealloc];
}


- (void) encodeWithCoder:(NSCoder *) coder
{
   [coder encodeBool:_bool
              forKey:@"bool"];
   [coder encodeInt:_int
             forKey:@"int"];
   [coder encodeInt32:_int32
               forKey:@"int32"];
   [coder encodeInt64:_int64
               forKey:@"int64"];
   [coder encodeFloat:_float
               forKey:@"float"];
   [coder encodeDouble:_double
                forKey:@"double"];
   [coder encodeObject:_object
                forKey:@"object"];
   [coder encodeBytes:_bytes
               length:5
               forKey:@"bytes"];
   [coder encodeConditionalObject:_object
                            forKey:@"conditional"];
}


- (id) initWithCoder:(NSCoder *) coder
{
   unsigned char   *bytes;

   self = [self init];

   _bool   = [coder decodeBoolForKey:@"bool"];
   _int    = [coder decodeIntForKey:@"int"];
   _int32  = [coder decodeInt32ForKey:@"int32"];
   _int64  = [coder decodeInt64ForKey:@"int64"];
   _float  = [coder decodeFloatForKey:@"float"];
   _double = [coder decodeDoubleForKey:@"double"];
   _object = [[coder decodeObjectForKey:@"object"] retain];

   bytes = [coder decodeBytesForKey:@"bytes"
                     returnedLength:&_byteslen];
   if( bytes)
      memcpy( _bytes, bytes, _byteslen < 5 ? _byteslen : 5);
   else
      _byteslen = 0;

   _has = [coder containsValueForKey:@"object"];

   return( self);
}

@end


int   main( int argc, const char *argv[])
{
   Keyed        *keyed;
   Keyed        *copy;
   KeyedValue   *value;
   NSData       *data;

   @autoreleasepool
   {
      value = [[KeyedValue new] autorelease];
      value->_value = 7;

      keyed = [[Keyed new] autorelease];

      keyed->_bool     = YES;
      keyed->_int      = 42;
      keyed->_int32    = 43;
      keyed->_int64    = 44;
      keyed->_float    = 1.5f;
      keyed->_double   = 2.5;
      keyed->_object   = [value retain];
      keyed->_bytes[0] = 1;
      keyed->_bytes[1] = 2;
      keyed->_bytes[2] = 3;
      keyed->_bytes[3] = 4;
      keyed->_bytes[4] = 5;

      data = [NSKeyedArchiver archivedDataWithRootObject:keyed];
      copy = [NSKeyedUnarchiver unarchiveObjectWithData:data];

      mulle_printf( "keyed: bool=%d int=%d int32=%d int64=%lld\n",
              (int) copy->_bool, copy->_int, copy->_int32, copy->_int64);
      mulle_printf( "keyed: float=%.1f double=%.1f object=%d\n",
              copy->_float, copy->_double, copy->_object->_value);
      mulle_printf( "keyed: byteslen=%lu bytes=%d,%d,%d,%d,%d has=%d\n",
              (unsigned long) copy->_byteslen,
              copy->_bytes[0], copy->_bytes[1], copy->_bytes[2],
              copy->_bytes[3], copy->_bytes[4], (int) copy->_has);
   }

   return( 0);
}
