from src.kata.code import trim_end_of_line

# Input	Output
# ”abc"	"abc"
# "abc "	"abc"
# "abc\t"	"abc"
# " abc"	" abc” (does not remove beginning whitespace)
# “ab\r\n cd \r\n"	"ab\r\ncd\r\n” (removes whitespace at end of second line)
# “\r\n"	"\r\n”


# I want the code to return the identity for non end of line required
# I want the code to remove end of line white spaces
# I want the code NOT to remove beginning of line white spaces


def test_will_return_identity():
    test_case = "abc"
    assert trim_end_of_line(test_case) == test_case, (
        "expected 'trim_end_of_line' to return identity when given 'abc'"
    )
