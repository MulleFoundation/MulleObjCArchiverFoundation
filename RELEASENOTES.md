## 0.24.0




* document the shared class-level `globalClassNameSubstitutions` registry and the `+decodeClassName:asClassName:` / `+classNameDecodedForArchiveClassName:` accessors
* document `-mulleSetSharesDecodedData:`, `-mulleSharesDecodedData` and `-mulleArchiveData` for sharing decoded data



* Point mulle-sde references to https://mulle-sde.github.io/

feature: make NSUnarchiver return fully decoded objects and add class-level class name substitutions

* objects returned by `-decodeObject`, `-decodeObjectForKey:` and `decodeValueOfObjCType:@encode(id)` are now fully decoded and usable, so they can be queried from within `-initWithCoder:`/`-decodeWithCoder:`
* cyclic graphs and nested/self references now resolve via depth-first, on-demand completion; a back reference may briefly be only partially decoded (matching `NSUnarchiver`)
* class clusters are decoded on first reference instead of all being initialized and decoded up front
* new class methods `+decodeClassName:asClassName:` and `+classNameDecodedForArchiveClassName:` backed by a shared, thread-safe `globalClassNameSubstitutions` registry shared across all unarchiver subclasses
* new `-mulleSetSharesDecodedData:`, `-mulleSharesDecodedData` and `-mulleArchiveData` accessors
* fix encoding/decoding of union types and of `BOOL` in keyed archives


## 0.23.0











feature: improve CMake package integration for library consumers

* `add_subdirectory` consumers now inherit the source include directory and transitive dependency link libraries
* `find_package()` exports namespaced targets with a config file that resolves dependencies by name via `find_dependency()`
* force-link (whole-archive) requirement is propagated to consumers through an INTERFACE wrapper, so atinit/atexit constructors survive in static linking
* Windows executables embed a UTF-8 activeCodePage manifest so argv and the environment arrive as UTF-8
* rename dependency mulle-objc-list to mulle-objc-tools (clib.json and sourcetree config)


### 0.22.6



* fix signed seek offset so table offsets at end-of-buffer are read correctly with ``MULLE_BUFFER_SEEK_END``
* make blob hash/compare/describe callbacks const-correct and add matching describe cast

### 0.22.5

Various small improvements
