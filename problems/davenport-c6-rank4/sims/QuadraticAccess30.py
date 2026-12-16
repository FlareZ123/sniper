#!/usr/bin/env python3
"""Exact all-odd-characteristic family-B accessibility mask certificate.
No external dependencies. All eliminations divide only by units of Z[1/2].
The single surviving non-affine branch is 3t^2-3t+1=0.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, permutations
from math import comb

TYPES = tuple(range(1, 12))
SAME_ROW = frozenset((1, 2, 3))
WORDS = tuple(sum(1 << g for g in range(12)
                  if ((g+4) & w).bit_count() % 2) for w in range(16))

def bits(mask):
    return tuple(i for i in range(12) if mask >> i & 1)

def good(E):
    return len(E) == 3 and (len({i//4 for i in E}) == 1 or
        (len({i//4 for i in E}) == 3 and ((E[0]^E[1]^E[2]) & 3) == 0))

def orbits(d):
    out = set()
    for E in combinations(TYPES, 3+d):
        e = sum(1 << i for i in E)
        ds = [w.bit_count() + 2*d*bool(w & 1) - 2*(w & e).bit_count()
              for w in WORDS]
        if min(ds) < 0 or any(z == 0 and w & 1 for z,w in zip(ds,WORDS)):
            continue
        out.add(tuple(sorted(e^w for z,w in zip(ds,WORDS) if z == 0)))
    data = []
    for oo in sorted(out):
        corrections = []
        for e in oo:
            assert not e & 1 and e.bit_count() == 3+d
            corrections.append(tuple(S for S in combinations(bits(e),d)
                if good(tuple(i for i in bits(e) if i not in S))))
        data.append(tuple(corrections))
    return tuple(data)

ORBS = {d: orbits(d) for d in (1,2)}
assert tuple(map(len, ORBS.values())) == (61,7)

PERMS = []
for rp in [(0,1,2),(0,2,1)]:
    for pp in permutations(range(1,4)):
        lp = (0,) + pp
        for b in range(4):
            tr = (0,b,b)
            PERMS.append(tuple(4*rp[r]+(lp[i]^tr[r])
                               for r in range(3) for i in range(4)))
assert len(set(PERMS)) == 48
GOOD = {frozenset(E) for E in combinations(range(12),3) if good(E)}
assert len(GOOD) == 28
for p in PERMS:
    assert p[0] == 0
    assert {sum(1 << p[i] for i in bits(w)) for w in WORDS} == set(WORDS)
    assert {frozenset(p[i] for i in E) for E in GOOD} == GOOD

def orbit(M):
    return {tuple(sorted(p[i] for i in M)) for p in PERMS}

def reps(k):
    seen = set()
    for M in combinations(TYPES,k):
        if M in seen:
            continue
        O = orbit(M)
        assert not seen.intersection(O)
        seen.update(O)
        yield M,O
    assert len(seen) == comb(11,k)

# Sparse polynomials in the x_i, monomials represented by sorted index tuples.
def add(*ps):
    out = Counter()
    for p in ps:
        out.update(p)
    return {m:F(c) for m,c in out.items() if c}

def scale(p,c):
    return {m:c*v for m,v in p.items() if c*v}

def mul(p,q):
    out = Counter()
    for m,c in p.items():
        for n,d in q.items():
            out[tuple(sorted(m+n))] += c*d
    return {m:F(c) for m,c in out.items() if c}

ONE = {():F(1)}
def var(i): return {(i,):F(1)}

def polynomial_key(p):
    # Deterministic order, no dependence on hash iteration.
    return tuple(sorted(p.items()))

def equations(M):
    missing = frozenset(M)
    eqs = [add(var(i),scale(ONE,-1)) for i in SAME_ROW if i not in missing]
    for d,oo in ORBS.items():
        for rr in oo:
            choices = []
            for S in rr:
                pp = [{tuple(c):F(1)} for c in S if not missing.intersection(c)]
                if pp:
                    choices.append(pp[0])
                    eqs.extend(add(p,scale(pp[0],-1)) for p in pp[1:])
            if len(choices) == len(rr):
                eqs.append(add(*choices,scale(ONE,-1)))
    return [dict(k) for k in sorted({polynomial_key(p) for p in eqs if p})]

def is_pow2(n):
    n = abs(n)
    return n > 0 and not n & (n-1)

def unit(c):
    return is_pow2(c.numerator) and is_pow2(c.denominator)

def substitute(p,sub):
    terms = []
    for mon,c in p.items():
        t = {():c}
        for i in mon:
            t = mul(t,sub.get(i,var(i)))
        terms.append(t)
    return add(*terms)

def eliminate(M):
    vs = tuple(i for i in TYPES if i not in M)
    E = equations(M)
    n = len(vs)
    A = [[p.get((i,),F(0)) for i in vs] + [-p.get((),F(0))]
         for p in E if max(map(len,p)) <= 1]
    piv = []
    r = 0
    for j in range(n):
        candidates = [i for i in range(r,len(A)) if A[i][j]]
        if not candidates:
            continue
        # All choices made in Q; the asserted unit is invertible in every odd field.
        i = min(candidates,key=lambda i:(not unit(A[i][j]),
                    abs(A[i][j].numerator),A[i][j].denominator,i))
        A[i],A[r] = A[r],A[i]
        c = A[r][j]
        assert unit(c), (M,'bad pivot',c)
        A[r] = [x/c for x in A[r]]
        for i in range(len(A)):
            if i != r and A[i][j]:
                c = A[i][j]
                A[i] = [x-c*y for x,y in zip(A[i],A[r])]
        piv.append(j)
        r += 1
    for row in A:
        if not any(row[:-1]) and row[-1]:
            assert unit(row[-1]), (M,'bad linear contradiction',row[-1])
            return 'linear',{},()
    free = [j for j in range(n) if j not in piv]
    sub = {vs[j]:add({():A[i][-1]},
                       *({(vs[k],):-A[i][k]} for k in free))
           for i,j in enumerate(piv)}
    rest0 = [substitute(f,sub) for f in E]
    rest = tuple(dict(k) for k in sorted({polynomial_key(p) for p in rest0 if p}))
    for p in rest:
        if len(p)==1 and () in p:
            assert unit(p[()]), (M,'bad constant contradiction',p)
            return 'constant',sub,rest
    if rest:
        assert M == (1,2,3,4,8), (M,'unexpected nonlinear branch',rest)
        target = {():F(1),(11,):F(-3),(11,11):F(3)}
        for p in rest:
            c = p.get((),F(0))
            assert unit(c) and p == scale(target,c), (M,p)
        return 'cube',sub,rest
    return 'affine',sub,rest

# Expected row-symmetric minimal pattern representatives with their sizes.
PATS = ((1,2,3,4,5),(1,4,5,6,7),(1,4,5,6,10),
        (1,4,5,10,11),(1,2,4,5,8,9),(1,2,4,5,8,10))
CUBE = (1,2,3,4,8)
EXPECTED_ORBIT_SIZES = (12,6,24,6,12,24)
assert tuple(len(orbit(M)) for M in PATS) == EXPECTED_ORBIT_SIZES
assert len(orbit(CUBE)) == 4

def main():
    allowed = {1:set(),2:set()}
    for k in range(4,12):
        counts = Counter()
        for M,O in reps(k):
            tag,sub,rest = eliminate(M)
            counts[tag] += len(O)
            if tag in ('affine','cube'):
                # A44's independent bad-shift theorem: at least one own-row type missing.
                if SAME_ROW.intersection(M):
                    allowed[1].update(O)
                    if tag == 'affine': allowed[2].update(O)
            if k == 5 and tag in ('affine','cube'):
                print('five-mask',M,'orbit',len(O),'tag',tag,'affine solution',sub,
                      'residual',rest)
        print('size',k,dict(counts))
    for cl in (1,2):
        mins = {M for M in allowed[cl]
                if not any(tuple(i for i in M if i != j) in allowed[cl] for j in M)}
        pats = PATS + ((CUBE,) if cl==1 else ())
        expected = set().union(*(orbit(M) for M in pats))
        assert mins == expected, (cl,mins^expected)
        assert all(any(set(m)<=set(M) for m in mins) for M in allowed[cl])
        print('p mod 3',cl,'inclusion-minimal counts',dict(Counter(map(len,mins))))
    # Below size 4, monotonicity embeds any alleged solution into a size-4 mask.
    print('PASS: all pivots and contradiction constants units in Z[1/2]; exact mask cover')

if __name__ == '__main__':
    main()
