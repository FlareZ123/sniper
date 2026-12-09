"""Supplementary exact checks of the all-b balanced-arc coupling lemma."""
from star_last_center_agent45 import binary_words, walk


def pair_data(word):
    b = word.count("C")
    centers = [i for i, a in enumerate(word) if a == "C"]
    t, T = centers[-2:]
    k = word[:t].count("L")
    h, j = walk(word, "L", "C")
    B = sum(v-u for a, u, v in zip(word, h, j) if a == "L")
    B -= sum(u for a, u in zip(word, h) if a == "C")
    reverse, _ = walk(word, "C", "L")
    beta = [1 if i < t else 0 if i < T else -1 for i in range(len(word))]
    R = sum(v-u for v, u in zip(beta, reverse))
    a = word[:word.rfind("L")].count("C")
    own_sum = sum(v for s, v in zip(word, j) if s == "L")
    assert B+R == own_sum+k+2*b-1-a
    return k, B+R


if __name__ == "__main__":
    total = 0
    for b in range(3, 9):
        checked = 0
        maximum = -10**9
        bound = b*(b-1)//2+2
        for word in binary_words(b, b):
            k, value = pair_data(word)
            if k < b-1:
                continue
            assert value <= bound
            maximum = max(maximum, value)
            checked += 1
        assert maximum == bound
        assert pair_data("C"*(b-2)+"L"*b+"CC")[1] == bound
        print("PASS b =", b, "patterns =", checked, "maximum =", maximum)
        total += checked
    print("PASS total", total, "eligible balanced edge patterns")
