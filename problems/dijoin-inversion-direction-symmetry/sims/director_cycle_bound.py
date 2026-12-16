#!/usr/bin/env python3
"""Exact sharp directional asymmetry upper count; no floating point."""
from functools import lru_cache
from itertools import permutations, product, combinations
from math import comb, factorial
import argparse

@lru_cache(None)
def ordered(m,k):
    z=1
    for i in range(k): z *= (1<<m)-(1<<i)
    return z

@lru_cache(None)
def gauss(m,k):
    return ordered(m,k)//ordered(k,k) if 0<=k<=m else 0

@lru_cache(None)
def isotropic(m,k):
    if not 0<=k<=m: return 0
    z=1
    for i in range(k): z *= (1<<(2*m-i))-(1<<i)
    return z//ordered(k,k)

@lru_cache(None)
def singular(m,k):
    """Maximum singular k-space count for a nondegenerate quadratic 2m-space."""
    if not 0<=k<=m: return 0
    z=1
    for i in range(k):
        s=m-i
        z *= (1<<i)*((1<<(2*s-1))+(1<<(s-1))-1)
    return z//ordered(k,k)

@lru_cache(None)
def singular_counts(d,r,k):
    """Upper counts according as q vanishes/nonvanishes on the polar radical."""
    m=(d-r)//2
    c0=sum(gauss(r,a)*singular(m,k-a)<<((k-a)*(r-a))
           for a in range(max(0,k-m),min(k,r)+1))
    c1=sum(gauss(r-1,a)*isotropic(m,k-a)<<((k-a)*(r-a-1))
           for a in range(max(0,k-m),min(k,r-1)+1)) if r else 0
    return c0,c1

@lru_cache(None)
def low_subspaces(d,r):
    """Odd d: singular k-spaces. Even d: singular or rank-one k-spaces."""
    k=d//2; m=(d-r)//2
    c0,c1=singular_counts(d,r,k)
    if d%2: return max(c0,c1)
    nr=max(singular_counts(d-2,r,k-1)) if m else 0
    rad=max(singular_counts(d-1,r-1,k-1)) if r else 0
    v0=((1<<(d-1))+(1<<(m+r-1))) if m else 0
    r1=(1<<(r-1)) if r else 0
    v1=(1<<(d-1))-r1
    e0=v0*nr//(1<<(k-1))
    e1=(v1*nr+r1*rad)//(1<<(k-1)) if r else 0
    ordinary=sum(gauss(r,a)*isotropic(m,k-a)<<((k-a)*(r-a))
                 for a in range(max(0,k-m),min(k,r)+1))
    return min(ordinary,max(c0+e0,c1+e1))

def lagrange(n):
    L=[1]
    for i in range(1,n+1): L.append(L[-1]*((1<<i)+1))
    return L

def high_table(n,L):
    C={0:1}; T=[L[n]]
    for i in range(n):
        E={}
        for w,c in C.items():
            cap=(1<<(2*n-w-1))+(1<<(n-1))-(1<<i)
            b0=min(cap,(1<<w)-(1<<i))
            b1=min(cap,b0+2*((1<<n)-(1<<i)))
            for g,b in enumerate((b0,b1,cap)):
                if b and i+1<=w+g<=min(n,2*(i+1)):
                    E[w+g]=E.get(w+g,0)+c*b
        C=E; T.append(sum(c*L[n-w] for w,c in C.items()))
    return T

@lru_cache(None)
def cycle_counts(N):
    c=[1]
    for i in range(N):
        z=[0]*(len(c)+1)
        for j,v in enumerate(c): z[j]+=2*i*v; z[j+1]+=v
        c=z
    return c

@lru_cache(None)
def cycle_tails(N):
    c=cycle_counts(N).copy(); t=0
    for j in range(N,-1,-1): t+=c[j]; c[j]=t
    return c

