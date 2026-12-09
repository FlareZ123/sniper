"""Independent exact ternary DFA and binary-run diagnostics."""
from functools import lru_cache
from itertools import product
from math import comb
from sandwich_wilf_agent42 import dfa, lead


def primitive(a, b, h):
    go = dfa(a, b, h)
    @lru_cache(None)
    def f(st, last):
        best, count = 0, 1
        for c, target in go(st):
            if c == last:
                continue
            n, ways = f(target, c)
            n += 1
            if n > best:
                best, count = n, ways
            elif n == best:
                count += ways
        return best, count
    return f((0, 0, 0), 3)


def run_count(word):
    return bool(word) + sum(x != y for x, y in zip(word, word[1:]))


def binary_diagnostic():
    """Exhaust independent arbitrary progress-symbol sequences, including switches."""
    checked = 0
    for r in range(6):
        for expected in product(range(2), repeat=r+1):
            switches = sum(a != b for a,b in zip(expected,expected[1:]))
            # Loop multiplicities 0..3, sufficient for all duplicate budgets <=2.
            counts = {}
            for loops in product(range(4), repeat=r+1):
                w = []
                for j,q in enumerate(loops):
                    w.extend([1-expected[j]]*q)
                    if j < r:
                        w.append(expected[j])
                R = run_count(w)
                t = len(w)-R
                assert R <= 2*r+1-switches
                if R == 2*r+1-switches and t <= 2:
                    counts[t] = counts.get(t,0)+1
            for t in range(3):
                assert counts.get(t,0) == comb(r+t,t), (r,expected,t,counts)
                checked += 1
    return checked


def main():
    checks = binary_diagnostic()
    count = 0
    for a in range(1,11):
        for b in range(1,11):
            for h in range(1,11):
                s = a+b
                want = ((4*s-3,comb(2*s-1,s-1)) if h==1 else
                        (4*s+6*h-10,lead(a,b,h)))
                assert primitive(a,b,h) == want, (a,b,h,primitive(a,b,h),want)
                count += 1
    print(f'PASS {checks} binary run-count cases and {count} primitive ternary exact DFA extrema')

if __name__ == '__main__':
    main()
