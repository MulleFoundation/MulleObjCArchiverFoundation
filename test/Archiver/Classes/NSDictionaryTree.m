//
//  NSDictionaryTree.m
//  MulleObjCArchiverFoundation
//
//  Regression test for NSDictionary key/value decode order and for nested
//  dictionary trees with NSData leaves.
//
#import <MulleObjCArchiverFoundation/MulleObjCArchiverFoundation.h>

#include <stdio.h>


static int   check_dictionary( NSDictionary *dictionary)
{
   NSData        *archive;
   NSDictionary  *copy;

   archive = [NSArchiver archivedDataWithRootObject:dictionary];
   copy    = [NSUnarchiver unarchiveObjectWithData:archive];

   return( [dictionary isEqual:copy]);
}


int   main( int argc, char *argv[])
{
   NSDictionary   *flat;
   NSDictionary   *tree;
   NSData         *hello;
   NSData         *logo;
   NSNumber       *one;
   NSNumber       *two;
   NSNumber       *three;

   one   = [NSNumber numberWithInt:1];
   two   = [NSNumber numberWithInt:2];
   three = [NSNumber numberWithInt:3];

   flat = [NSDictionary dictionaryWithObjectsAndKeys:
                           one,   @"one",
                           two,   @"two",
                           three, @"three",
                           nil];

   hello = [NSData dataWithBytes:"hello" length:5];
   logo  = [NSData dataWithBytes:"png" length:3];

   tree = [NSDictionary dictionaryWithObjectsAndKeys:
               [NSDictionary dictionaryWithObject:hello
                                           forKey:@"fileContents"], @"hello.txt",
               [NSDictionary dictionaryWithObject:
                  [NSDictionary dictionaryWithObject:logo
                                              forKey:@"fileContents"]
                                           forKey:@"logo.png"], @"images",
               [NSDictionary dictionary], @"empty",
               nil];

   if( check_dictionary( flat))
      printf( "dictionary passed\n");
   else
      printf( "dictionary failed\n");

   if( check_dictionary( tree))
      printf( "dictionary tree passed\n");
   else
      printf( "dictionary tree failed\n");

   return( 0);
}