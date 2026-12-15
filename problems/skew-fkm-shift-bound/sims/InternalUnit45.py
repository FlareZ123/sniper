#!/usr/bin/env python3
"""Exact unscaled four-run internal-unit ribbon certificate; no dependencies."""
from collections import Counter
from functools import lru_cache
from fractions import Fraction
from math import comb, factorial
import argparse
import random


def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0


def add_word(out, roots, m):
    assert m >= 0
    if m:
        out[tuple(sorted(roots))] += m


def linear_words(out, roots, h, j, A):
    """Append h linear factors with shifts summing to j, compressed."""
    assert 0 <= j <= A*h
    u,v = divmod(j,A)
    add_word(out, roots+(A,),u)
    add_word(out, roots+(v,),int(v>0))
    add_word(out, roots+(0,),h-u-int(v>0))


def transport(out, source, target, m, A, prefix=()):
    """Return N and append certificate for N*source-m*target, times prefix."""
    assert m > 0 and len(source)==len(target)
    sa,ta=Counter(source),Counter(target)
    common=tuple(sorted((sa&ta).elements()))
    aa=sorted((sa-ta).elements()); bb=sorted((ta-sa).elements())
    assert len(aa)==len(bb) and all(0<a<=b<=A for a,b in zip(aa,bb))
    pairs=sorted(zip(aa,bb),key=lambda p:Fraction(p[1],p[0]),reverse=True)
    # The proved marked-chain pairing has at most one ratio below 2.
    assert sum(b<2*a for a,b in pairs)<=1
    aa=tuple(a for a,b in pairs);bb=tuple(b for a,b in pairs)
    n=m
    P=Fraction(1)
    for i,(a,b) in enumerate(pairs):
        n1=(n*b+a-1)//a
        linear_words(out,prefix+common+aa[:i]+bb[i+1:],n1-n,n1*a-n*b,A)
        n=n1;P*=Fraction(b,a)
    assert n<=P*(m+1)
    return n


def certificate(b,d,c):
    q=b+d;A=c+1
    assert b>=1 and d>=2 and q>=4 and A>=q
    B=C(q,b);M=C(q+c+2,d+1)
    R=tuple(range(1,q+1));S=tuple(sorted(tuple(range(1,b+1))+tuple(range(1,d+1))))
    Cs=[tuple(x for i,x in enumerate(S) if i!=S.index(k)) for k in range(1,b+1)]
    Ks=[tuple(x for x in R if x!=l) for l in range(1,min(q,c)+1)]
    al=[C(b,k)*C(c,k) for k in range(1,b+1)]
    de=[C(q,l)*C(A,l+1) for l in range(1,len(Ks)+1)]
    Ds=[x+(x+A-1)//A for x in de]
    U=sum((Fraction(x,k) for k,x in enumerate(al,1)),Fraction(0))
    V=sum((Fraction(x,l) for l,x in enumerate(de,1)),Fraction(0))
    H=sum((Fraction(1,l) for l in range(1,len(Ks)+1)),Fraction(0))
    assert M*U>Fraction(3,2)*B*V
    assert Fraction(M,B)*U>=sum(Fraction(x,l) for l,x in enumerate(Ds,1))+H+2*b
    out=Counter()
    n=transport(out,S,R,A+1,A,(0,))
    # Full-chain matching has exactly binomial cumulative scales when
    # processed by descending ratios; no rounding loss.
    assert n==(A+1)*B<=M
    add_word(out,(0,)+S,M-n)
    add_word(out,R+(A,),1)
    stock=[M*x for x in al];k=0
    for l,(target,D,delta) in enumerate(zip(Ks,Ds,de),1):
        debt=D
        while debt:
            assert k<b,(b,d,c,l,debt)
            n=min(debt,stock[k]*l//(B*(k+1))-1)
            if n<=0:
                k+=1;continue
            used=transport(out,Cs[k],target,n,A,(0,0))
            assert used<=Fraction(B*(k+1),l)*(n+1)<=stock[k]
            stock[k]-=used;debt-=n
            if debt:k+=1
        linear_words(out,(0,)+target,D-delta,delta,A)
    for source,n in zip(Cs,stock): add_word(out,(0,0)+source,n)
    assert all(len(w)==q+1 and min(w)>=0 and max(w)<=A and n>0 for w,n in out.items())
    return out


# Independent literal one-step rank transfer (integer polynomials, ascending order).
def add(p,q):
    r=[0]*max(len(p),len(q))
    for i,x in enumerate(p):r[i]+=x
    for i,x in enumerate(q):r[i]+=x
    return tuple(r)

def mul1(p,s):return add((0,)+p,tuple(s*x for x in p))

def rank_step(g,plus):
    if not plus:g=g[::-1]
    h=[(0,)];total=(0,)
    for i,x in enumerate(g,1):
        total=add(total,x)
        h.append(add(tuple(i*y for y in x),(0,)+total))
    return h if plus else h[::-1]

def rank_polynomial(b,d,c):
    g=[(1,)]
    for plus in [False]*d+[True]+[False]*b+[True]*c:g=rank_step(g,plus)
    p=(0,)
    for x in g:p=add(p,x)
    return p

@lru_cache(maxsize=16384)
def product(roots):
    if not roots:return (1,)
    return mul1(product(roots[:-1]),roots[-1])

def evaluate(p,t):
    r=0
    for x in reversed(p):r=r*t+x
    return r

def weak_count(b,d,c,t):
    g=[1]*t
    for plus in [False]*d+[True]+[False]*b+[True]*c:
        if not plus:g=g[::-1]
        total=0;h=[]
        for x in g:total+=x;h.append(total)
        g=h if plus else h[::-1]
    return sum(g)

def test(b,d,c,full=True):
    cert=certificate(b,d,c)
    q=b+d
    if full:
        p=(0,)
        for w,m in cert.items():p=add(p,tuple(m*x for x in product(w)))
        for s in range(1,c+1):p=mul1(p,s)
        assert p==rank_polynomial(b,d,c),(b,d,c)
        for t in (1,2,3,5):
            assert t*evaluate(p,t)==factorial(q+c+2)*weak_count(b,d,c,t)
    return len(cert)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--max-q',type=int,default=16);ap.add_argument('--extra-c',type=int,default=6);ap.add_argument('--large',type=int,default=60);a=ap.parse_args()
    count=words=0
    for q in range(4,a.max_q+1):
        for b in range(1,q-1):
            for c in range(q-1,q+a.extra_c):
                words+=test(b,q-b,c);count+=1
    rng=random.Random(451215)
    for _ in range(a.large):
        q=rng.randrange(4,100);b=rng.randrange(1,q-1);c=q-1+rng.randrange(0,3*q)
        words+=test(b,q-b,c,full=False);count+=1
    print(f'PASS {count} internal-unit certificates; {words} compressed positive word types; exact rank and weak-map checks for small grid')
