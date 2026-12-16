#!/usr/bin/env python3
"""Exact finite diagnostics of all-digit dominance and the least-period orbit.
The analytic manuscript is independent of these finite tests.
"""
from itertools import product, combinations

def greedy(t):
    return len(t)>=2 and t[0]>0 and t[-1]>0 and all(
        t[h:] <= t[:len(t)-h] for h in range(1,len(t)))

def check(t,depth=30):
    m=len(t);p,s=t[0],t[-1];d=m-1
    D=t[:-1]+(p+s,)
    phi=[(0,)*v+((i+1,) if i<d else ()) for i,v in enumerate(t)]
    lens=[1]*m;P=[1];B=[0]*m;J=[-1]
    pairs=list(combinations(range(m),2));q={ab:0 for ab in pairs}
    ell=next(l for l in range(1,d+1) if t[l:d]==t[:d-l])
    cycle=t[1:ell]+t[:1];Q=[0]
    state=(0,1);seen={};rewards=[]
    def step(a,b):
        x,y=D[a],D[b]
        if x==y:return (a+1,b+1)
        return (0,a+1) if x<y else (0,b+1)
    while state not in seen:
        seen[state]=len(rewards)
        a,b=state;rewards.append(min(D[a],D[b]));state=step(a,b)
    pre=seen[state];per=len(rewards)-pre
    for i in range(pre+per*ell):
        v=rewards[i] if i<pre else rewards[pre+(i-pre)%per]
        assert v==cycle[i%ell],(t,i,v,cycle)
    for n in range(1,depth+1):
        prev=lens;lens=[sum(prev[x] for x in v) for v in phi]
        P.append(lens[0]);assert max(lens)==P[-1]
        cand=[D[a]*P[n-1]+B[a+1] if a<d else p*P[n-1]+B[0] for a in range(m)]
        # Bellman maximum: compare exact advance and every feasible reset.
        for a in range(m):
            vals=[c*P[n-1]+B[0 if c<D[a] else a+1] for c in range(min(p,D[a])+1)]
            assert cand[a]==max(vals),(t,a,n,cand[a],vals)
        B=cand;J.append(B[0]-P[n])
        assert J[n]<=min(lens)-1
        assert J[n]==(-1 if n<m else (p-s+1)*P[n-m]+J[n-m])
        if n>=m:assert J[n]<=P[n-m+1]-1
        nxt={}
        for a,b in pairs:
            nxt[a,b]=min(D[a],D[b])*P[n-1]+q[step(a,b)]
            assert nxt[a,b]>=min(lens[a],lens[b])-1
        q=nxt;Q.append(q[0,1])
        assert J[n]<=Q[n]
        assert Q[n]==sum(cycle[j%ell]*P[n-1-j] for j in range(n))
        for a in range(1,m):
            L=m-a
            assert B[a]-lens[a]==(-1 if n<L else (p-s+1)*P[n-L]+J[n-L])
            assert B[a]-lens[a]<=P[n]-1
            if p==s==1 and t[a-1]==1:assert B[a]-lens[a]<=Q[n],(t,a,n)

if __name__=='__main__':
    count=zero=0
    for p,maxm in [(1,10),(2,7),(3,6)]:
        for m in range(2,maxm+1):
            for inner in product(range(p+1),repeat=m-2):
                for s in range(1,p+1):
                    t=(p,)+inner+(s,)
                    if not greedy(t):continue
                    check(t);count+=1;zero+=0 in t
    print('PASS',count,'greedy tuples, including',zero,'with zeros; depth 30')
