// Diagnostic test for malformed escape sequences in character literals.
//
// These are diagnosed when the literal's value is decoded during parsing (by
// getCharLiteralValue), not during lexing. As with
// char-literal-errors-value.slang, such a diagnostic is suppressed once the
// file already contains lexer-phase errors, so these escapes are kept apart
// from the cases in char-literal-errors.slang.
//
// See docs/language-reference/expressions-literal.md for the literal format.
//
//DIAGNOSTIC_TEST:SIMPLE(diag=CHECK):

void main()
{
    // A '\u' escape requires exactly 4 hex digits.
    uint a = '\u12';
    //CHECK: \u must be followed by 4 hex digits

    // A '\U' escape requires exactly 8 hex digits.
    uint b = '\U1234';
    //CHECK: \U must be followed by 8 hex digits

    // A '\x' escape requires at least one hex digit.
    uint c = '\x';
    //CHECK: invalid string escape: '\x'

    // The braced forms require at least one hex digit between the braces.
    uint d = '\x{}';
    //CHECK: invalid string escape: '\x{}'

    uint e = '\u{}';
    //CHECK: invalid string escape: '\u{}'

    // A braced escape must be terminated with a closing brace.
    uint f = '\u{12';
    //CHECK: invalid string escape: '\u{12'
}
