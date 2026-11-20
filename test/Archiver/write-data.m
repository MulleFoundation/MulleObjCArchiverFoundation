#import <MulleObjCArchiverFoundation/MulleObjCArchiverFoundation.h>


int   main( int argc, const char *argv[])
{
   NSMutableData   *data;
   NSArchiver      *archiver;
   NSMutableData   *out;
   id              copy;

   @autoreleasepool
   {
      data     = [NSMutableData data];
      archiver = [[[NSArchiver alloc] initForWritingWithMutableData:data] autorelease];

      @try
      {
         [archiver encodeRootObject:@"hello"];
         out = [archiver archiverData];
      }
      @catch( NSException *exception)
      {
         mulle_printf( "exception: %s\n", [[exception reason] UTF8String]);
         return( 1);
      }

      mulle_printf( "same=%d len=%lu\n",
                    (int) (out == data),
                    (unsigned long) [out length]);

      copy = [NSUnarchiver unarchiveObjectWithData:out];
      mulle_printf( "copy=%s\n", [[copy description] UTF8String]);
   }

   return( 0);
}
