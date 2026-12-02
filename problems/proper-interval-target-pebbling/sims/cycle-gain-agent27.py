#!/usr/bin/env python3
"""Exact signed cycle optimum, all integer move costs q>=2; standard library."""
from functools import lru_cache
from random import Random

def phi(b,q):return b//q if b>=0 else q*b
def inv(z,q):return q*z if z>=0 else -((-z)//q)
def ceildiv(x,y):return -((-x)//y)

def path_balance(s,k,q,leaf_a,leaf_b,root_a,root_b):
    z=s[-1]+leaf_b+leaf_a*k
    for i in range(len(s)-2,0,-1):z=s[i]+phi(z,q)
    return s[0]+root_b-root_a*k+phi(z,q)

def optimize(s,U,q,leaf_a,leaf_b,root_a,root_b):
    assert leaf_a in (1,q) and root_a>0
    n=len(s);ts={0,U+1};base=s[-1]+leaf_b
    for i in range(1,n):
        z=0
        for j in range(i,n-1):z=inv(z-s[j],q)
        k=ceildiv(z-base,leaf_a)
        if 0<k<=U:ts.add(k)
    ts=sorted(ts);best=None;arg=None
    for l,end in zip(ts,ts[1:]):
        r=end-1;a=int(leaf_a==q);ell=bs=0;c=base
        for i in range(n-2,-1,-1):
            v=q**a*((l+bs)//q**ell)+c
            if v<0:a+=1;c*=q
            elif a:a-=1;c//=q
            else:bs+=c*q**ell;ell+=1;c=0
            c+=s[i]
        m=q**ell;kfirst=l+((-l-bs)%m);klast=r-((r+bs)%m)
        cand={l,r}
        if kfirst<=r:cand.add(kfirst)
        if klast>=l:cand.add(klast)
        for k in cand:
            score=q**a*((k+bs)//m)+c+root_b-root_a*k
            assert score==path_balance(s,k,q,leaf_a,leaf_b,root_a,root_b)
            if best is None or score>best:best,arg=score,k
    return best,arg

def gain(s,q=2):
    assert len(s)>=3 and q>=2
    P=sum(max(0,x) for x in s);D=sum(max(0,-x) for x in s)
    U=P+q**(len(s)-1)*D
    # Root 0, last n-1; delete their edge. Either 0->last k times,
    # or last->0 U-k times. Return max signed root balance, direction, count.
    a,k=optimize(s,U,q,1,0,q,0)
    b,z=optimize(s,U,q,q,-q*U,1,U)
    return (a,1,k) if a>=b else (b,-1,U-z)

def cycle(C,D,q=2):return gain([c-d for c,d in zip(C,D)],q)[0]>=0

def brute(n,E,D,q=2):
    g=[[] for _ in range(n)]
    for u,v in E:g[u].append(v);g[v].append(u)
    @lru_cache(None)
    def go(C):
        if all(a>=b for a,b in zip(C,D)):return True
        if sum(C)<=sum(D):return False
        for u in range(n):
            if C[u]<q:continue
            v=list(C);v[u]-=q
            for w in g[u]:
                v[w]+=1
                if go(tuple(v)):return True
                v[w]-=1
        return False
    return go

def tuples(n,total):
    if n==0:
        if total==0:yield ()
    else:
        for j in range(total+1):
            for tail in tuples(n-1,total-j):yield (j,)+tail

def upto(n,total):
    for p in range(total+1):yield from tuples(n,p)

def check():
    rng=Random(271630);checks=0
    for q in (2,3,4):
        for n in range(3,10):
            E=[(i,(i+1)%n) for i in range(n)]
            for j in range(150):
                C=[0]*n;D=[0]*n
                for i in range(rng.randrange(12)):C[rng.randrange(n)]+=1
                for i in range(rng.randrange(8)):D[rng.randrange(n)]+=1
                C=tuple(C);D=tuple(D)
                assert cycle(C,D,q)==brute(n,E,D,q)(C),(q,n,C,D)
                checks+=1
    print('random cycles',checks,'PASS')
    checks=0
    for n in range(3,6):
        E=[(i,(i+1)%n) for i in range(n)];allc=list(upto(n,6))
        for D in allc:
            go=brute(n,E,D)
            for C in allc:
                if sum(C)<sum(D):continue
                assert cycle(C,D)==go(C),(n,C,D)
                checks+=1
        print('exhaustive cycle n=',n,'cumulative',checks,'PASS',flush=True)
    for n in (3,10,50,100):
        for _ in range(20):
            s=[rng.randrange(-(1<<128),1<<128) for i in range(n)];q=rng.randrange(2,20)
            a,d,k=gain(s,q);assert k>=0
    for n in range(3,15):
        for _ in range(1000):
            s=[rng.randrange(-20,21) for i in range(n)];U=rng.randrange(100);q=rng.randrange(2,6)
            for args in [(1,0,q,0),(q,-q*U,1,U)]:
                a,k=optimize(s,U,q,*args);assert a==max(path_balance(s,i,q,*args) for i in range(U+1))
    print('80 large binary rooted optima and 24000 exact max checks PASS')
    # Cactus chain of cycles sharing cut vertex 2, bridge at 4 to vertex 5.
    E=[(0,1),(1,2),(2,0),(2,3),(3,4),(4,2),(4,5)]
    for q in (2,3,4):
        for _ in range(1000):
            C=[0]*6;D=[0]*6
            for i in range(rng.randrange(12)):C[rng.randrange(6)]+=1
            for i in range(rng.randrange(8)):D[rng.randrange(6)]+=1
            s=[c-d for c,d in zip(C,D)];s[4]+=phi(s[5],q);s[2]+=gain([0,s[3],s[4]],q)[0]
            assert (gain(s[:3],q)[0]>=0)==brute(6,E,tuple(D),q)(tuple(C)),(q,C,D,s)
    print('3000 cactus block composition checks PASS')
if __name__=='__main__':check()
