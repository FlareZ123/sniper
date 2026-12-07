"""Exact independent replay of the finite dual-profile obstruction (F_11, 88).
Only the integer certificate list is shared with the Lean replay.
Run from any directory: python excess88_agent94.py
"""
from ast import literal_eval
from pathlib import Path
from math import comb

SOURCE = Path(__file__).with_name('Excess88_94.lean').read_text()
CERTS = literal_eval(SOURCE.split('def certs : List Cert := ', 1)[1]
                     .split('\ndef covered', 1)[0].strip())
assert len(CERTS) == 26
assert all(0 <= i <= j < 8 and isinstance(k, int)
           for c in CERTS for i, j, k in c)

def budget_vectors(costs, budget):
    if not costs:
        yield ()
        return
    for n in range(budget // costs[0] + 1):
        for tail in budget_vectors(costs[1:], budget - n * costs[0]):
            yield (n,) + tail

def profiles(e):
    W, B = 96 + 11*e, 616 - 33*e
    for a in budget_vectors([6, 10, 12, 12, 10, 6], B-W):
        v = W - sum(i*n for i, n in enumerate(a, 1))
        if v < 0 or v % 7:
            continue
        F = v//7
        h = (133-sum(a)-F,) + a + (F,)
        D = sum(i*(8-i)*n for i, n in enumerate(h))
        if min(h) >= 0 and D <= B and (B-D) % 22 == 0:
            yield h

def transform_ok(h):
    assert h[0] > 0
    for c in range(1, 11):
        z = [(c*i)%11 for i in range(8)]
        r = (8*c)%11
        Z = sum(n*j for n, j in zip(h, z))
        if Z < 12*r or (Z-12*r)%11:
            return False
        if any(n and Z-j < 12*((c*(8-i))%11)
               for i, (n, j) in enumerate(zip(h, z))):
            return False
        T, rem = divmod(12*Z-133*r, 11)
        assert rem == 0
        # Derive the square moment directly, independently of the Lean formula.
        X = 11*sum(n*j*j for n, j in zip(h, z)) + Z*Z
        U, rem = divmod(X-133*r*r-22*r*T, 121)
        if rem or not (0 <= U-T <= 10*T) or (U-T)%2:
            return False
    return True

def compositions(n, limits):
    if not limits:
        if n == 0:
            yield ()
        return
    for a in range(min(n, limits[0])+1):
        for tail in compositions(n-a, limits[1:]):
            yield (a,) + tail

def line_types(h):
    return [b for b in compositions(12, h)
            if sum(i*x for i, x in enumerate(b)) % 11 == 8]

def Q(c, h):
    return sum(k*(comb(h[i], 2) if i == j else h[i]*h[j])
               for i, j, k in c)

def covered(h):
    lines = line_types(h)
    assert lines
    return any(Q(c,h) < 0 and all(Q(c,b) >= 0 for b in lines)
               for c in CERTS)

def main():
    results = []
    for e in (9,10,11):
        initial = list(profiles(e))
        passed = [h for h in initial if transform_ok(h)]
        residual = [h for h in passed if not covered(h)]
        results.append((len(initial),len(passed),residual))
        print(e, len(initial), len(passed), residual)
    assert results == [(631,70,[(100,2,0,1,0,10,0,20)]),
                       (85,0,[]),(6,0,[])]
    print('PASS: all high-excess profiles accounted for')

if __name__ == '__main__':
    main()
