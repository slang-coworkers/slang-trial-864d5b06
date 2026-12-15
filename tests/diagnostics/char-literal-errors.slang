// Diagnostic test for malformed character literals.
//
// Each line below contains a single bad character literal and asserts the
// exact diagnostic the lexer produces for it. Malformed escape sequences are
// diagnosed later, when the literal's value is decoded, so they live in
// char-literal-errors-escape.slang. See
// docs/language-reference/expressions-literal.md for the literal format.
//
//DIAGNOSTIC_TEST:SIMPLE(diag=CHECK):

void main()
{
    // An empty character literal has no character value.
    uint a = '';
    //CHECK: illegal character literal

    // A character literal must hold exactly one character.
    uint b = 'ab';
    //CHECK: illegal character literal

    // '\q' is not a known escape, so '\' and 'q' are lexed as two separate
    // characters, which is too many for a character literal.
    uint c = '\q';
    //CHECK: illegal character literal
}
