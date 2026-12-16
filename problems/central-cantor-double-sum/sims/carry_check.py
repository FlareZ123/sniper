#!/usr/bin/env python3
"""Independent exact enumeration of base-b cells hit by the digit attractor."""
def digits(b):
    return {0, *range(2, b+1), b+2}
def nxt(b, e, state):
    return frozenset(t for c in state for t in (0, 1)
                     if b*c + e - t in digits(b))
def check(b, nmax):
    A, B, C = map(frozenset, ((0,), (1,), (0, 1)))
    states = (A, B, C)
    observed = [[sum(nxt(b, e, s) == t for e in range(b)) for t in states]
                for s in states]
    assert observed == [[2, 1, b-3], [1, 2, 1], [1, 1, b-2]]
    assert all(not nxt(b, 4, nxt(b, 1, s)) for s in states)
    prefixes = {0}
    accepted = {0: A, 1: B}
    counts = []
    for n in range(nmax+1):
        exact = prefixes | {t+1 for t in prefixes}
        assert exact == accepted.keys(), (b, n, exact ^ accepted.keys())
        counts.append(len(exact))
        if n >= 2:
            assert counts[-1] == (b+1)*counts[-2] - (2*b-4)*counts[-3]
        if n == nmax:
            break
        prefixes = {b*t+d for t in prefixes for d in digits(b)}
        accepted = {b*t+e: ns for t,s in accepted.items() for e in range(b)
                    if (ns := nxt(b,e,s))}
    return counts
if __name__ == '__main__':
    for b in range(5, 13):
        counts = check(b, 5 if b <= 9 else 4)
        print(f'b={b}: exact cells = {counts}; PASS')
