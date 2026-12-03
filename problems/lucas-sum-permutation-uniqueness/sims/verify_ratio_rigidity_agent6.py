"""Diagnostic replay for ratio-rigidity-agent6.md.
Finite tests only; all stated theorems have analytic proofs.
"""
import random
from bisect import bisect_right
from functools import lru_cache

def greedy(S,k):
    p=[0]*(k+1)
    while k:
        F=max(s for s in S if s<=2*k)
        assert F>k
        t=F-k-1
        for x in range(t+1,k+1): p[x]=F-x
        k=t
    return p

def edges(S,p):
    k=len(p)-1
    return [set()]+[{p[s-x] for s in S if 1<=s-x<=k and s-x!=p[x]} for x in range(1,k+1)]

def cycle(E):
    n=len(E)-1; deg=[0]*(n+1)
    for e in E:
        for y in e: deg[y]+=1
    q=[x for x in range(1,n+1) if deg[x]==0]; c=0
    while q:
        x=q.pop(); c+=1
        for y in E[x]:
            deg[y]-=1
            if deg[y]==0:q.append(y)
    return c<n

def uniq_recursive(S,k):
    @lru_cache(None)
    def v(T,k,B):
        if k==0:return True
        j=bisect_right(T,2*k)-1; F=T[j]; t=F-1-k
        assert F>k
        if j and T[j-1]>k:return False
        if F in B:return False
        D=[F-s for s in T if s<=k]; reach={0}; Q=set()
        if D:
            for m in range(1,(F-2)//min(D)+1):
                reach={x+d for x in reach for d in D if x+d<=F-2}
                if m>=2:Q|={F-x for x in reach}
                if not reach:break
        T1=tuple(sorted({s for s in T if s<=2*t}|{q for q in Q if q<=2*t}))
        B1=tuple(sorted({s for s in B if s<=2*t}|{q for q in Q if q<=2*t}))
        return v(T1,t,B1)
    return v(tuple(S),k,())

def blocks(S,k):
    out=[]
    while k:
        j=bisect_right(S,2*k)-1; out.append(j); k=S[j]-1-k
    return out

def critical():
    rng=random.Random(6061203); count=unique=0
    for m in range(2,7):
        lo,hi=1.5,2.
        for _ in range(60):
            r=(lo+hi)/2
            if sum(r**(-i) for i in range(1,m+1))>1:lo=r
            else:hi=r
        r=(lo+hi)/2
        for typ in range(3):
            S=[2,4,8,16]; x=16.
            while S[-1]<5000:
                x*=r
                z=round(x)+(rng.randrange(-2,3) if typ==1 else 0)
                if typ==2:z=sum(S[-m:]) if len(S)>=m else z
                z=max(S[-1]+1,min(2*S[-1],z)); S.append(z)
            for k in range(1,min(2000,(S[-1]+1)//2)):
                ok=uniq_recursive(S,k); count+=1
                if not ok:continue
                unique+=1; I=blocks(S,k)
                for a,b in zip(I,I[1:]):
                    if a>=8+m:
                        assert 1<=a-b<=m,(m,S,k,I)
                        assert a-m-1 not in I,(m,S,k,I)
    assert (count,unique)==(29985,4689)
    print("critical grammar",count,"unique",unique)

def paired():
    cases=[(0,1),(0,-1),(1,-1),(1,2),(-2,-1),(0,0,1),(0,1,1),(0,1,2),(0,1,-1),(1,0,0,0),(1,1,0,0),(1,0,1,0),(1,0,0,1),(1,-1,0,0),(1,0,-1,0),(2,-1),(-1,2),(-1,-2),(-2,2),(-2,-1,0,1),(0,),(1,),(-2,),(-2,-2,1,1)]
    count=survivors=0
    for cs in cases:
        S=[2,4,8,16]; d=[None]*4
        while len(S)<45:
            c=cs[(len(S)-4)%len(cs)]; S.append(S[-1]+S[-2]+c); d.append(c)
        U={j:{k for k in range((S[j]+1)//2,(S[j+1]+1)//2) if uniq_recursive(S,k)} for j in (10,11)}
        for j in range(12,44):
            # Candidate generation uses the analytic high-scale inclusion.
            U[j]={S[j]-1-t for t in U[j-2] if uniq_recursive(S,S[j]-1-t)}
            count+=1
            if U[j]:assert all(d[j2]==d[j2-1] for j2 in range(j-2,j-6,-2)) or j<30
        for p in (0,1):
            if any(d[j]!=d[j-1] for j in range(24+p,44,2)):
                assert not U[42+p],(cs,p,U[42+p])
            survivors+=bool(U[42+p])
    assert (count,survivors)==(768,4)
    print("paired defect candidate scale checks",count,"surviving sampled parities",survivors)

def sharp():
    S=[2]; u=2
    while S[-1]<3000:S.extend((2*u-1,3*u-1)); u*=2
    for k in range(1,1500):
        assert (not cycle(edges(S,greedy(S,k))))==(k==1 or k in S),(k,S)
    print("sharp limsup example independent matching through 1499 PASS")

if __name__=="__main__":
    sharp()
    critical()
    paired()
