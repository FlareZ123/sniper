#!/usr/bin/env python3
"""Exact replay of the rank-unimodality/defect-monotonicity induction."""
from itertools import product
import random

def rank(w):
    f=[1];nxt=[None,None,None]
    for a in reversed(w):
        for j in range(1,a+1):nxt[j]=f
        g=[0]*(sum(w)+1);g[0]=1
        for j in (1,2):
            if nxt[j] is not None:
                for i,x in enumerate(nxt[j]):g[i+j]+=x
        while len(g)>1 and not g[-1]:g.pop()
        f=g
    return f

def defect(f):
    def at(i):return f[i] if 0<=i<len(f) else 0
    return [int(i==0)-at(i)+at(i-1)+at(i-2) for i in range(len(f)+2)]

def check(w):
    f=rank(w);b=defect(f);p=f.index(max(f))
    assert all(f[i]>=f[i-1] for i in range(1,p+1)),(w,f,p)
    assert all(f[i]<=f[i-1] for i in range(p+1,len(f))),(w,f,p)
    assert all(b[i]>=b[i-1] for i in range(1,p+2)),(w,b,p)
    if 2 in w:
        a=w.index(2);v=w[a+1:];g=rank(v);c=defect(g)
        def at(z,i):return z[i] if 0<=i<len(z) else 0
        for n in range(1,len(f)+1):
            assert at(f,n)-at(f,n-1)==at(g,n-2)-at(c,n-a-1),(w,n)
        for n in range(1,len(b)+1):
            t=n-a-1
            assert at(b,n)-at(b,n-1)==at(c,n-2)+at(c,t)-at(c,t-1)-at(c,t-2),(w,n)
if __name__=='__main__':
    ncases=0
    for n in range(15):
        for w in product((1,2),repeat=n):check(w);ncases+=1
    rng=random.Random(212)
    for j in range(1000):check(tuple(rng.choice((1,2)) for _ in range(rng.randrange(15,100))));ncases+=1
    print('PASS',ncases,'binary hosts (32767 exhaustive through length 14, 1000 seeded up to length 99)')
