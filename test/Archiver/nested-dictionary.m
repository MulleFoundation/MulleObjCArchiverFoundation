#import <MulleObjCArchiverFoundation/MulleObjCArchiverFoundation.h>
#include <stdio.h>


@interface Holder : NSObject < NSCoding>
{
   NSDictionary        *_dictionary;
   NSMutableDictionary *_mutableDictionary;
   NSArray             *_array;
}

- (NSDictionary *) dictionary;
- (NSMutableDictionary *) mutableDictionary;
- (NSArray *) array;

@end


@implementation Holder

- (void) dealloc
{
   [_dictionary release];
   [_mutableDictionary release];
   [_array release];
   [super dealloc];
}


- (NSDictionary *) dictionary
{
   return( _dictionary);
}


- (NSMutableDictionary *) mutableDictionary
{
   return( _mutableDictionary);
}


- (NSArray *) array
{
   return( _array);
}


- (void) encodeWithCoder:(NSCoder *) coder
{
   NSMutableDictionary   *mutableDictionary;

   mutableDictionary = [NSMutableDictionary dictionary];
   [mutableDictionary setObject:@"Jane"
                         forKey:@"name"];

   [coder encodeObject:[NSDictionary dictionaryWithObject:@"John"
                                                   forKey:@"name"]];
   [coder encodeObject:mutableDictionary];
   [coder encodeObject:[NSArray arrayWithObject:@"Joe"]];
}


static void   print_dictionary( char *tag, NSDictionary *dictionary);

static void   print_array( char *tag, NSArray *array);


- (id) initWithCoder:(NSCoder *) decoder
{
   self               = [self init];
   _dictionary        = [[decoder decodeObject] retain];
   _mutableDictionary = [[decoder decodeObject] retain];
   _array             = [[decoder decodeObject] retain];

   // state of the objects as seen *during* decoding (as in the bug report)
   print_dictionary( "decode-time dict", _dictionary);
   print_dictionary( "decode-time mutable", _mutableDictionary);
   print_array( "decode-time array", _array);
   return( self);
}

@end


static void   print_dictionary( char *tag, NSDictionary *dictionary)
{
   id   value;

   value = dictionary ? [dictionary objectForKey:@"name"] : nil;
   mulle_printf( "%s: count=%lu name=%s\n",
           tag,
           (unsigned long) (dictionary ? [dictionary count] : (NSUInteger) -1),
           value ? [(NSString *) value UTF8String] : "(nil)");
}


static void   print_array( char *tag, NSArray *array)
{
   id   value;

   value = array ? [array objectAtIndex:0] : nil;
   mulle_printf( "%s: count=%lu first=%s\n",
           tag,
           (unsigned long) (array ? [array count] : (NSUInteger) -1),
           value ? [(NSString *) value UTF8String] : "(nil)");
}


int   main( int argc, const char *argv[])
{
   Holder       *holder;
   Holder       *holder2;
   NSDictionary *dictionary;
   NSArray      *array;
   NSData       *data;

   @autoreleasepool
   {
      // objects encoded from within another object's -encodeWithCoder: (nested)
      holder  = [[Holder new] autorelease];
      data    = [NSArchiver archivedDataWithRootObject:holder];
      holder2 = [NSUnarchiver unarchiveObjectWithData:data];

      print_dictionary( "nested dict", [holder2 dictionary]);
      print_dictionary( "nested mutable", [holder2 mutableDictionary]);
      print_array( "nested array", [holder2 array]);

      // same objects as the root object (control)
      dictionary = [NSDictionary dictionaryWithObject:@"John"
                                               forKey:@"name"];
      data       = [NSArchiver archivedDataWithRootObject:dictionary];
      dictionary = [NSUnarchiver unarchiveObjectWithData:data];
      print_dictionary( "root dict", dictionary);

      array = [NSArray arrayWithObject:@"Joe"];
      data  = [NSArchiver archivedDataWithRootObject:array];
      array = [NSUnarchiver unarchiveObjectWithData:data];
      print_array( "root array", array);
   }

   return( 0);
}
