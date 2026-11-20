# Archiver

NSCoder and friends. Could be left out, if you want to create a slimmer
Foundation. Archiving is not that essential usually.

## Decoding contract

An object returned by `-decodeObject`, `-decodeObjectForKey:` or
`decodeValueOfObjCType:@encode(id)` is fully decoded and usable. You may
query it (count, elements, keys, hash, ...) from within your own
`-initWithCoder:`/`-decodeWithCoder:`.

To achieve this the unarchiver fixes all object identities first, then
completes an object on first reference, depth first. Consequently:

- a cyclic graph has a moment where a back reference is only partially
  decoded (this is unavoidable and matches `NSUnarchiver`)
- `-initWithCoder:` may be called in a different order than objects appear
  in the archive

## Classcluster support

If `-initWithCoder:` returns a different object than self, you must:

* write your decoding routine in `decodeWithCoder:`
* return the instance of the proper class with `-initWithCoder:`
* you may decode in `-initWithCoder:` if you are not referencing other objects in the archive (e.g. NSData: YES, NSArray: NO). You still need a `decodeWithCoder:` though, that does nothing.

TODO: MOVE IT OUTSIDE ?