#!/usr/bin/env python3
"""Exact replay of the rank-14 root-switching orbit and two rank-12 near-misses."""
from fractions import Fraction
from math import lcm
from collections import Counter, deque
BASE = [10520,11792,1544,6165,14923,5120,11408,3392,1665,8470,14822,5339,3128,1619]
EXTRA = [24,31,567,1040,1160,1288,1689,2057,2340,2364,2376,2565,4171,4679,5144,5867,6196,7248,7496,8650,10496,10664,11656,12951,13259,13462,13770,14352,14359,14678,14846,15047,15488,15512,16017,16040]

def bits(x):
    while x:
        t=x&-x
        yield t.bit_length()-1
        x^=t

def inverse(a):
    n=len(a)
    t=[[Fraction(x) for x in row]+[Fraction(i==j) for j in range(n)] for i,row in enumerate(a)]
    for i in range(n):
        j=next(j for j in range(i,n) if t[j][i]);t[i],t[j]=t[j],t[i]
        d=t[i][i];t[i]=[x/d for x in t[i]]
        for j in range(n):
            if i!=j:
                c=t[j][i];t[j]=[x-c*y for x,y in zip(t[j],t[i])]
    inv=[row[n:] for row in t]
    d=lcm(*(x.denominator for row in inv for x in row))
    return d,[[int(d*x) for x in row] for row in inv]

def cert(base,extra):
    r=len(base);s=base+extra
    h=[[(x>>i)&1 for i in range(r)] for x in base]
    assert len(set(s))==len(s) and 0 not in s
    assert all(0<=x<1<<r for x in s)
    assert all(h[i][i]==0 for i in range(r)) and h==list(map(list,zip(*h)))
    d,N=inverse(h)
    assert all(sum(h[i][k]*N[k][j] for k in range(r))==d*(i==j) for i in range(r) for j in range(r))
    # Pairing(x,y) multiplied by d. Precompute Nx for each mask x.
    forms=[[sum(N[i][j] for i in bits(x)) for j in range(r)] for x in range(1<<r)]
    def p(x,y):return sum(forms[x][j] for j in bits(y))
    g=[[p(x,y) for y in s] for x in s]
    assert all(g[i][i]==0 for i in range(len(s)))
    assert g==list(map(list,zip(*g))) and all(x in (0,d) for row in g for x in row)
    g=[[x//d for x in row] for row in g]
    alive={x for x in range(1<<r) if all(p(x,y) in (0,d) for y in extra)}
    assert {0,*s}<=alive
    bad={x:Fraction(p(x,x),d) for x in alive-{0,*s}}
    return g,bad,p,d

def diameter(g):
    n=len(g);out=0
    for u in range(n):
        dist={u:0};q=deque([u])
        while q:
            x=q.popleft()
            for y,e in enumerate(g[x]):
                if e and y not in dist:dist[y]=dist[x]+1;q.append(y)
        assert len(dist)==n
        out=max(out,max(dist.values()))
    return out

def main():
    g,bad,_,_=cert(BASE,EXTRA);assert not bad
    a=[[0]+[0]*len(g)]+[[0]+row for row in g];n=len(a)
    sequences=set();stats=[]
    for root in range(n):
        ix=[i for i in range(n) if i!=root]
        b=[[a[i][j]^a[i][root]^a[j][root] for j in ix] for i in ix]
        assert all(b[i][i]==0 for i in range(n-1))
        assert len({tuple(row) for row in b})==n-1 and all(any(row) for row in b)
        deg=tuple(sorted(map(sum,b)));sequences.add(deg)
        stats.append((deg[0],sum(deg)//2,deg[-1],diameter(b)))
    assert len(sequences)==51
    assert {s[3] for s in stats}=={3}
    print('order=50 rank=14 root choices=51 distinct degree sequences=51 diameter=3')
    print('minimum degree range',min(s[0] for s in stats),max(s[0] for s in stats),'edge range',min(s[1] for s in stats),max(s[1] for s in stats))
    for base,extra in NEAR:
        g,bad,p,d=cert(base,extra)
        assert len(g)==42 and len(base)==12 and len(bad)==2 and set(bad.values())=={2}
        x,y=bad;assert p(x,y)==0
        print('near miss order=42 rank=12 extra Boolean projections',sorted(bad),'norms',[str(bad[x]) for x in sorted(bad)],'mutually orthogonal')

NEAR = [
    ([1688, 1808, 264, 2581, 3883, 1616, 672, 321, 1174, 123, 307, 24], [87, 89, 99, 148, 182, 199, 247, 267, 273, 315, 343, 427, 512, 660, 785, 1210, 1222, 1246, 1290, 1371, 1624, 1664, 1698, 2593, 2601, 2629, 3703, 3705, 3815, 3849]),
    ([24, 784, 776, 1045, 3403, 1536, 656, 576, 22, 3302, 568, 528], [14, 20, 60, 280, 518, 520, 544, 646, 670, 1028, 1606, 1608, 1684, 1816, 2214, 2238, 2346, 2458, 3169, 3174, 3206, 3254, 3271, 3326, 3369, 3377, 3434, 3479, 3481, 4042]),
]
if __name__=='__main__':main()
