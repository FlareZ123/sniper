"""Independent F=11 certificate checker: full-lattice HNF and direct quotient bounds.
Uses the published A95 table11.txt, SymPy >=1.10 (exact integer arithmetic).
"""
from itertools import combinations
from math import gcd
from pathlib import Path
from collections import Counter
from sympy import Matrix, symbols, expand, Poly
from sympy.matrices.normalforms import hermite_normal_form

F = 11
rows = {}
for line in Path(__file__).with_name('table11.txt').read_text().splitlines():
    if not line or line.startswith('#'):
        continue
    small, d, coeff = line.split(';')
    s = frozenset() if small == '-' else frozenset(map(int,small.split(',')))
    assert s not in rows
    rows[s] = int(d), tuple(map(int,coeff.split(',')))

# Generate every closed subset by recursively adjoining a least missing member.
# This differs from a bitmask filter over the 1024 subsets.
def closure(s):
    s = set(s)
    while True:
        t = s | {x+y for x in s for y in s if x+y <= F}
        if F in t: return None
        if s == t: return frozenset(s)
        s = t
seen = set()
def gen(s):
    if s in seen: return
    seen.add(s)
    for i in range(1,F):
        if i not in s:
            t = closure(s | {i})
            if t is not None: gen(t)
gen(frozenset())
assert set(rows) == seen

specials = {frozenset(s) for s in [(5,7,8,10),(5,7,9,10),(6,8,9)]}
nontrivial_cubic = set()
counts = Counter()
for s, (d,c) in rows.items():
    # Full coefficient lattice, rather than projected gcd-of-minors.
    C = Matrix(d,d,lambda i,j: -c[i] if j == d-1 else int(i == j+1))
    p = [Matrix([1]+[0]*(d-1))]
    for n in range(1,F+d+1):
        p.append(C*p[-1])
    H = hermite_normal_form(Matrix.hstack(*(p[n] for n in sorted(s|{0}|set(range(F+1,F+d+1))))))
    assert H.shape == (d,d) and H.det() != 0
    B = H.inv()*C*H
    X = Matrix.eye(d)
    # Direct matrix integrality, not just a membership test on power columns.
    for n in range(F+d+1):
        actual = all(x.q == 1 for x in X)
        expected = n == 0 or n in s or n>F
        assert actual == expected, (s,n,B,X)
        X *= B
    # Lower bound from all quotients, every gap and preceding run.
    lower = 2
    for g in range(1,F+1):
        if g in s: continue
        earlier = sorted(x for x in s if x<g)
        h = gcd(*earlier) if earlier else 0
        if h and g % h == 0:
            lower = max(lower,3) # quotient by h; CG III Thm 7.2
        for q in range(1,g+1):
            if g%q: continue
            k=1
            while g-k*q==0 or g-k*q in s:
                k+=1
            lower=max(lower,k)
    if d>lower:
        assert d == 4 and lower == 3
        nontrivial_cubic.add(s)
        assert s in specials
    else:
        assert d == lower
    counts[d]+=1
assert nontrivial_cubic == specials

# Independent symbolic recurrence with SymPy over ZZ[a,b,c].
a,b,c=symbols('a b c')
C=Matrix([[0,0,-a],[1,0,-b],[0,1,-c]])
p=[Matrix([1,0,0])]
for n in range(1,14):p.append((C*p[-1]).applyfunc(expand))
v=[M[1:,:] for M in p]
assert (v[11]+a*a*v[5]-(b*b-a*c)*v[7]-(b*c-2*a)*v[8]+c*v[10]).applyfunc(expand)==Matrix.zeros(2,1)
assert (v[11]-a*a*v[5]-(2*a*c-b*b)*v[7]-(c*c-2*b)*v[9]).applyfunc(expand)==Matrix.zeros(2,1)
D=lambda m,n:expand(Matrix.hstack(v[m],v[n]).det())
assert D(6,8)==expand((a-b*c)*(2*a*a*b+3*a*a*c*c-4*a*b*b*c+b**4))
terms=0
for n in [6,8]:
    for (i,j,k),coeff in Poly(D(n,11),a,b,c).terms():
        assert i+2*j+k-5>=1 and i+j-3>=0 and 2*i+4*j+k-9>=1
        terms+=1
print('all semigroups:',len(seen),'dimension counts:',dict(sorted(counts.items())))
print('all witness matrices verified through F+d with full-rank HNF; three necessary cubic exceptions; cross determinant monomials:',terms)
