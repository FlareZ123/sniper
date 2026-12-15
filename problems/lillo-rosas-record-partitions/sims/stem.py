#!/usr/bin/env python3
"""Independent ordered-subset / percolation checks of the long-stem theorem."""
from collections import Counter
from fractions import Fraction as F
from itertools import permutations
from math import factorial
from check import size, trees, profile, record_poly

def parents(t):
    p=[]
    def walk(v,a):
        i=len(p);p.append(a)
        for w in v:walk(w,i)
    walk(t,-1)
    return p

def stem(t,k):
    for _ in range(k):t=(t,)
    return t

def bernoulli(t):
    p=parents(t); n=len(p); a=Counter()
    for mask in range(1<<(n-1)):
        live=[True]
        for i in range(1,n):live.append(bool(mask>>(i-1)&1) and live[p[i]])
        a[mask.bit_count(),sum(live)]+=1
    return a

def ordered_high(t):
    p=parents(t); n=len(p);a=Counter()
    for h in range(n+1):
        for order in permutations(range(n),h):
            v=[-1]*n
            for i,j in enumerate(order):v[j]=i
            best=[];r=0
            for j,u in enumerate(p):
                b=-1 if u<0 else best[u]
                r+=v[j]>b
                best.append(max(b,v[j]))
            a[n-h,r]+=1
    return a

def moments(a,k,n,kind):
    q=[0]*(n+1);base=1
    for j in range(n+1):
        for m in range(n+1):
            d=a[j,m]*(factorial(n-1-j) if kind=='mean' and j<n else 1)
            q[m]+=base*d
        base*=k+j+(kind=='mean')
    return q

def decode(q,k,n,kind):
    a=Counter();q=list(q)
    for j in range(n+1):
        rad=k+j+(kind=='mean')
        for m in range(n+1):
            q[m],d=divmod(q[m],rad)
            z=factorial(n-1-j) if kind=='mean' and j<n else 1
            assert d%z==0
            if d:a[j,m]=d//z
    assert not any(q)
    return a

def test(t):
    n=size(t); k=factorial(n)+1
    aa=bernoulli(t); bb=ordered_high(t)
    assert decode(moments(aa,k,n,'mean'),k,n,'mean')==aa
    assert decode(moments(bb,k,n,'record'),k,n,'record')==bb
    # Compare independently calculated conditional record PGF with its
    # ordered-subset Bernstein expansion at three rational thresholds.
    for x in [F(0),F(1,3),F(1)]:
        a=[F(0)]*(n+1); b=[F(0)]*(n+1)
        for (i,j),v in record_poly(t):a[j]+=v*x**i
        for (j,m),v in bb.items():b[m]+=F(v,factorial(n-j))*x**j*(1-x)**(n-j)
        assert a==b
    # Actual stemmed expected profile at a modest stem length, not huge k.
    kk=max(1,n-1); pp=profile(stem(t,kk))+[F(0)]
    integral=[pp[kk+m]-pp[kk+m+1] for m in range(1,n+1)]
    den=F(factorial(kk),factorial(kk+n))
    calc=[den*v for v in moments(aa,kk,n,'mean')][1:]
    assert integral==calc,(t,integral,calc)
    # Actual stemmed record PGF by conditional polynomial recursion, for
    # n<=6 to keep the independent Fraction expansions lightweight.
    if n<=6:
        q=[F(0)]*(n+1)
        for (i,j),v in record_poly(t):q[j]+=F(kk,kk+i)*v
        assert q==[den*v for v in moments(bb,kk,n,'record')]
        path=[F(1)]
        for j in range(kk):
            a=[F(0)]*(len(path)+1)
            for i,v in enumerate(path):a[i]+=v*j/(j+1);a[i+1]+=v/(j+1)
            path=a
        out=[F(0)]*(n+kk+1)
        for i,x in enumerate(path):
            for j,y in enumerate(q):out[i+j]+=x*y
        got=[F(0)]*len(out)
        for (i,j),v in record_poly(stem(t,kk)):
            if i==0:got[j]=v
        assert out==got
    return tuple(moments(aa,k,n,'mean')),tuple(moments(bb,k,n,'record'))

def main():
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--n',type=int,default=7);a=p.parse_args()
    count=0
    for n in range(1,a.n+1):
        x=set();y=set()
        for t in trees(n):
            i,j=test(t)
            assert i not in x and j not in y
            x.add(i);y.add(j);count+=1
    print(f'PASS: exact conditional mixed-radix and stem identities on {count} rooted trees through n={a.n}')
if __name__=='__main__':main()