@lru_cache(None)
def few_odd(N):
    """Matchings on 2N endpoints, with <=2 odd-size components vs fixed matching."""
    assert N%2==0
    # P[m//2][j]: all-even components, m labeled fixed-matching edges.
    P=[[1]]
    for m in range(2,N+1,2):
        nxt=[0]*(len(P[-1])+1)
        for j,v in enumerate(P[-1]):
            nxt[j]+=(m-1)*4*(m-2)*v
            nxt[j+1]+=(m-1)*2*v
        P.append(nxt)
    out=P[N//2]+[0]*2
    for m in range(2,N+1,2):
        odd2=sum(comb(m,k)*(1<<(k-1))*factorial(k-1)*
                 (1<<(m-k-1))*factorial(m-k-1) for k in range(1,m,2))//2
        for j,v in enumerate(P[(N-m)//2]): out[j+2]+=comb(N,m)*odd2*v
    return (out+[0]*(N+1))[:N+1]

def count_by_rank(N,d,total):
    # The A18 broken-edge/principal-minor upper bound is retained in the minimum.
    count=2*N+sum(N*comb(N,b)*factorial(b-1)*(1<<b)
                  for b in range(1,min(2*d,N)+1))
    s=N-d; a=few_odd(N); ts=cycle_counts(N)
    cyc=2*N*((ts[s+2] if s+2<=N else 0)+
             (a[s] if s<len(a) else 0)+(a[s+1] if s+1<len(a) else 0))
    return min(total,count*comb(N,d)*(1<<d),cyc)

def bound(n):
    L=lagrange(n); T=high_table(n,L); N=2*n
    den=1<<(n*(n+1)//2-2); total=factorial(N)*(1<<N); B=0
    for d in range(2,N+1):
        k=d//2
        lo=L[n-k]*max(low_subspaces(d,r) for r in range(d%2,min(d,N-d)+1,2))
        h=d-n-1
        hi=min((T[j]//ordered(h,j) for j in range(1,h+1)),default=L[n])
        B+=count_by_rank(N,d,total)*min(L[n],lo,hi)
    print(f'n={n}: B bits={B.bit_length()}, denominator bits={den.bit_length()}, success={B<den}')
    return B<den

# Independent literal diagnostics (not proof of the unbounded counting lemmas).
def rank(rows):
    basis={}
    for x in rows:
        while x:
            j=x.bit_length()-1
            if j in basis: x^=basis[j]
            else: basis[j]=x; break
    return len(basis)

def cycles(A,B,N):
    par=list(range(2*N))
    def root(x):
        while x!=par[x]: x=par[x]
        return x
    for i,j in A+B: par[root(i)]=root(j)
    sizes={}
    for i,j in A: sizes[root(i)]=sizes.get(root(i),0)+1
    return sizes,root(A[-1][0]),root(B[-1][0])

def matchings(xs):
    if not xs: yield []; return
    a=xs[0]
    for i in range(1,len(xs)):
        for rest in matchings(xs[1:i]+xs[i+1:]): yield [(a,xs[i])]+rest

def test_cycles():
    signed=0; matching_total=0
    for N in (2,4,6):
        A=[(2*i+1,2*((i+1)%N)) for i in range(N)]
        counts=[0]*(N+1); few=[0]*(N+1)
        for B in matchings(list(range(2*N))):
            sizes,_,_=cycles(A,B,N); j=len(sizes); counts[j]+=1
            if sum(v%2 for v in sizes.values())<=2: few[j]+=1
            matching_total+=1
        assert counts==cycle_counts(N)
        a=few_odd(N); assert few==a+[0]*(N+1-len(a))
        by_rank=[0]*(N+1)
        for pi in permutations(range(N)):
            pos={v:i for i,v in enumerate(pi)}
            rows=[sum(((((i<j)!=(pos[i]<pos[j])) ^ ((i^j)&1)) if i!=j else 0)<<j
                      for j in range(N)) for i in range(N)]
            for mask in range(1<<N):
                starts=[2*i+((mask>>i)&1) for i in pi]
                B=[(starts[i]^1,starts[(i+1)%N]) for i in range(N)]
                sizes,am,bm=cycles(A,B,N); c=len(sizes)
                d=rank([r^(((mask>>i)&1)<<i) for i,r in enumerate(rows)])
                s=N-d; odd={i for i,v in sizes.items() if v%2}
                marked=set() if am==bm else {am,bm}
                assert s<=c
                if odd!=marked: assert s==c-2
                by_rank[d]+=1; signed+=1
        total=factorial(N)*(1<<N)
        for d in range(2,N+1): assert by_rank[d]<=count_by_rank(N,d,total)
    print(f'cycle diagnostics: {matching_total} perfect matchings, {signed} signed orders PASS')

def spaces(d,k):
    S={(0,)}
    for _ in range(k):
        S={tuple(sorted(set(U)|{x^v for x in U})) for U in S
           for v in range(1,1<<d) if v not in U}
    return S

def test_low():
    forms=0
    for d in (2,3,4):
        k=d//2; sp=spaces(d,k)
        for r in range(d%2,d+1,2):
            m=(d-r)//2
            J=[(1<<(i^1)) if i<2*m else 0 for i in range(d)]
            coords=list(combinations(range(d),2))+[(i,i) for i in range(d)]
            for bits in range(1<<len(coords)):
                H=[0]*d
                for l,(i,j) in enumerate(coords):
                    b=(bits>>l)&1; H[i]|=b<<j
                    if i!=j: H[j]|=(b^((J[i]>>j)&1))<<i
                def h(x,y):
                    return sum((H[i]&y).bit_count() for i in range(d) if x>>i&1)%2
                q1=any(h(1<<i,1<<i) for i in range(2*m,d))
                sing=bad=0
                for U in sp:
                    if any(h(x,y)!=h(y,x) for x in U for y in U): continue
                    if all(h(x,x)==0 for x in U): sing+=1;bad+=1
                    elif d%2==0 and rank([sum(h(x,y)<<j for j,y in enumerate(U)) for x in U])<=1: bad+=1
                assert sing<=singular_counts(d,r,k)[q1]
                assert bad<=low_subspaces(d,r)
                forms+=1
    print(f'quadratic low-rank diagnostics: {forms} bilinear forms PASS')

if __name__=='__main__':
    p=argparse.ArgumentParser(); p.add_argument('n',type=int,nargs='*',default=[116,117]);p.add_argument('--self-test',action='store_true'); a=p.parse_args()
    if a.self_test: test_cycles();test_low()
    for n in a.n:
        ok=bound(n)
        if n in (116,117): assert ok
