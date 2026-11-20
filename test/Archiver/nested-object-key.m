#import <MulleObjCArchiverFoundation/MulleObjCArchiverFoundation.h>
#include <stdio.h>


// a key object whose -hash/-isEqual: depend on its (decoded) ivars
@interface Key : NSObject < NSCoding>
{
   NSString   *_name;
}
+ (instancetype) keyWithName:(NSString *) name;
- (NSString *) name;
@end


@implementation Key

+ (instancetype) keyWithName:(NSString *) name
{
   Key   *key;

   key        = [[[self alloc] init] autorelease];
   key->_name = [name copy];
   return( key);
}


- (void) dealloc
{
   [_name release];
   [super dealloc];
}


- (NSString *) name
{
   return( _name);
}


- (void) encodeWithCoder:(NSCoder *) coder
{
   [coder encodeObject:_name];
}


- (id) initWithCoder:(NSCoder *) decoder
{
   self   = [self init];
   _name  = [[decoder decodeObject] retain];
   return( self);
}


- (id) immutableCopy
{
   return( [self retain]);
}


- (id) copyWithZone:(NSZone *) zone
{
   MULLE_C_UNUSED( zone);
   return( [self retain]);
}


- (NSUInteger) hash
{
   return( [_name hash]);
}


- (BOOL) isEqual:(id) other
{
   if( ! [other isKindOfClass:[Key class]])
      return( NO);
   return( [_name isEqual:[(Key *) other name]]);
}

@end


@interface Holder : NSObject < NSCoding>
{
   id   _value;
   id   _found;
}
- (id) value;
- (id) found;
@end


@implementation Holder

- (void) dealloc
{
   [_found release];
   [_value release];
   [super dealloc];
}


- (id) value
{
   return( _value);
}


- (id) found
{
   return( _found);
}


- (void) encodeWithCoder:(NSCoder *) coder
{
   [coder encodeObject:@{ [Key keyWithName:@"k"]: @"v" }];
}


- (id) initWithCoder:(NSCoder *) decoder
{
   self   = [self init];
   _value = [[decoder decodeObject] retain];

   // hash the key while we are still decoding
   _found = [[_value objectForKey:[Key keyWithName:@"k"]] retain];
   return( self);
}

@end


int   main( int argc, const char *argv[])
{
   Holder   *holder;
   NSData   *data;

   @autoreleasepool
   {
      data   = [NSArchiver archivedDataWithRootObject:[[Holder new] autorelease]];
      holder = [NSUnarchiver unarchiveObjectWithData:data];

      mulle_printf( "objectkey: count=%lu found=%s\n",
              (unsigned long) [[holder value] count],
              [holder found] ? [[holder found] UTF8String] : "(nil)");
   }

   return( 0);
}
