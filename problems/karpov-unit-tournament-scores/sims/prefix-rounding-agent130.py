"""Exact rational endpoint-prefix rounding and unit-profile checker."""
from fractions import Fraction as F
from itertools import permutations
from collections import defaultdict
import random
import sympy as sp

def rank_round(n,s,edges):
    W=defaultdict(F)
    for a,b,i,w in edges:
        w=F(w); assert 0<=a<n and 0<=b<n and 0<=i<n and a+b==s[i] and w>=0
        W[min(a,b),max(a,b),i]+=w
    es=[e for e,w in sorted(W.items()) if w]; w=[W[e] for e in es]
    assert len(s)==n and all(s[i]<s[i+1] for i in range(n-1))
    assert all(0<x<=1 for x in w)
    def colors():
        return [sum(x for (a,b,i),x in zip(es,w) if i==j) for j in range(n)]
    def prefixes():
        return [sum(x*(int(a<=k)+int(b<=k)) for (a,b,i),x in zip(es,w)) for k in range(n)]
    assert colors()==[1]*n and prefixes()==[2*(k+1) for k in range(n)]
    def move(A,I):
        Z=sp.Matrix(A).nullspace(); assert Z
        u=[F(int(z.p),int(z.q)) for z in Z[0]]
        t=min(((1-w[j])/v if v>0 else -w[j]/v) for j,v in zip(I,u) if v)
        assert t>0
        for j,v in zip(I,u): w[j]+=t*v
        assert all(0<=w[j]<=1 for j in I) and any(w[j] in (0,1) for j in I)
    I=[j for j,x in enumerate(w) if 0<x<1]
    while sum(x>0 for x in w)>2*n-1:
        A=[[int(es[j][2]==i) for j in I] for i in range(n)]
        A += [[int(es[j][0]==a)+int(es[j][1]==a) for j in I] for a in range(n)]
        move(A,I); I=[j for j,x in enumerate(w) if 0<x<1]
    m0=len(I); T=0
    assert colors()==[1]*n and prefixes()==[2*(k+1) for k in range(n)]
    while I:
        m=len(I); T+=1; old=prefixes()
        cols=sorted(set(es[j][2] for j in I))
        occ=sorted((es[j][side],j,side) for j in I for side in range(2))
        A=[[int(es[j][2]==c) for j in I] for c in cols]
        for k in range(0,len(occ)-7,8):
            counts=defaultdict(int)
            for _,j,_ in occ[k:k+8]: counts[j]+=1
            A.append([counts[j] for j in I])
        assert len(A)<=3*m//4
        while sum(0<w[j]<1 for j in I)>len(A):
            Q=[k for k,j in enumerate(I) if 0<w[j]<1]
            move([[row[k] for k in Q] for row in A],[I[k] for k in Q])
        I=[j for j in I if 0<w[j]<1]
        assert len(I)<=3*m//4 and all(abs(a-b)<=4 for a,b in zip(prefixes(),old))
        assert colors()==[1]*n
    assert all(abs(x-2*(k+1))<=4*T for k,x in enumerate(prefixes()))
    chosen=[e for e,x in zip(es,w) if x==1]; assert len(chosen)==n
    occ=sorted((a,i,side) for u,v,i in chosen for side,a in enumerate((u,v)))
    rank={}
    for k,(a,i,side) in enumerate(occ):
        rank[i,side]=k//2; assert abs(rank[i,side]-a)<=2*T
    adj=defaultdict(list)
    for i in range(n):
        a,b=rank[i,0],rank[i,1]; adj[a].append((i,b)); adj[b].append((i,a))
    assert all(len(adj[j])==2 for j in range(n))
    P=[-1]*n; Q=[-1]*n; seen=set()
    for start in range(n):
        cur=start
        while True:
            cand=[(i,b) for i,b in adj[cur] if i not in seen]
            if not cand: break
            i,b=cand[0]; seen.add(i); P[i]=cur; Q[i]=b; cur=b
        assert cur==start
    C=list(reversed(range(n)))
    assert sorted(P)==sorted(Q)==sorted(C)==list(range(n))
    actual=[]
    for i in range(n):
        wins=0
        for j in range(n):
            if j==i: continue
            votes=(P[i]>P[j])+(Q[i]>Q[j])+(C[i]>C[j])
            assert 0<votes<3; wins+=votes==2
        assert wins==P[i]+Q[i]+C[i]-(n-1)
        assert abs(wins-(s[i]-i))<=4*T
        actual.append(wins)
    return P,Q,C,actual,T,m0

def test():
    rng=random.Random(20261213); trials=nontrivial=maxerr=maxT=0
    for n in range(3,9):
        groups=defaultdict(set)
        for p in permutations(range(n)):
            E=tuple(sorted((min(a,b),max(a,b)) for a,b in enumerate(p)))
            s=tuple(sorted(a+b for a,b in E))
            if len(set(s))==n: groups[s].add(E)
        eligible=[(s,sorted(E)) for s,E in groups.items() if len(E)>1]
        for s,ms in rng.sample(eligible,min(len(eligible),150)):
            m=rng.randint(2,min(len(ms),6)); sources=rng.sample(ms,m)
            nums=[rng.randint(1,9) for _ in sources]; den=sum(nums)
            edges=[(a,b,s.index(a+b),F(num,den)) for E,num in zip(sources,nums) for a,b in E]
            P,Q,C,w,T,m0=rank_round(n,s,edges)
            trials+=1; nontrivial+=T>0; maxT=max(maxT,T)
            maxerr=max(maxerr,max(abs(w[i]-(s[i]-i)) for i in range(n)))
    print(dict(trials=trials,nontrivial=nontrivial,max_stages=maxT,max_score_error=maxerr))
if __name__=='__main__': test()
