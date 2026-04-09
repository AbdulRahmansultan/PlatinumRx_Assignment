# ============================================================
# 01_Time_Converter.py
# Convert integer minutes into human-readable format
# ============================================================


def convert_minutes(total_minutes):
    """
    Convert an integer number of minutes into a human-readable string.

    Args:
        total_minutes (int): Total number of minutes to convert.

    Returns:
        str: Human-readable time string, e.g. "2 hrs 10 minutes"

    Examples:
        >>> convert_minutes(130)
        '2 hrs 10 minutes'
        >>> convert_minutes(110)
        '1 hr 50 minutes'
        >>> convert_minutes(60)
        '1 hr 0 minutes'
        >>> convert_minutes(45)
        '0 hrs 45 minutes'
    """
    if not isinstance(total_minutes, int) or total_minutes < 0:
        return "Invalid input. Please provide a non-negative integer."

    hours           = total_minutes // 60    # integer division
    remaining_mins  = total_minutes % 60     # remainder

    # Singular / plural for "hr" vs "hrs"
    hour_label = "hr" if hours == 1 else "hrs"

    return f"{hours} {hour_label} {remaining_mins} minutes"


# ─────────────────────────────────────────
# Test Cases
# ─────────────────────────────────────────
if __name__ == "__main__":
    test_cases = [130, 110, 60, 45, 0, 90, 200, 1440]

    print("=" * 40)
    print("  Minutes → Human Readable Converter")
    print("=" * 40)
    for mins in test_cases:
        result = convert_minutes(mins)
        print(f"  {mins:>5} minutes  →  {result}")
    print("=" * 40)

    # Interactive mode
    print("\nEnter a number of minutes to convert (or 'q' to quit):")
    while True:
        user_input = input("Minutes: ").strip()
        if user_input.lower() == 'q':
            print("Goodbye!")
            break
        try:
            mins = int(user_input)
            print(f"Result : {convert_minutes(mins)}\n")
        except ValueError:
            print("Please enter a valid integer.\n")
