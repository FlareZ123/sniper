#!/usr/bin/env python3
"""Independent exact hull replay using active-slot counts, not signed t-polynomials."""
from fractions import Fraction as F
from itertools import permutations
from collections import defaultdict
from functools import lru_cache
from math import comb

def conv(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): z[i+j]+=x*y
    return z

def add(a,b):
    assert len(a)==len(b)
    return [x+y for x,y in zip(a,b)]

def hulls(q,D,depth):
    def pref(p): return tuple(sum(p[:i]) for i in range(1,q))
    @lru_cache(None)
    def combine(A,B):
        out=set()
        for p in A:
            for b in B:
                for r in set(permutations(b)):
                    w=sorted(((D-x)*(D-y) for x,y in zip(p,r)),reverse=True)
                    s=sum(w); z=[(D*x+s-1)//s for x in w[:-1]]
                    z.append(D-sum(z)); assert z[-1]>=0 and all(x>=y for x,y in zip(z,z[1:]))
                    out.add(tuple(z))
        keep=[]; pre=[]
        for p in sorted(out,key=pref,reverse=True):
            v=pref(p)
            if not any(all(x>=y for x,y in zip(u,v)) for u in pre):
                keep.append(p); pre.append(v)
        return tuple(sorted(keep))
    def uniform_on(c):
        z=[(D+c-1)//c]*(c-1)+[D-((D+c-1)//c)*(c-1)]+[0]*(q-c)
        assert min(z)>=0 and sum(z)==D
        # Four-color 3-list exact author's choice uses 3334,3333,3333,0;
        # use most balanced integer majorant (prefix ceilings).
        z=[D//c+int(i<D%c) for i in range(c)]+[0]*(q-c)
        assert all(sum(z[:i])*c>=min(i,c)*D for i in range(q+1))
        return (tuple(z),)
    U=uniform_on(q); H={uniform_on(q-b):[comb(2,b) if a==b else 0 for a in range(3)] for b in range(3)}
    M=2; results=[(M,H)]
    for d in range(depth):
        br={A:[0]+p for A,p in H.items()}
        br[U]=add(br[U],[comb(M,i) for i in range(M+1)]+[0])
        M=2*(M+1); nxt=defaultdict(lambda:[0]*(M+1))
        bs=list(br.items())
        for i,(A,x) in enumerate(bs):
            for j,(B,y) in enumerate(bs[i:],i):
                z=conv(x,y); k=combine(A,B)
                nxt[k]=add(nxt[k],[a*(1 if i==j else 2) for a in z])
        H=dict(nxt); assert [sum(v[i] for v in H.values()) for i in range(M+1)]==[comb(M,i) for i in range(M+1)]
        results.append((M,H))
    return results

def integrated(q,D,left,right):
    M,A=left;N,B=right; tot=0;mass=0
    for p,w in A.items():
        for r,v in B.items():
            dot=min(sum(x*y for x,y in zip(a,reversed(b))) for a in p for b in r)
            x=(F(1,q)-F(dot,D*D))*F(q,q-1); assert x>=0
            beta=sum(F(c,(M+N+1)*comb(M+N,i)) for i,c in enumerate(conv(w,v)) if c)
            mass+=beta; tot+=beta*(x-x*x/2+x*x*x/3)
    assert mass==1
    return tot

def expupper(x):
    assert 0<=x<1
    return 1+x+x*x/(2*(1-x))

if __name__=='__main__':
    for q,D,dep,checks in [(4,10000,3,[(1,1,F(1023,1000)),(1,2,F(77,76)),(2,2,F(10071,10000)),(2,3,F(237,236))]),(5,60000,1,[(0,1,F(10201,10000)),(1,1,F(10052,10000))])]:
        H=hulls(q,D,dep)
        print(q,[(M,len(h),sum(map(len,h))) for M,h in H])
        for r,s,f in checks:
            x=integrated(q,D,H[r],H[s]); assert expupper(x)<f
            print(q,r,s,x,'PASS',f)
