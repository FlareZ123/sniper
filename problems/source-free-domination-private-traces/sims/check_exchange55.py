#!/usr/bin/env python3
import random
from fractions import Fraction

def check(n, pred):
    allv = (1 << n) - 1
    if any(not p for p in pred): return False, 0
    dom = []
    for k in range(n+1):
        from itertools import combinations
        for xs in combinations(range(n), k):
            s = sum(1 << x for x in xs)
            if all(s >> v & 1 or pred[v] & s for v in range(n)):
                i = sum(1 << v for v in xs if pred[v] & s)
                p = 0
                for v in range(n):
                    if s >> v & 1: continue
                    w = pred[v] & s
                    if w & (w-1) == 0: p |= w
                dom.append((s,i,p))
        if dom: break
    g=k
    q=max(p.bit_count() for s,i,p in dom)
    imax=max(i.bit_count() for s,i,p in dom)
    opt=[(s,i,p) for s,i,p in dom if i.bit_count()==imax]
    for s,i,p in opt:
        a=s^i; b=s^p
        t={x:sum(1 for v in range(n) if (s>>v)&1 and pred[v]&s==1<<x) for x in range(n) if b>>x&1}
        assert all(t[x]>=1 for x in t)
        for x in t:
            for y in range(n):
                if pred[x]>>y&1:
                    r=sum(1 for v in range(n) if a>>v&1 and pred[v]>>y&1)
                    assert r<=t[x]
        assert sum((Fraction(pred[x].bit_count(),t[x]) for x in t),Fraction(0))<=n-g
        d=min(map(int.bit_count,pred),default=0)
        assert d*(g-q)**2<=q*(n-g)
        assert sum(t[x]>1 for x in t)+len(t)<=imax
        assert any(i&~u==0 and a&u&j==0 and (a&u).bit_count()+g<=2*q for u,j,z in opt)
    return True,len(opt)

def main():
    count=opts=0
    for n in range(1,5):
        arcs=[(x,y) for x in range(n) for y in range(n) if x!=y]
        for m in range(1<<len(arcs)):
            p=[0]*n
            for k,(x,y) in enumerate(arcs):
                if m>>k&1:p[y]|=1<<x
            ok,o=check(n,p);count+=ok;opts+=o
    rng=random.Random(550712)
    for n in range(5,13):
        for _ in range(100):
            density=rng.uniform(.08,.75)
            p=[]
            for v in range(n):
                x=sum(1<<u for u in range(n) if u!=v and rng.random()<density)
                if not x:x=1<<rng.choice([u for u in range(n) if u!=v])
                p.append(x)
            ok,o=check(n,p);count+=ok;opts+=o
    print('PASS',count,'source-free digraphs;',opts,'internally maximal minimum sets')
if __name__=='__main__':main()
