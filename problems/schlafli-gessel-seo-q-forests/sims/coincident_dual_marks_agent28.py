#!/usr/bin/env python3
"""Exact replay of the coincident dual-mark moment and largest-rank theorem."""
from pathlib import Path
# Reuse polynomial arithmetic and the independent D^l H recurrence
# from the earlier checker, without executing its scan.
exec(Path(__file__).with_name('ordered_dual_marks_agent28.py').read_text().split('# 1. Shifted Gaussian')[0])

@lru_cache(None)
def h(m,A):
    if m<0:return ZERO
    if not A:return ONE if m==0 else ZERO
    return add(h(m,A[:-1]),shift(h(m-1,A),A[-1]))

@lru_cache(None)
def moment_bar(n,k):
    # Coefficients of W_k after extraction of r^(k+1).
    if k==-1:return shift(qi(n),n-1),shift(G(n,2),2*n-4)
    m=n-1-k
    A=tuple([0,1]+list(range(2,2*k+3,2)))
    H=h(m,A)
    e=n+k-1+k*k
    O=prod(qi(2*i-1) for i in range(1,k+2))
    S1=mul(shift(H,e),O)
    # h_(m-1)(A plus -1), shifted by m-1 to remove negative powers.
    hp=h(m-1,tuple([0]+[i+1 for i in A]))
    e2=3*n-k-5+k*k
    S2=mul(add(shift(mul(qi(2*k),H),e2),shift(mul(qi(2*k+3),hp),e2-m) if hp else ZERO),O)
    return S1,S2

def moment_value(n,k,l,q):
    if k==-1:
        return evalp(Rbar(n,n,l),q)
    r=q-1
    DD=lambda j:prod_int((q**(2*i)-1)//r for i in range(1,j+1))
    OO=lambda j:prod_int((q**(2*i-1)-1)//r for i in range(1,j+1))
    z=Fraction(0)
    for j in range(max(k,l-1),n):
        e=n+j-1 if l==1 else 3*n-j-5
        a=Fraction(r*q**e*OO(j+1)*OO(n-j),DD(j-l+1)*DD(n-j-1))
        z+=a*prod_int(q**(2*j+1)-q**(2*i+1) for i in range(k))
    return z

def prod_int(xs):
    z=1
    for x in xs:z*=x
    return z

count=0
for n in range(2,19):
    for k in range(-1,n):
        a,b=moment_bar(n,k)
        for q in (2,3,5):
            for l,p in ((1,a),(2,b)):
                assert evalp(p,q)*(q-1)**(k+1)==moment_value(n,k,l,q),(n,k,l,q)
                count+=1
print('exact moment formulas:',count,flush=True)

count=0
for n in range(2,19):
    for k,l in combinations(range(-1,n),2):
        a,b=moment_bar(n,k);c,d=moment_bar(n,l)
        assert nonneg(add(mul(a,d),mul(b,c),-1)),(n,k,l)
        count+=1
print('moment minors:',count,flush=True)

def aweight(S,N):
    t=len(S);m=N-t
    return sum((1 if j<2 else 2)*(m+j+1-s) for j,s in enumerate(S))

def third(S,N):return S[2] if len(S)>2 else N+1

def swap_prefix(S,T,p):
    return tuple(sorted([s for s in S if s>p]+[t for t in T if t<=p])),tuple(sorted([t for t in T if t>p]+[s for s in S if s<=p]))

def cut(S,T,N):
    for p in range(max(third(S,N),third(T,N)),N+1):
        if sum(s<=p for s in S)==sum(t<=p for t in T):return p
    return None

count=0
for N in range(4,11):
    for t,u in combinations(range(2,N+1),2):
        for S in combinations(range(1,N+1),t):
            for T in combinations(range(1,N+1),u):
                if third(S,N)>=third(T,N):continue
                p=cut(S,T,N);assert p is not None
                X,Y=swap_prefix(S,T,p)
                assert len(X)==t and len(Y)==u
                assert third(X,N)==third(T,N) and third(Y,N)==third(S,N)
                assert aweight(X,N)+aweight(Y,N)==aweight(S,N)+aweight(T,N)
                assert cut(X,Y,N)==p and swap_prefix(X,Y,p)==(S,T)
                count+=1
print('negative-pair involution checks:',count,flush=True)

count=0
for n in range(2,7):
    for size in range(3):
        for S in combinations(range(0,n+1),size):
            J=tuple(sorted([(n,1),(n,2)]+[(s,0) for s in S]));low=[j[0] for j in J]
            for U in combinations(range(min(low),2*n+1),len(J)):
                if not all(t<=u<=2*t for t,u in zip(low,U)):continue
                d=det(U,J)
                assert nonneg(d),(n,U,J,d)
                count+=1
print('unweighted coincident-largest determinants:',count,flush=True)

count=0
for n in range(2,6):
    for S in [(),(n-1,), (n+1,), (n+2,), (n-1,n+1)]:
        J=tuple(sorted([(n,0),(n,1),(n,2)]+[(s,0) for s in S]));low=[j[0] for j in J]
        for U in combinations(range(min(low),2*max(low)+1),len(J)):
            if not all(t<=u<=2*t for t,u in zip(low,U)):continue
            d=mul(mul(D(n-1),D(n-2)),det(U,J))
            assert nonneg(d),(n,U,J,d)
            count+=1
print('weighted interleaved coincident triples:',count,flush=True)

count=0
for n in range(2,6):
    for S in [(n+2,), (n-1,n+2), (n+2,n+3)]:
        J=tuple(sorted([(n,1),(n,2)]+[(s,0) for s in S]));low=[j[0] for j in J]
        for U in combinations(range(min(low),2*max(low)+1),len(J)):
            if not all(t<=u<=2*t for t,u in zip(low,U)):continue
            d=mul(mul(D(n-1),D(n-2)),det(U,J))
            assert nonneg(d),(n,U,J,d)
            count+=1
print('weighted interleaved with successor absent:',count,flush=True)
