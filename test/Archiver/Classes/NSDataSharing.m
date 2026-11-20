//
//  NSDataSharing.m
//  MulleObjCArchiverFoundation
//
//  Verify opt-in zero-copy NSData unarchiving and that NSMutableData still
//  copies.
//
#import <MulleObjCArchiverFoundation/MulleObjCArchiverFoundation.h>

#include <stdint.h>
#include <stdio.h>


static int   in_range( uintptr_t value, uintptr_t start, uintptr_t end)
{
   return( value >= start && value < end);
}


int   main( int argc, char *argv[])
{
   NSData        *original;
   NSData        *archive;
   NSData        *copy;
   NSData        *mutable_archive;
   NSMutableData *mutable_original;
   NSMutableData *mutable_copy;
   NSUnarchiver  *unarchiver;
   uintptr_t     start;
   uintptr_t     end;

   original = [NSData dataWithBytes:"hello sharing" length:13];

   // sharing enabled
   archive = [[NSArchiver archivedDataWithRootObject:original] retain];
   start   = (uintptr_t) [archive bytes];
   end     = start + [archive length];

   unarchiver = [[NSUnarchiver alloc] initForReadingWithData:archive];
   [unarchiver mulleSetSharesDecodedData:YES];
   copy = [[unarchiver decodeObject] retain];
   [unarchiver release];
   [archive release];

   if( ! [original isEqual:copy])
      printf( "sharing content failed\n");
   else
      if( in_range( (uintptr_t) [copy bytes], start, end))
         printf( "sharing passed\n");
      else
         printf( "sharing failed\n");

   [copy release];

   // default is still a copy
   archive = [[NSArchiver archivedDataWithRootObject:original] retain];
   start   = (uintptr_t) [archive bytes];
   end     = start + [archive length];

   copy = [NSUnarchiver unarchiveObjectWithData:archive];
   if( ! [original isEqual:copy])
      printf( "copy content failed\n");
   else
      if( in_range( (uintptr_t) [copy bytes], start, end))
         printf( "copy failed\n");
      else
         printf( "copy passed\n");

   [archive release];

   // NSMutableData must always copy
   mutable_original = [NSMutableData dataWithBytes:"world" length:5];
   mutable_archive  = [[NSArchiver archivedDataWithRootObject:mutable_original] retain];
   start            = (uintptr_t) [mutable_archive bytes];
   end              = start + [mutable_archive length];

   unarchiver = [[NSUnarchiver alloc] initForReadingWithData:mutable_archive];
   [unarchiver mulleSetSharesDecodedData:YES];
   mutable_copy = [[unarchiver decodeObject] retain];
   [unarchiver release];

   if( ! [mutable_original isEqual:mutable_copy])
      printf( "mutable content failed\n");
   else
      if( in_range( (uintptr_t) [mutable_copy bytes], start, end))
         printf( "mutable copy failed\n");
      else
         printf( "mutable copy passed\n");

   [mutable_copy release];
   [mutable_archive release];

   return( 0);
}