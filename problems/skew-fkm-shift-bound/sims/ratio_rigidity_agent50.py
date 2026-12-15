"""Exact exhaustive check of equality rigidity in the endpoint coefficient cone."""
from itertools import product, combinations


def coeffs(xs):
    out = [1]
    for x in xs:
        nxt = [0] * (len(out) + 1)
        for k, a in enumerate(out):
            nxt[k] += (x + 1) * a
            nxt[k + 1] += x * a
        out = nxt
    return out


def slack_by_subsets(C, xs, k):
    n = len(xs)
    E = coeffs(xs)
    lhs = (n - k) * C * E[k] - (k + 1) * (C + 1) * E[k + 1]
    rhs = 0
    for S_tuple in combinations(range(n), k):
        S = set(S_tuple)
        base = 1
        for i in S:
            base *= xs[i]
        if base == 0:
            continue
        for j in range(n):
            if j in S:
                continue
            term = base * (C - xs[j])
            for ell in range(n):
                if ell not in S and ell != j:
                    term *= xs[ell] + 1
            rhs += term
    assert lhs == rhs, (C, xs, k, lhs, rhs)
    return lhs


def check_word(C, xs, k):
    n = len(xs)
    assert 0 <= k < n and all(0 <= x <= C for x in xs)
    E = coeffs(xs)
    slack = slack_by_subsets(C, xs, k)
    predicted = sum(x > 0 for x in xs) < k or all(x == C for x in xs)
    assert (slack == 0) == predicted, (C, xs, k, slack, predicted)
    assert slack >= 0


def check_mixture(C, words, weights, k):
    n = len(words[0])
    totals = [0] * (n + 1)
    slacks = 0
    for xs, w in zip(words, weights):
        assert w > 0 and len(xs) == n and all(0 <= x <= C for x in xs)
        E = coeffs(xs)
        totals = [a + w*b for a, b in zip(totals, E)]
        slacks += w * slack_by_subsets(C, xs, k)
    total_slack = (n-k)*C*totals[k] - (k+1)*(C+1)*totals[k+1]
    assert total_slack == slacks and total_slack >= 0
    predicted = all(sum(x > 0 for x in xs) < k or all(x == C for x in xs)
                    for xs in words)
    assert (total_slack == 0) == predicted


def main():
    word_cases = 0
    for C in range(0, 5):
        for n in range(1, 7):
            for xs in product(range(C + 1), repeat=n):
                for k in range(n):
                    check_word(C, xs, k)
                    word_cases += 1

    mixture_cases = 0
    for C, n in ((1, 2), (2, 3)):
        words = list(product(range(C + 1), repeat=n))
        for i, left in enumerate(words):
            for right in words[i:]:
                for weights in ((1, 1), (1, 2), (2, 3)):
                    for k in range(n):
                        check_mixture(C, (left, right), weights, k)
                        mixture_cases += 1

    print(f"word equality rigidity: PASS ({word_cases} word/order cases)")
    print(f"positive-mixture equality rigidity: PASS ({mixture_cases} mixture/order cases)")
    print("exact subset slack identity: PASS")


if __name__ == "__main__":
    main()
