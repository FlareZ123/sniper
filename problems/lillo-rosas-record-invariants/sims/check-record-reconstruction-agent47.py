#!/usr/bin/env python3
"""Exact arithmetic diagnostics for Agent47's record reconstruction note.

Requires SymPy. Exhaustive bound concerns component order, not total
forest order. All polynomial factor exponents are exact; recursive private
factor removal proves the absence of arbitrary-multiplicity relations.
The continuous monotonicity and analytic attachment proofs are separate.
"""
from collections import defaultdict, deque
from math import factorial
from fractions import Fraction
import sympy as sp

t = sp.Symbol("t")
MAX = 12
fact = [factorial(i) for i in range(MAX+1)]
sizes, children, polys, ordinary, factors = [], [], [], [], []
tree_ids = {}
path_ids = {}

def mul(A, B):
    C = defaultdict(int)
    for (i,j),a in A.items():
        for (k,l),b in B.items():
            C[i+k,j+l] += a*b
    return {ij:c for ij,c in C.items() if c}

def forests(n, low=0):
    if n == 0:
        yield ()
        return
    for i in range(low, len(sizes)):
        if sizes[i] > n:
            break
        for tail in forests(n-sizes[i], i):
            yield (i,) + tail

def child_product(cs):
    F, den = {(0,0):1}, 1
    for c in cs:
        F = mul(F, polys[c])
        den *= fact[sizes[c]]
    return F, den

def calculate(cs, n):
    F, den = child_product(cs)
    scale = fact[n] // den
    assert scale*den == fact[n]
    Q = defaultdict(int)
    for (i,j),a in F.items():
        a *= scale
        assert a % (i+1) == 0
        b = a // (i+1)
        Q[0,j+1] += b
        Q[i+1,j] += a
        Q[i+1,j+1] -= b
    return {ij:c for ij,c in Q.items() if c}

def factor(P, n):
    arr = [P.get((0,j),0) for j in range(n,-1,-1)]
    assert sum(arr) == fact[n] and all(c >= 0 for c in arr) and arr[0] > 0
    p = sp.Poly.from_list(arr, t, domain=sp.ZZ)
    unit, f = sp.factor_list(p)
    prod = sp.Poly(unit, t)
    for g,e in f:
        prod *= g**e
    assert prod == p
    return arr, {tuple(map(int,g.all_coeffs())):e for g,e in f}

def verify_private_elimination():
    reverse = defaultdict(set)
    for i,d in enumerate(factors):
        for f in d:
            reverse[f].add(i)
    queue = deque(f for f,s in reverse.items() if len(s)==1)
    live = set(range(len(factors)))
    while queue:
        f = queue.popleft()
        if len(reverse[f]) != 1:
            continue
        i = next(iter(reverse[f]))
        live.remove(i)
        for g in factors[i]:
            reverse[g].remove(i)
            if len(reverse[g]) == 1:
                queue.append(g)
    assert not live, ("nonempty dependence core",len(live))

def depths(i,d=1):
    return [d]+[a for j in children[i] for a in depths(j,d+1)]

def subsizes(i):
    return [sizes[i]]+[a for j in children[i] for a in subsizes(j)]

def tree(cs):
    return tree_ids[tuple(sorted(cs))]

def stem(i,k):
    for _ in range(k):
        i=tree((i,))
    return i

expected=[1,1,2,4,9,20,48,115,286,719,1842,4766]
for n in range(1,MAX+1):
    fs=list(forests(n-1))
    assert len(fs)==expected[n-1]
    for cs in fs:
        Q=calculate(cs,n)
        arr,facd=factor(Q,n)
        i=len(sizes)
        sizes.append(n)
        children.append(cs)
        polys.append(Q)
        ordinary.append(arr)
        factors.append(facd)
        assert cs not in tree_ids
        tree_ids[cs]=i
    path_ids[n]=tree(()) if n==1 else tree((path_ids[n-1],))
    verify_private_elimination()
    print("order",n,"new types",len(fs),"total",len(sizes),"empty factor core",flush=True)

for i,n in enumerate(sizes):
    a=ordinary[i]
    E=Fraction(sum((n-j)*x for j,x in enumerate(a)),fact[n])
    assert E==sum((Fraction(1,d) for d in depths(i)),Fraction(0))
    if n>=2:
        c=Fraction(a[n-2],fact[n])
        assert c==sum((Fraction(1,n*(n-k)) for k in subsizes(i)[1:]),Fraction(0))

H=[Fraction(0)]
for j in range(1,60):
    H.append(H[-1]+Fraction(1,j))
count=0
for n in range(3,60):
    seen=set()
    for s in range(1,n-1):
        for m in range(1,(n-s)//2+1):
            l=n-s-m
            E=H[s+l]+H[s+m]-H[s]
            C=H[s-1]+2*H[n-1]-H[s+m-1]-H[s+l-1]
            assert (E,C) not in seen
            seen.add((E,C));count+=1
assert count==16675
for s in range(1,MAX-1):
    for l in range(1,MAX-s):
        n=s+l+1
        i=stem(tree((path_ids[1],path_ids[l])),s-1)
        P=sp.prod(t+j for j in range(s))*sp.prod(t+j for j in range(s+1,s+l))
        P*=((l+1)*t*t+2*s*t+s*(s+l))
        assert sp.Poly(P,t).all_coeffs()==ordinary[i],(s,l)

# Check general side-forest attachment formula (4) independently
# against recursive exact polynomials, with all side forests up to 4.
attachment_count=0
for m in range(5):
    for cs in forests(m):
        F,den=child_product(cs)
        for s in range(1,4):
            for l in range(1,5):
                n=s+l+m
                i=stem(tree(cs+(path_ids[l],)),s-1)
                P=0
                for (j,k),a in F.items():
                    P+=sp.Rational(a*fact[n],den*fact[s+j+l])*sp.rf(s,j)*sp.rf(s+j+t,l)*t**k
                P*=sp.rf(t,s)
                assert sp.Poly(sp.expand(P),t).all_coeffs()==ordinary[i],(cs,s,l)
                attachment_count+=1
print("PASS",len(sizes),"tree types; two-leaf signatures",count,
      "long-path formula comparisons",attachment_count,flush=True)
