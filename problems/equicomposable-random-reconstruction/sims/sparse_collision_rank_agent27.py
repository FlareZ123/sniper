#!/usr/bin/env python3
"""Exact diagnostics for sharp sparse-indicator ambiguity (Agent27)."""
from collections import Counter, defaultdict
from itertools import product, combinations
from math import gcd


def rank(rows):
    pivots = {}
    for row in rows:
        v = list(row)
        for i, u in sorted(pivots.items()):
            if not v[i]:
                continue
            a, b = u[i], v[i]
            v = [a*x-b*y for x,y in zip(v,u)]
            d = gcd(*v)
            if d:
                v = [x//d for x in v]
        if any(v):
            i = next(i for i,x in enumerate(v) if x)
            pivots[i] = v
    return len(pivots)


def full_identity(g, h):
    n = len(g)
    gg = hh = last = 0
    rhs = [0]*(2*n-1)
    for i,(a,b) in enumerate(zip(g,h)):
        gg += a
        hh += b
        p = gg*hh-last
        last = gg*hh
        rhs[i] += p
        if i+n < len(rhs):
            rhs[i+n] -= p
        else:
            assert p == 0
    lhs = [0]*(2*n-1)
    for i,a in enumerate(g):
        if a:
            for j,b in enumerate(h):
                if b:
                    lhs[i+j] += a*b
    return lhs == rhs


def cyclic_arrays(n, A, B):
    g, h = [0]*n,[0]*n
    for arr, entries in [(g,A),(h,B)]:
        for i,s in entries:
            arr[i], arr[n-i] = s,-s
    return g,h


def check(nmax=18):
    totals=Counter()
    for n in range(3,nmax+1):
        d=(n-1)//2
        count=Counter()
        k4=set()
        for w in product(range(5), repeat=d):
            A=[(i+1, 1 if t==1 else -1) for i,t in enumerate(w) if t in (1,2)]
            B=[(i+1, 1 if t==3 else -1) for i,t in enumerate(w) if t in (3,4)]
            if not A or not B:
                continue
            count['splits']+=1
            co=[0]*n
            fibres=defaultdict(list)
            for i,s in A:
                for j,t in B:
                    for u,v in ((1,1),(1,-1),(-1,1),(-1,-1)):
                        r=(u*i+v*j)%n
                        co[r]+=u*v*s*t
                        fibres[r].append((i,u,j,v))
            if any(co):
                continue
            count['cyclic_zero']+=1
            rels=[]
            for fibre in fibres.values():
                for p,q in combinations(fibre,2):
                    row=[0]*d
                    row[p[0]-1]+=p[1];row[p[2]-1]+=p[3]
                    row[q[0]-1]-=q[1];row[q[2]-1]-=q[3]
                    rels.append(row)
            r=rank(rels)
            assert r >= (len(A)+1)//2+(len(B)+1)//2, (n,w,r)
            g,h=cyclic_arrays(n,A,B)
            full=full_identity(g,h)
            for S,T,other in [(A,B,h),(B,A,g)]:
                if len(S)==1:
                    a=S[0][0];e=gcd(n,a)
                    period=all(other[i]==other[i%e] for i in range(n))
                    assert full==period, (n,w,full,period)
                    count['singleton_cyclic']+=1
            if not full:
                continue
            count['full']+=1
            k=len(A)+len(B)
            assert k>=4 and r>=3, (n,w,r)
            if k==4:
                k4.add(tuple(g[i]+h[i] for i in range(1,d+1)))
                assert min(len(A),len(B))==1 and n%3==0
        expected=4*((n//3-1)//2) if n%3==0 else 0
        assert len(k4)==expected,(n,len(k4),expected)
        count['k4_patterns']=len(k4)
        print(n, dict(count), flush=True)
        totals.update(count)
    return totals


def hist(word):
    p=[0]
    for x in word:p.append(p[-1]+x)
    return tuple(tuple(sorted(p[i+l]-p[i] for i in range(len(p)-l))) for l in range(1,len(p)))


def check_interleaving(max_m=60):
    count=0
    for m in range(3,max_m+1):
        for b in range(1,m):
            s=[0]*(m-1);s[b-1]=1
            a=s+[1]+s+[0]+s
            c=s+[0]+s+[1]+s
            assert a!=c and a[::-1]!=c if b*2!=m else a[::-1]==c
            assert hist(a)==hist(c),(m,b)
            count+=1
    return count


if __name__=='__main__':
    import sys
    print('Totals',dict(check(int(sys.argv[1]) if len(sys.argv)>1 else 18)),flush=True)
    print('Interleaving histogram cases',check_interleaving(),flush=True)
    print('PASS',flush=True)
