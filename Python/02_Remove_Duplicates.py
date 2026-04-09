# ============================================================
# 02_Remove_Duplicates.py
# Remove duplicate characters from a string using a loop
# ============================================================


def remove_duplicates(input_string):
    """
    Remove duplicate characters from a string while preserving
    the order of first appearance. Uses a loop (no sets/built-ins
    for deduplication) as required by the assignment.

    Args:
        input_string (str): The input string to process.

    Returns:
        str: A new string with duplicate characters removed.

    Examples:
        >>> remove_duplicates("programming")
        'progamin'
        >>> remove_duplicates("hello world")
        'helo wrd'
        >>> remove_duplicates("aabbcc")
        'abc'
    """
    result = ""  # Start with an empty result string

    for char in input_string:           # Loop through every character
        if char not in result:          # Check: is it already in result?
            result = result + char      # Not seen yet → add it
        # else: already seen → skip (do nothing)

    return result


# ─────────────────────────────────────────
# Test Cases
# ─────────────────────────────────────────
if __name__ == "__main__":
    test_cases = [
        "programming",
        "hello world",
        "aabbcc",
        "data analyst",
        "PlatinumRx",
        "abcabc",
        "",               # Edge case: empty string
        "aaaaaaa",        # Edge case: all same characters
        "abcdefg",        # Edge case: no duplicates
    ]

    print("=" * 50)
    print("  Remove Duplicate Characters (using loop)")
    print("=" * 50)
    for s in test_cases:
        result = remove_duplicates(s)
        print(f"  Input : '{s}'")
        print(f"  Output: '{result}'")
        print("-" * 50)

    # Interactive mode
    print("\nEnter a string to remove duplicates (or 'q' to quit):")
    while True:
        user_input = input("String: ").strip()
        if user_input.lower() == 'q':
            print("Goodbye!")
            break
        print(f"Result: '{remove_duplicates(user_input)}'\n")
