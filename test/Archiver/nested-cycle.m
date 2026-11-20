#import <MulleObjCArchiverFoundation/MulleObjCArchiverFoundation.h>
#include <stdio.h>


int   main( int argc, const char *argv[])
{
   NSMutableDictionary   *dictionary;
   NSMutableDictionary   *copy;
   NSData                *data;

   @autoreleasepool
   {
      // a collection that references itself
      dictionary = [NSMutableDictionary dictionary];
      [dictionary setObject:dictionary
                     forKey:@"me"];

      data = [NSArchiver archivedDataWithRootObject:dictionary];
      copy = [NSUnarchiver unarchiveObjectWithData:data];

      mulle_printf( "cycle: count=%lu selfref=%d\n",
              (unsigned long) [copy count],
              (int) ([copy objectForKey:@"me"] == copy));

      // break the retain cycles so the objects can be freed
      [dictionary removeObjectForKey:@"me"];
      [copy removeObjectForKey:@"me"];
   }

   return( 0);
}
