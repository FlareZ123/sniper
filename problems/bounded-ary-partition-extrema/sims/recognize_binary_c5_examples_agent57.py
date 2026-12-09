"""Small exact examples for the sparse c=5 recognizer; no coefficient scans."""

from recognize_binary_c5_agent57 import recognize_c5


def support(runs):
    # Each run in these examples has length at most 5L. This iterates over
    # the listed digits only, never over the gaps between runs.
    return [exponent for start, end in runs for exponent in range(start, end+1)]


def v_support(L, h, r):
    e = L**h
    return support([(0, 2*L-1), (e-L+r, e-1),
                    (e+2*L, e+2*L+r-1), (2*e, 2*e+2*L-1)])


def main():
    checks = 0

    L = 6
    starts = [0, L, 10**120+17, 10**120+17+L, 10**1000+3]
    digits = [start+j for start in starts for j in range(L)]
    answer = recognize_c5(L, list(reversed(digits)))
    assert answer["type"] == "five_disjoint_blocks"
    assert answer["parameters"]["quotient_exponents"] == starts
    checks += 1
    print("Unsigned: degree above 10^1000, 30 listed digits, touching blocks merged into three runs: accepted.")

    changed = list(digits)
    changed[-1] += 1
    assert recognize_c5(L, changed)["status"] == "rejected"
    checks += 1
    print("Unsigned one-position perturbation (last digit moved by +1): rejected by the classification.")

    L, h, r = 7, 1000, 3
    digits = v_support(L, h, r)
    answer = recognize_c5(L, digits)
    assert answer["type"] == "two_negative_V"
    assert answer["parameters"] == {"h": h, "r": r, "e": L**h}
    checks += 1
    print("Signed V: L=7, h=1000, r=3, 35 listed digits: accepted with exact parameters.")

    degree = max(digits)
    answer = recognize_c5(L, [degree-exponent for exponent in digits])
    assert answer["type"] == "two_negative_V"
    assert answer["parameters"]["r"] == L-r
    checks += 1
    print("Reflection of that huge V: accepted as V_(1000,4).")

    changed = list(digits)
    old = L**h+2*L+r-1
    changed[changed.index(old)] = old+1
    assert recognize_c5(L, changed)["status"] == "rejected"
    checks += 1
    print("Huge V one-position perturbation (upper central endpoint moved by +1): rejected.")

    for r in (1, 5):
        answer = recognize_c5(6, v_support(6, 2, r))
        assert answer["type"] == "two_negative_V"
        assert answer["parameters"]["r"] == r
        checks += 1

    L, e = 6, 36
    digits = support([(0, 11), (e-1, e-1), (e+L, e+2*L-2),
                      (2*e, 2*e+2*L-1)])
    assert recognize_c5(L, digits)["type"] == "one_negative_W"
    degree = max(digits)
    assert recognize_c5(L, [degree-exponent for exponent in digits])["type"] == "one_negative_W_star"
    checks += 2
    changed = list(digits)
    changed[changed.index(e-1)] = e-2
    assert recognize_c5(L, changed)["status"] == "rejected"
    checks += 1
    print("W and W*: accepted separately; moving W's singleton by -1 is rejected.")

    invalid_cases = [
        (5, list(range(25))),
        (True, list(range(30))),
        (6, list(range(29))),
        (6, list(range(29))+[28]),
        (6, list(range(1, 31))),
        (6, [-1]+list(range(29))),
        (6, [0.0]+list(range(1, 30))),
        (6, [False]+list(range(1, 30))),
    ]
    for radix, exponents in invalid_cases:
        assert recognize_c5(radix, exponents)["status"] == "invalid"
        checks += 1
    print("Invalid radix, count, duplicate, missing zero, negative, float, and boolean inputs: rejected as invalid.")
    print(f"PASS: {checks} exact examples; no dense expansion or coefficient-prefix computation.")


if __name__ == "__main__":
    main()
