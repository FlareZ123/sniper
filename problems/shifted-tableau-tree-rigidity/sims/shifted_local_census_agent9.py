#!/usr/bin/env python3
"""Independent exact tests for the local boundary-response theorem.
All enumeration is diagnostic; no finite test is used in the proof.
"""
from collections import defaultdict
from fractions import Fraction
from functools import lru_cache
from math import factorial


def parts(s):
    return [i+1 for i in range(s.bit_length()) if s>>i&1]


def up(s):
    if not s&1:
        yield s|1
    q=s & ~(s>>1)
    while q:
        x=q&-q
        q^=x
        yield s^x^(x<<1)


def hook(s):
    ps=parts(s)
    x=Fraction(factorial(sum(ps)))
    for i,p in enumerate(ps):
        x/=factorial(p)
        for q in ps[:i]:
            x*=Fraction(p-q,p+q)
    assert x.denominator==1
    return x.numerator


@lru_cache(None)
def path_counts(s,k,parity):
    # (zero births, exactly one birth) or (even births, odd births).
    if not k:
        return 1,0
    a=b=0
    for t in up(s):
        x,y=path_counts(t,k-1,parity)
        if t.bit_count()==s.bit_count():
            a+=x
            b+=y
        else:
            b+=x
            if parity:
                a+=y
    return a,b


def ratio(s,K,parity):
    a,b=zip(*(path_counts(s,k,parity) for k in range(K+1)))
    a=[Fraction(x,factorial(k)) for k,x in enumerate(a)]
    b=[Fraction(x,factorial(k)) for k,x in enumerate(b)]
    z=[]
    for k in range(K+1):
        z.append(b[k]-sum(a[i]*z[k-i] for i in range(1,k+1)))
    return z


def desc(j,P):
    # Exact number of permutations of [j] with descent set P.
    P=list(P)
    v=0
    for z in range(1<<len(P)):
        Q=[0]+[P[i] for i in range(len(P)) if z>>i&1]+[j]
        den=1
        for x,y in zip(Q,Q[1:]):
            den*=factorial(y-x)
        v+=(-1)**(len(P)-z.bit_count())*factorial(j)//den
    return v


def boundary_test(W=10):
    count=0
    for parity in (False,True):
        for w in range(1,W+1):
            sig=[ratio(s,w,parity) for s in range(1<<w)]
            for s in range(1<<w):
                for j in range(1,w+1):
                    pref=s&((1<<(j-1))-1)
                    assert sig[s][:j]==sig[pref][:j]
                    want=Fraction(-desc(j,parts(pref)),factorial(j)) if s>>(j-1)&1 else 0
                    assert sig[s][j]-sig[pref][j]==want,(parity,w,s,j)
                    count+=1
            path_counts.cache_clear()
    print('boundary response (one-birth and parity ratios) PASS',count)


def count_to(s,t):
    tp=parts(t)[::-1]
    @lru_cache(None)
    def walk(v):
        if v==t:
            return 1
        vp=parts(v)[::-1]
        if len(vp)>len(tp) or any(x>y for x,y in zip(vp,tp)):
            return 0
        return sum(walk(w) for w in up(v))
    return walk(s)


def completion_test(W=8):
    count=0
    for w in range(1,W+1):
        for s in range(1<<w):
            ps=parts(s)
            for j in range(w-len(ps)+1):
                h=sum(p-i<j for i,p in enumerate(ps,1))
                lo=(1<<(j+h))-1
                t,c=s|lo,lo&~s
                d=sum(parts(t))-sum(ps)
                assert d==j*(j+1)//2+sum(max(0,j+i-p) for i,p in enumerate(ps,1))
                assert d==sum(parts(c)) and count_to(s,t)==hook(c)
                count+=1
    print('first row-extension multiplicity PASS',count)


def scalar_prefix_test(W=10):
    @lru_cache(None)
    def a(s,k):
        return 1 if not k else sum(a(t,k-1) for t in up(s))
    minima=[]
    for w in range(1,W+1):
        groups=[list(range(1<<w))]
        k=0
        while groups:
            k+=1
            ng=[]
            for h in groups:
                d=defaultdict(list)
                for s in h:
                    d[a(s,k)].append(s)
                ng.extend(t for t in d.values() if len(t)>1)
            groups=ng
        minima.append(k)
        a.cache_clear()
    print('exact scalar-prefix separation depths, widths 1..%d:'%W,minima)


if __name__=='__main__':
    boundary_test()
    completion_test()
    scalar_prefix_test()
