#!/usr/bin/env python3
"""Exact rank relaxation census and deterministic ordinary-Lean certificate generator.

Usage: python3 verify_weighted_three_star_agent120.py
       python3 verify_weighted_three_star_agent120.py --lean > /tmp/WeightedThreeStar120Certificate.lean
       lean /tmp/WeightedThreeStar120Certificate.lean
The emitted source contains only ordinary `decide` certificates and the core proofs;
no native_decide, axiom declarations, or sorry. No primality assumption is needed
for the modular checker because each inverse is individually verified.
"""
import argparse
from pathlib import Path

P = 100003
EXPECTED = [4, 25, 110, 455, 1710, 6552, 24552]


def coeff(s):
    n = 3**s
    m = n+1
    c = [0]*(s+1)
    b = 1
    for k in range(1, m+1):
        num = b*(m-k+1)
        assert num % k == 0
        b = num//k
        d = k-1
        if d and d%3 == 0:
            i = 0
            x = d
            while x%3 == 0:
                x //= 3
                i += 1
            c[i] += (2 if d%2 == 0 else 1)*b
    assert b == 1 and c[s] == 1
    return c


def desc(n, b):
    if n == 0:
        yield ()
    else:
        for a in range(b+1):
            for tail in desc(n-1, a):
                yield (a,)+tail


def candidates(s):
    for j in range(1, s//2+1):
        for ranks in desc(s-j, s//j):
            a = -1
            ds = []
            for r in ranks:
                a += r-1
                if a < 0:
                    break
                ds.append((3**a-1)//2)
            if len(ds) == s-j and a > 0:
                yield j, ranks, ds


def census():
    total = 0
    for s, expected in zip(range(3, 10), EXPECTED):
        c = coeff(s)
        cnt = 0
        for j, ranks, ds in candidates(s):
            cnt += 1
            gap = c[j]-sum(3**(i-j+1)*c[i]*d for i, d in zip(range(j+1,s+1), ds))
            assert gap != 0, (s, j, ranks)
            assert gap%P != 0, (s, j, ranks, 'modular collision')
        assert cnt == expected
        total += cnt
        print(s, cnt, 'exact collisions 0; modular collisions 0;', [x%P for x in c])
    assert total == 33408
    print('total', total)


def emit_row(s, step=256):
    m = 3**s+1
    b = 1
    c = [0]*(s+1)
    prev = 0
    before = f'(init {s})'
    lemmas = []
    for k in range(m):
        v = pow(k+1, -1, P)
        assert (k+1)*v%P == 1
        b = b*(m-k)*v%P
        if k>0 and k%3==0:
            i = 0
            x = k
            while x%3 == 0:
                i += 1
                x //= 3
            c[i] = (c[i]+(2 if k%2 == 0 else 1)*b)%P
        if (k+1)%step == 0 or k == m-1:
            cur = k+1
            after = f'({b}, {c}, true)'
            name = f'row_{s}_{cur}'
            print(f'theorem {name} : advance {s} {prev} {cur-prev} {before} = {after} := by decide')
            lemmas.append((name, prev, cur))
            prev = cur
            before = after
    assert c == [x%P for x in coeff(s)]
    print(f'theorem row_{s} : binomAcc {s} {m} = {before} := by')
    print('  unfold binomAcc')
    for name, prev, cur in lemmas[:-1]:
        print(f'  rw [show {m-prev} = {cur-prev}+{m-cur} by decide, advance_add, {name}]')
    print(f'  exact {lemmas[-1][0]}')
    print(f'theorem coeff_{s} : coeffMod {s} = {c} := by exact congrArg (fun x : State => x.2.1) row_{s}')
    print(f'theorem inv_{s} : inversesOK {s} = true := by exact congrArg (fun x : State => x.2.2) row_{s}')
    for j in range(1,s//2+1):
        print(f'theorem ranks_{s}_{j} : check {c} {j} {s-j} {j+1} 0 {s//j} 0 = true := by decide')
        print(f'''theorem finite_exact_{s}_{j} (b : Nat → Nat) (h0 : b 0 = 1)
    (hrec : ∀ i, i<3^{s}+1 → (i+1)*b (i+1)=(3^{s}+1-i)*b i)
    (rs : List Nat) (hlen : rs.length = {s-j}) (hdesc : BoundedDesc {s//j} rs)
    (w : Nat) (hrhs : rhsExact (exactAdvance {s} b 0 (3^{s}+1) (List.replicate {s+1} 0)) {j} {j+1} 0 rs 0 = some w) :
    (exactAdvance {s} b 0 (3^{s}+1) (List.replicate {s+1} 0))[{j}]! ≠ w := by
  have hc := coeff_sound {s} b h0 hrec inv_{s}
  rw [coeff_{s}] at hc
  apply exact_no_collision _ {s} {j} w rs hlen hdesc _ hrhs
  rw [← hc]
  exact ranks_{s}_{j}''')
        print(f'#print axioms finite_exact_{s}_{j}')


def emit_lean():
    print(Path(__file__).with_name('WeightedThreeStar120.lean').read_text())
    print('namespace WeightedThreeStar120')
    print('set_option maxRecDepth 100000')
    print('set_option maxHeartbeats 0')
    for s in range(3,10):
        emit_row(s)
    print('end WeightedThreeStar120')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--lean', action='store_true', help='emit the complete Lean source')
    args = parser.parse_args()
    if args.lean:
        emit_lean()
    else:
        census()
