"""Exact Laurent-monomial diagnostics for Agent22's marked-path comparison.
No external libraries. Finite tests supplement, not replace, the proof.
"""
from collections import Counter, defaultdict
from itertools import combinations, product

# Steps are (endpoint, Laurent q exponent). Keep both diagonal routes.
def U(a): return [(a,a),(a-1,2*a-1)]
def V(a): return [(a,a),(a+1,0)]
def compose(f,g):
    return lambda a:[(c,p+z) for b,p in f(a) for c,z in g(b)]
T=compose(U,V)
UT=compose(U,T)
TV=compose(T,V)

def add_compound(f,A):
    out=defaultdict(Counter)
    for i,a in enumerate(A):
        for c,h in f(a):
            if c==a: out[A][h]+=1; continue
            if c in A: continue
            C=list(A); C[i]=c
            inv=sum(C[x]>C[y] for x in range(len(C)) for y in range(x+1,len(C)))
            out[tuple(sorted(C))][h]+=(-1)**inv
    return out

def mul_add(f,g,A):
    out=defaultdict(Counter)
    for C,p in add_compound(f,A).items():
        for D,z in add_compound(g,C).items():
            for i,a in p.items():
                for j,b in z.items(): out[D][i+j]+=a*b
    return out

def all_nonneg(M): return all(x>=0 for p in M.values() for x in p.values())

def add_to(A,B):
    for C,p in B.items(): A[C].update(p)

def equal(A,B):
    for C in A.keys()|B.keys():
        p,z=A.get(C,{}),B.get(C,{})
        if any(p.get(i,0)!=z.get(i,0) for i in p.keys()|z.keys()): return False
    return True

def qmul_r(M):
    A=defaultdict(Counter)
    for C,p in M.items():
        for h,x in p.items(): A[C][h+1]+=x; A[C][h]-=x
    return A

def subtract(A,B):
    C=defaultdict(Counter); add_to(C,A)
    for D,p in B.items(): C[D].subtract(p)
    return C

def mul_by_add(P,f):
    out=defaultdict(Counter)
    for C,p in P.items():
        for D,z in add_compound(f,C).items():
            for i,a in p.items():
                for j,b in z.items(): out[D][i+j]+=a*b
    return out

def strictly_increasing(x):return all(a<b for a,b in zip(x,x[1:]))

def E(j,A):
    # Positive Cauchy-Binet formula for [t^j] C_m(I+t UV).
    out=defaultdict(Counter)
    for I in combinations(range(len(A)),j):
        for P in product(*(U(A[i]) for i in I)):
            if not strictly_increasing([a for a,_ in P]):continue
            for Q in product(*(V(a) for a,_ in P)):
                C=list(A)
                for i,(c,_) in zip(I,Q): C[i]=c
                if not strictly_increasing(C): continue
                out[tuple(C)][sum(h for _,h in P)+sum(h for _,h in Q)]+=1
    return out

ncomm=ne=0
for m in range(1,5):
    for A in combinations(range(-1,5),m):
        TU,UTa=mul_add(T,U,A),mul_add(U,T,A)
        VT,TVa=mul_add(V,T,A),mul_add(T,V,A)
        assert equal(subtract(TU,UTa),qmul_r(add_compound(UT,A)))
        assert equal(subtract(VT,TVa),qmul_r(add_compound(TV,A)))
        add_to(TU,add_compound(UT,A)); add_to(VT,add_compound(TV,A))
        assert all_nonneg(TU) and all_nonneg(VT)
        ncomm+=2
        P={A:Counter({0:1})}
        for j in range(1,m+1):
            P=mul_by_add(P,T)
            assert all_nonneg(subtract(P,E(j,A)))
            ne+=1
print(f'PASS: {ncomm} exact additive-commutator and crossing-compensation tests; {ne} exact simultaneous-versus-sequential path tests.')
