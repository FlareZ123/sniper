"""Exact sparse recognizer for all binary c=5 masks, radix L>=6.

Input is the 5L listed digit exponents, not a dense polynomial. The complete
Agent57 c=5 classification supplies both acceptance and rejection. No radix
product coefficients or polynomial arrays up to the degree are computed.

Python API: recognize_c5(radix, digits)
CLI: python recognize_binary_c5_agent57.py [input.json]
The JSON input is {"radix": 6, "digits": [...]}; omit the file to read stdin.
Only Python's standard library is needed.
"""

import json
import sys


def _invalid(reason):
    return {"status": "invalid", "reason": reason}


def _runs(digits):
    """Maximal inclusive intervals in an already sorted, distinct list."""
    runs = []
    start = end = digits[0]
    for exponent in digits[1:]:
        if exponent == end+1:
            end = exponent
        else:
            runs.append((start, end))
            start = end = exponent
    runs.append((start, end))
    return runs


def _power_exponent(value, radix):
    """Return h if value=radix**h with h>=2, otherwise None."""
    if value < radix*radix:
        return None
    h = 0
    while value % radix == 0:
        value //= radix
        h += 1
    return h if value == 1 and h >= 2 else None


def _accepted(kind, parameters, runs):
    return {
        "status": "accepted",
        "type": kind,
        "parameters": parameters,
        "globally_nondecreasing": True,
        "eventually_nondecreasing": True,
        "runs": [list(run) for run in runs],
        "basis": "complete binary c=5 classification for L>=6",
    }


def recognize_c5(radix, digits):
    """Classify an exact list of 5*radix distinct nonnegative exponents.

    Invalid input is distinguished from a valid mask rejected by the theorem.
    Input order is immaterial. Booleans and floating-point values are rejected
    as integer inputs. Arbitrarily large Python integer exponents are supported.
    """
    if type(radix) is not int or radix < 6:
        return _invalid("radix must be an integer at least 6")
    if not isinstance(digits, (list, tuple)):
        return _invalid("digits must be a list or tuple of exact integers")
    if len(digits) != 5*radix:
        return _invalid("digits must contain exactly 5*radix entries")
    if any(type(exponent) is not int or exponent < 0 for exponent in digits):
        return _invalid("every digit exponent must be a nonnegative exact integer")
    ordered = sorted(digits)
    if ordered[0] != 0:
        return _invalid("the minimum digit exponent must be zero")
    if any(left == right for left, right in zip(ordered, ordered[1:])):
        return _invalid("digit exponents must be distinct")
    L = radix
    runs = _runs(ordered)

    # If U>=0, binary p forces exactly five unit monomials with gaps >=L.
    # Their length-L blocks may touch; each maximal run then has length kL.
    if all((end-start+1) % L == 0 for start, end in runs):
        quotient_exponents = [
            start+j*L
            for start, end in runs
            for j in range((end-start+1)//L)
        ]
        assert len(quotient_exponents) == 5
        return _accepted(
            "five_disjoint_blocks",
            {"quotient_exponents": quotient_exponents}, runs,
        )

    if len(runs) == 4:
        # Two-negative family V_(h,r). Its four intervals are separated
        # for every L>=6 and h>=2, so no merging ambiguity is possible.
        e = runs[1][1]+1
        r = runs[2][1]-runs[2][0]+1
        if 1 <= r < L:
            expected = [
                (0, 2*L-1),
                (e-L+r, e-1),
                (e+2*L, e+2*L+r-1),
                (2*e, 2*e+2*L-1),
            ]
            if runs == expected:
                h = _power_exponent(e, L)
                if h is not None:
                    return _accepted(
                        "two_negative_V",
                        {"h": h, "r": r, "e": e}, runs,
                    )

        # One-negative W and W*: these occur only at e=L^2.
        e = L*L
        expected_w = [
            (0, 2*L-1),
            (e-1, e-1),
            (e+L, e+2*L-2),
            (2*e, 2*e+2*L-1),
        ]
        if runs == expected_w:
            return _accepted("one_negative_W", {"e": e}, runs)
        degree = 2*e+2*L-1
        expected_w_star = [
            (degree-end, degree-start)
            for start, end in reversed(expected_w)
        ]
        if runs == expected_w_star:
            return _accepted(
                "one_negative_W_star",
                {"e": e, "reflection_degree": degree}, runs,
            )

    return {
        "status": "rejected",
        "reason": "valid binary c=5 mask has none of the classified forms",
        "globally_nondecreasing": False,
        "eventually_nondecreasing": False,
        "runs": [list(run) for run in runs],
        "basis": "complete binary c=5 classification for L>=6",
    }


def main(argv=None):
    argv = sys.argv[1:] if argv is None else argv
    if len(argv) > 1:
        print("usage: python recognize_binary_c5_agent57.py [input.json]", file=sys.stderr)
        return 2
    try:
        if argv:
            with open(argv[0], encoding="utf-8") as source:
                request = json.load(source)
        else:
            request = json.load(sys.stdin)
        if not isinstance(request, dict):
            result = _invalid("JSON input must be an object with radix and digits")
        else:
            result = recognize_c5(request.get("radix"), request.get("digits"))
    except (OSError, ValueError, TypeError) as exc:
        result = _invalid(str(exc))
    json.dump(result, sys.stdout, indent=2)
    sys.stdout.write("\n")
    return 2 if result["status"] == "invalid" else 0


if __name__ == "__main__":
    raise SystemExit(main())
