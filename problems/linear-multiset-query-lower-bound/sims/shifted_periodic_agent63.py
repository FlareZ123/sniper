#!/usr/bin/env python3
"""Literal diagnostics for shifted-period witnesses and cycle obstruction.
The large-size theorems use analytic proofs, not finite search.
Standard library only. Run from this directory or directly by path.
"""
from collections import Counter
from fractions import Fraction
from math import gcd,isqrt


def hist(word):
    n=len(word); p=[0]
    for x in word:p.append(p[-1]+x)
    return [Counter(p[i+s]-p[i] for i in range(n+1-s)) for s in range(n+1)]


def shifted_witness(d,m,j):
    assert d>=2 and m>=3 and 1<=j<=m-2
    h=2*d;n=h*m-2;q=d-1
    anchors={j*h-1,(m-1-j)*h}
    w=anchors|{i for i in range(1,n+1) if i%h==q+1}
    v=anchors|{i for i in range(1,n+1) if i%h==q}
    return [int(i in w) for i in range(1,n+1)],[int(i in v) for i in range(1,n+1)]


def direct_cycle_deck(word):
    n=len(word); p=[0]
    for x in word+word:p.append(p[-1]+x)
    return tuple(tuple(sorted(Counter(p[i+s]-p[i] for i in range(n)).items())) for s in range(1,n))+(sum(word),)


def canonical(word):
    n=len(word)
    return min(a[i:]+a[:i] for a in (word,word[::-1]) for i in range(n))


def from_gaps(gaps):
    n=sum(gaps); w=[0]*n;t=0
    for g in gaps:w[t]=1;t+=g
    return tuple(w)


def cycle_witness(n):
    assert n>=15
    a=(1,2,2,1,2,1,1,2,n-12)
    b=(1,2,1,1,2,2,1,2,n-12)
    return from_gaps(a),from_gaps(b)


def prime(q):return q>=2 and all(q%d for d in range(2,isqrt(q)+1))


def density_lower(Q):
    total=Fraction(41,48);P=Fraction(1)
    for q in range(5,Q+1,2):
        if not prime(q):continue
        total+=P*Fraction(1,8*q)*(Fraction(1,q-2)+Fraction(1,q-1));P*=Fraction(q-2,q)
    return total


def guaranteed_sizes(p,Q):
    """Four construction classes; fixed cutoff Q, all sizes counted exactly."""
    assert prime(p) and p>Q
    n=p-1;r=n//2;A=set(range(2,r+1));B=set();C=set();D=set()
    for s in range(r+1,n):
        # uniform subset of the two periodic constructions (2 and 3 divisors)
        for d in (2,3):
            if s%d or s//d%2==0:continue
            if r%d==0:B.add(s)
            if (r+1)%d==0 and s<=n+2-3*d:B.add(s)
        for q in range(3,Q+1,2):
            if not prime(q):continue
            if (4*s-p)%q==0 and s<=n-2 and 2*(q-2)*s<=(q-1)*p-2*q:C.add(s)
            if s%q==0 and s>=2*q and 2*(q-1)*s<=q*(n-2):D.add(s)
    return A|B|C|D


def run():
    cnt=slots=0
    for d in range(2,30):
        for m in range(3,30):
            if 2*d*m>200:break
            for j in range(1,m-1):
                w,v=shifted_witness(d,m,j);s=(m-1-j)*2*d+d
                assert [t for t,(a,b) in enumerate(zip(hist(w),hist(v))) if a!=b]==[s]
                cnt+=1;slots+=len(w)+1
    # Strictly exact cycle check: no fingerprints or probabilistic comparisons.
    checked=0;bad=[];small=[]
    for n in range(3,15):
        seen={};collision=None
        for w in range(1<<n):
            if w.bit_count()>n//2:continue
            a=tuple(w>>i&1 for i in range(n))
            if a!=canonical(a):continue
            d=direct_cycle_deck(a);checked+=1
            if d in seen:collision=(seen[d],a);break
            seen[d]=a
        if collision:
            bad.append(n);assert canonical(collision[0])!=canonical(collision[1]);small.append((n,*collision))
    assert bad==[12,14],bad
    for n in range(15,301):
        a,b=cycle_witness(n)
        assert canonical(a)!=canonical(b) and direct_cycle_deck(a)==direct_cycle_deck(b)
    assert density_lower(7)==Fraction(4887,5600)
    for n,a,b in small:print('small cycle collision',n,''.join(map(str,a)),''.join(map(str,b)))
    print('PASS shifted',cnt,'full pairs',slots,'sizes; cycle',checked,'canonical small cases and 286 general witness pairs; density cutoff 7',density_lower(7))
    print('finite density cutoffs:',[(Q,float(density_lower(Q))) for Q in (3,7,97,997,9973)])

if __name__=='__main__':run()
