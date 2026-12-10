#!/usr/bin/env python3
"""Exact scalar and small-board certificate for the bicyclic positivity theorem.
No external dependencies. A positive entry is d_G(v)-1; zero entries are omitted.
"""
from itertools import combinations
from collections import Counter
from math import comb

def partitions(total, maxpart):
    if total == 0:
        yield ()
    else:
        for a in range(min(total, maxpart), 0, -1):
            for tail in partitions(total-a, a):
                yield (a,)+tail

def scalar(n, m, a):
    s = sum(a)
    S2, S3 = (sum(x**k for x in a) for k in (2, 3))
    p2 = min(S2+S3, s*s-S2, s*s//2,
             sum(x*sum((a[:i]+a[i+1:])[:x+1]) for i,x in enumerate(a)))
    c = 3*m-n-3
    d0 = (n-m-1)*m*(m-1)+c*(S2+s)-2*(S3-s)-3*p2
    corr = min((c+6)*r - 3*min(r*sum(a[:4]), q) - 3*comb(b,2)
               for b,q in ((2,s+sum(a[:2])),(3,s+2*sum(a[:2])+sum(a[2:5])))
               for r in range(b,b+(n-5)//4+1))
    return d0+2*corr-(m-n+1)*(n-2)*(n-3)

def finite_scalars():
    count=0
    rows=[]
    for n in range(7,22):
        c=0; z=None
        for m,i in ((n,0),(n,1),(n+1,0)):
            if m==n and n>=18:
                continue
            maxpart=n-3 if m==n+1 else n-5+i
            for a in partitions(2*m-n+i,maxpart):
                if not 4<=len(a)<=n-i:
                    continue
                v=scalar(n,m,a)
                assert v>=0,(n,m,i,a,v)
                z=v if z is None else min(z,v)
                c+=1
        count+=c; rows.append((n,c,z))
    print('scalar partitions',count,'PASS')
    print('n,count,min doubled margin:',rows)
    assert count==7337 and min(r[2] for r in rows)==2
    return count,rows

def finite_boards():
    hist=Counter()
    for n in (5,6):
        for a in range(1,n):
            b=n-a
            for cells in combinations(range(a*b), n+1):
                E=tuple((x//b,x%b) for x in cells)
                es=set(E)
                if any((i,l) not in es or (k,j) not in es
                       for (i,j),(k,l) in combinations(E,2) if i<k and j>l):
                    continue
                if len({i for i,j in E})!=a or len({j for i,j in E})!=b:
                    continue
                h2=sum(i<k and j<l for (i,j),(k,l) in combinations(E,2))
                h3=sum(all(i<k and j<l for (i,j),(k,l) in zip(s,s[1:]))
                       for s in combinations(E,3))
                D=(n-3)*h2-3*h3
                assert D>=(n-2)*(n-3),(n,a,E,h2,h3)
                hist[(n,h2,h3,D-(n-2)*(n-3))]+=1
    assert hist=={(5,3,0,0):2,(6,6,0,6):4,(6,7,1,6):4,(6,9,1,12):1},hist
    print('small boards',sum(hist.values()),'PASS',sorted(hist.items()))
    # The only m=n, n<=6 case with a bicyclic component is K2,3 plus an isolate.
    assert (6-3)*3>=comb(6-2,2)

if __name__=='__main__':
    finite_scalars()
    finite_boards()
