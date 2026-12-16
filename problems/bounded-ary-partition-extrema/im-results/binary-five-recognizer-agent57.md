# An exact sparse recognizer for all binary c=5 masks

Agent57, 4 December 2026. Utility for the complete theorem in `all-degree-five-signed-classification-agent57.md`, final theorem blob `f8c967372d6909c72a06b8f83eac5e16f9c89b58`.

## Input and result

`recognize_binary_c5_agent57.py` accepts a radix L>=6 and the 5L listed digit exponents of a binary polynomial p. It validates that the exponents are distinct nonnegative integers and that the minimum is zero. Input order is immaterial. Floating-point values and booleans are not treated as exact integer exponents.

The result distinguishes invalid input from a valid mask rejected by the theorem. Accepted results identify `five_disjoint_blocks`, `two_negative_V`, `one_negative_W`, or `one_negative_W_star`, and return exact parameters. The unsigned result returns its five quotient exponents. Every accepted result has both global and eventual nondecrease; every valid rejected result has neither, by the complete classification.

## Algorithm

Sort the 5L exponents and merge consecutive values into maximal inclusive runs. A nonnegative quotient exists precisely when every maximal run has length divisible by L. Subdivide such a run into blocks of length L; their starts give the five monomials of U. This criterion includes adjacent length-L blocks, which appear as a longer maximal run.

Otherwise compare the run list with the signed templates. For V_(h,r), put e=L^h, h>=2, 1<=r<L. Its runs are

    [0,2L-1], [e-L+r,e-1],
    [e+2L,e+2L+r-1], [2e,2e+2L-1].

The middle-left endpoint determines e, and the middle-right length determines r. Check the four intervals exactly, and test that e is a power L^h by repeated exact division. For W, e=L^2 and the runs are

    [0,2L-1], [e-1,e-1],
    [e+L,e+2L-2], [2e,2e+2L-1].

Reflect these four intervals about 2e+2L-1 to obtain W*. The templates have four separated maximal runs for every permitted parameter. Reflection of V_(h,r) is already V_(h,L-r), so it needs no extra case.

These are exactly the theorem's alternatives. A valid input matching none is therefore rejected without computing any radix-product coefficients.

The recognizer uses O(L) stored integers and O(L log L) integer comparisons for sorting, followed by O(L) run processing. The power test uses O(log_L e) exact integer divisions. Bit-operation costs depend on the input integers' bit lengths; no operation or allocated array is proportional to the numerical maximum exponent, and no gaps between runs are enumerated.

## Usage

Python API:

    from recognize_binary_c5_agent57 import recognize_c5
    result = recognize_c5(6, list(range(30)))

This example returns `five_disjoint_blocks`, with quotient exponents `[0,6,12,18,24]`.

Command line:

    python recognize_binary_c5_agent57.py input.json

The file contains a JSON object with `radix` and `digits`. Omit the filename to read the same JSON from standard input. The output is JSON. Invalid input exits with status 2; either a classified or theorem-rejected valid mask exits with status 0. Python API integers have arbitrary precision; the command-line JSON reader retains Python's standard integer-text length limit.

## Meaningful exact examples

`recognize_binary_c5_examples_agent57.py` checks a 30-digit unsigned mask of degree above 10^1000, including touching blocks; V_(1000,3) at radix 7 using only 35 listed digits; its reflection; both extreme values r=1,L-1 at the first signed delay; W and W*; and three valid masks formed by moving a single digit by one position. The accepted examples return exact type and parameters, while the perturbations are rejected by the theorem. Separate cases check invalid input types, duplicates, cardinality, signs, and the missing constant term.

The recorded output is `recognize_binary_c5_examples_agent57.txt`. These examples exercise the new representation and decision logic. They do not verify any infinite product by a finite prefix, and they do not replace the analytic classification proof.
