"""Exact quotient-incidence certificate over prime fields, independent of PM search.
Run as python verify_prime_four_block_agent25.py q m modulus_lower_code r1 r2 r3 r4.
All codes are little-endian base q. Uses plain tuple polynomial arithmetic.
"""
from itertools import combinations
from functools import lru_cache
import sys
q,m,f,*R=map(int,sys.argv[1:]); N=q**m
assert q in (3,5,7,11,13,17,19) and len(R)==4 and 0<f<N
@lru_cache(maxsize=262144)
def digits(a):
    z=[]
    for _ in range(m): z.append(a%q);a//=q
    assert a==0
    return tuple(z)
def encode(a):
    z=0
    for x in reversed(a): z=z*q+x
    return z
F=digits(f)
def add(a,b):return encode([(x+y)%q for x,y in zip(digits(a),digits(b))])
def sc(a,s):return encode([x*s%q for x in digits(a)])
def sub(a,b):return add(a,sc(b,q-1))
def mul(a,b):
    x=digits(a); y=digits(b); z=[0]*(2*m-1)
    for i,c in enumerate(x):
        if c:
            for j,d in enumerate(y):
                z[i+j]+=c*d
    for i in range(2*m-2,m-1,-1):
        c=z[i]%q
        if c:
            for j,d in enumerate(F): z[i-m+j]-=c*d
    return encode([c%q for c in z[:m]])
def power(a,n):
    z=1
    while n:
        if n&1:z=mul(z,a)
        n//=2;a=mul(a,a)
    return z
@lru_cache(maxsize=4096)
def inv(a):
    assert a
    b=power(a,N-2);assert mul(a,b)==1
    return b
@lru_cache(maxsize=262144)
def proj(a):
    assert a
    d=next(x for x in digits(a) if x)
    return sc(a,pow(d,-1,q))
def span(*bs):
    W={0}
    for b in bs: W={add(x,sc(b,s)) for x in W for s in range(q)}
    return W
def points(W):return sorted({proj(x) for x in W if x})
def quot(U,V):
    vi=[inv(v) for v in points(V)]
    return {proj(mul(u,j)) for u in points(U) for j in vi}
def hascopy(W,r):return any(x and mul(x,r) in W for x in W)
def pivot(a):return max(i for i,x in enumerate(digits(a)) if x)
def rowbasis(bs):
    piv={}
    for b in bs:
        while b:
            k=pivot(b);d=digits(b)[k]
            if k not in piv:piv[k]=sc(b,pow(d,-1,q));break
            b=sub(b,sc(piv[k],d))
    return sorted(piv.items(),reverse=True)
def reduce(a,b):
    for k,v in b:a=sub(a,sc(v,digits(a)[k]))
    return a
def exlines(W,r,basis):
    U=span(1,r); P=points(W); S=[]
    assert not hascopy(W,r)
    for v in points(U):
        vp=next(x for x in U if x not in span(v));S.append(mul(vp,inv(v)))
    E=set()
    for w in P:
        for s in S:
            y=reduce(mul(w,s),basis);assert y
            E.add(proj(y))
    return E
assert m==11
assert power(q,N)==q
assert all((pow(x,m,q)+sum(c*pow(x,i,q) for i,c in enumerate(F)))%q for x in range(q))
a,b,c,d=R
assert all(q<=r<N for r in R)
for x,y in combinations(R,2):assert len(span(1,x,y,mul(x,y)))==q**4
A=span(1,a);B=span(1,b);T=quot(A,B)
Rc=quot(span(1,a,c,mul(a,c)),span(1,b,c,mul(b,c)))
Rd=quot(span(1,a,d,mul(a,d)),span(1,b,d,mul(b,d)))
print('quotient sets',len(T),len(Rc),len(Rd),'intersection',len(Rc&Rd),'outside T',len((Rc&Rd)-T),flush=True)
assert not ((Rc&Rd)-T)
counts=[]
for t in sorted(T):
    bs=[1,a,t,mul(t,b)];W=span(*bs);basis=rowbasis(bs)
    assert len(W)==q**3 and len(basis)==3
    Ec=exlines(W,c,basis);Ed=exlines(W,d,basis);assert not Ec&Ed
    counts.append((len(Ec),len(Ed)))
print('extension size frequencies',[(n,counts.count(n)) for n in sorted(set(counts))])
print('PASS',q,m,f,R,'exceptional scales',len(T))
