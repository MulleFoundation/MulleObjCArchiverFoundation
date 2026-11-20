#import <MulleObjCArchiverFoundation/MulleObjCArchiverFoundation.h>


static void   check( NSString *name, NSData *data)
{
   id   obj;

   @try
   {
      obj = [NSUnarchiver unarchiveObjectWithData:data];
   }
   @catch( NSException *exception)
   {
      mulle_printf( "%s exception=%s\n", [name UTF8String],
                    [[exception reason] UTF8String]);
      return;
   }

   mulle_printf( "%s nil=%d\n", [name UTF8String], (int) (obj == nil));
}


int   main( int argc, const char *argv[])
{
   NSData   *valid;
   NSData   *truncated;

   @autoreleasepool
   {
      valid = [NSArchiver archivedDataWithRootObject:@"hello"];

      check( @"nil", nil);
      check( @"empty", [NSData data]);
      check( @"garbage", [NSData dataWithBytes:"garbagegarbagegarbage"
                                       length:21]);
      check( @"zerodata", [NSData dataWithBytes:"\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"
                                          length:32]);

      truncated = [valid subdataWithRange:NSMakeRange( 0, [valid length] / 2)];
      check( @"truncated", truncated);

      check( @"valid", valid);
   }

   return( 0);
}
