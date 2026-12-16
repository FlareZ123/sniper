#!/usr/bin/env python3
"""Independent exact diagnostics for A137's P46 theorem and A43's companion.
No third-party packages. Default: literal parking through order 7,
all ballot masks/canonical reverse reachability through order 10,
formula/asymptotic recurrence through order 100 and exact total through 1000.
The unbounded proof is in independent-p46-review-agent43.md.
"""
from functools import lru_cache
from itertools import combinations
from math import comb
from fractions import Fraction
import argparse

L, X = 1, 0

def park(w):
    used=0
    mask=0
    for i,p in enumerate(w):
        s=p-1
        while used>>s&1:
            s+=1
        used|=1<<s
        if s==p-1:
            mask|=1<<i
    return mask

def literal_rows(N):
    words=[()]
    for n in range(1,N+1):
        words=[w[:i]+(n,n)+w[i:] for w in words for i in range(len(w)+1)]
        yield n,{park(w) for w in words},len(words)

def split_sizes(mask,n):
    """Record-minimum parser independent of the reverse reduction."""
    if n==0:
        return (0,)
    h=lo=0
    s=[0]
    for i in range(2*n):
        if mask>>i&1:
            h+=1
            s[-1]+=1
        else:
            h-=1
            if h<lo:
                lo=h
                s.append(0)
    if h!=lo:
        return None
    return tuple(s)

def criterion(mask,n):
    if n==0:
        return mask==0
    k=mask.bit_count()
    if not (1<=k<=n and mask&1):
        return False
    d=n-k
    s=split_sizes(mask,n)
    if s is None:
        return False
    assert len(s)==2*d+1
    if d==0 or s[0]>=2:
        return True
    assert s[0]==1
    p=[i for i in range(1,len(s)) if s[i]]
    if not p or p[0]%2==0:
        return True
    r=q=p[0]
    for i in p[1:]:
        if i%2==0:
            break
        q=i
    return q+r<=2*d-2

def erase2(mask,i):
    low=mask&((1<<i)-1)
    return low|((mask>>(i+2))<<i)

@lru_cache(maxsize=None)
def reverse_reach(mask,n):
    """All legal canonical reverse moves, not A137's chosen schedule."""
    if n==0:
        return mask==0
    k=mask.bit_count()
    if not (1<=k<=n and mask&1):
        return False
    d=n-k
    xs=[i for i in range(2*n) if not(mask>>i&1)]
    first=xs[d]
    if first and mask>>(first-1)&1:
        if reverse_reach(erase2(mask,first-1),n-1):
            return True
    if d:
        for i,j in zip(xs[d:],xs[d+1:]):
            if j==i+1 and reverse_reach(erase2(mask,i),n-1):
                return True
    return False

def ballot_masks(n):
    for k in range(1,n+1):
        for ps in combinations(range(1,2*n),k-1):
            m=1|sum(1<<p for p in ps)
            if split_sizes(m,n) is not None:
                yield m

def Cpow(k,m):
    if k<0:
        return 0
    if m==0:
        return int(k==0)
    a=m*comb(2*k+m,k)
    b=2*k+m
    assert a%b==0
    return a//b

def EP(k,m):
    return Cpow(k,m+1)-Cpow(k,m)

def E2P(k,m):
    return Cpow(k,m+2)-2*Cpow(k,m+1)+Cpow(k,m)

def rejected(n,d):
    k=n-d
    # Directly sum the two disjoint first-forbidden-factor classes,
    # then compare with A137's grouped coefficients.
    first=sum(EP(k-1,2*d-r) for r in range(d,2*d,1) if r%2)
    second=0
    for r in range(1,d,2):
        for q in range(2*d-r,2*d,2):
            second+=E2P(k-1,d-r-1+2*d-q)
    grouped=sum(EP(k-1,j) for j in range(1,d+1,2))
    grouped+=sum((d//2-j)*E2P(k-1,d-1-2*j) for j in range(d//2))
    assert first+second==grouped
    return grouped

def ballot_count(n,k):
    return comb(2*n-1,k-1)-(comb(2*n-1,k-2) if k>=2 else 0)

def tcoef(n):
    if n<0:return 0
    if n==0:return 1
    return -2*(comb(2*n-2,n-1)//n)

def fast_rejected(N):
    # 2*z^2*(z+2)*(z^2-1)*B(z) = P(z)-Q(z)*sqrt(1-4z).
    P=[-1,5,-6,2,3]
    Q=[-1,3,-2,0,1]
    out=[]
    def b(i):return out[i] if 0<=i<len(out) else 0
    for n in range(N+1):
        rhs=(P[n+2] if n+2<len(P) else 0)-sum(q*tcoef(n+2-i) for i,q in enumerate(Q))
        numerator=2*b(n-3)+4*b(n-2)-2*b(n-1)-rhs
        assert numerator%4==0
        out.append(numerator//4)
    return out

def check(N_literal=7,N_canonical=10,N_formula=50,N_large=1000):
    literal={}
    for n,masks,words in literal_rows(N_literal):
        literal[n]=masks
        print("literal",n,words,len(masks))
    total=0
    for n in range(1,N_canonical+1):
        masks=set()
        actual=[0]*(n+1)
        candidates=0
        for m in ballot_masks(n):
            candidates+=1
            a=criterion(m,n)
            b=reverse_reach(m,n)
            assert a==b,(n,m,a,b)
            if a:
                masks.add(m)
                actual[m.bit_count()]+=1
        assert candidates==comb(2*n-1,n-1)
        if n in literal:
            assert masks==literal[n]
        expect=[0]+[ballot_count(n,k)-rejected(n,n-k) for k in range(1,n+1)]
        assert actual==expect
        total+=candidates
        print("canonical",n,candidates,len(masks),actual[1:])
    fast=fast_rejected(N_large)
    for n in range(1,N_formula+1):
        assert fast[n]==sum(rejected(n,d) for d in range(n))
        # Recover external size-three result without counting it anew.
        if n>=3:
            h=(n-1)//2
            xiu=(n-1)*(n-2)+2*n*h-3*h*(h+1)//2
            assert ballot_count(n,3)-rejected(n,n-3)==xiu
    print("all canonical masks",total,"cache",reverse_reach.cache_info())
    print("exact grouped vs ungrouped formula, recurrence, Xiu check n<=",N_formula)
    for n in [10,20,50,100,200,500,N_large]:
        if n>N_large:continue
        eps=Fraction(fast[n],comb(2*n-1,n-1))
        print("rejected ratio",n,"n*eps",float(n*eps),"n^2*(eps-38/(27*n))",float(n*n*(eps-Fraction(38,27*n))))
    print("PASS")

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--literal",type=int,default=7)
    p.add_argument("--canonical",type=int,default=10)
    p.add_argument("--formula",type=int,default=50)
    p.add_argument("--large",type=int,default=1000)
    a=p.parse_args()
    check(a.literal,a.canonical,a.formula,a.large)
