// A quote-form `#include` path is used verbatim, so a Windows-style backslash
// separator is not an escape sequence. Each component of the path below starts
// with a backslash sequence that is malformed in a string literal: `\u` and `\U`
// without their hex digits, and `\x` without any hex digit.

//TEST:INTERPRET(filecheck=CHECK):

#include "include\utility\Upper\xtra.h"

// A path that reaches `#include` through a macro is used verbatim too.
#define BACKSLASH_INCLUDE_PATH "include\utility\Upper\xtra.h"
#include BACKSLASH_INCLUDE_PATH

void main()
{
    // CHECK: 42
    printf("%d\n", backslashIncludeValue());
}
