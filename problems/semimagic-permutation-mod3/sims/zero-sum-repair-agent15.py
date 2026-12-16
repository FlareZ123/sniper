#!/usr/bin/env python3
"""Exact hybrid-lift regression. Python 3 + NetworkX; see all-order proof."""
from importlib.machinery import SourceFileLoader
from pathlib import Path
from random import Random
from itertools import product
from collections import Counter
import networkx as nx
old=SourceFileLoader("old",str(Path(__file__).with_name("zero-sum-sharp-agent15.py"))).load_module()
check,counts,transpose,neg=old.check,old.counts,old.transpose,old.neg

def hybrid(A,T,H,J,I0):
    n=len(A); S=set(range(n)); g,h,b,a=len(T),len(H),len(J),len(I0)
    rows=counts(A);cols=counts(transpose(A));cc=rows+cols
    assert all((p-q)%3==0 for p,q,z in cc)
    caps=[p//3 if z==0 else (p+2)//3 for p,q,z in cc]
    def pp(i,K,v): return sum(A[i][j]==v for j in K)
    D=sum(max(pp(i,J,1)-pp(i,J,-1)-3*caps[i],-2*pp(i,J,1)-pp(i,J,-1)) for i in S)-3*b
    assert D>0 and D%3==0 and D<=g-3*b
    d=D//3;j0=min(J)
    good=[i for i in S-I0 if all(A[i][j]==0 for j in J)]
    assert len(good)>=g+4*b
    good.sort(key=lambda i:-rows[i][2]); E=set(good[:d])
    zcap=[int(z>=2) for p,q,z in cc]
    for i in E:
        p,q,z=rows[i];caps[i]-=2
        assert caps[i]>=0 and caps[i]+zcap[i]+2<=(p+2*z-1)//3
    p,q,z=cols[j0]; assert caps[n+j0]+zcap[n+j0]+2*d<=(p+2*z-1)//3
    G=nx.DiGraph();s,t=6*n,6*n+1;G.add_nodes_from(range(t+1));tot=0
    def add(x,y,c):
        if c>0:G.add_edge(x,y,capacity=c)
    for i,(p,q,z) in enumerate(cc):
        v=i%n;supply=(p-q-3)//3*(1 if i<n else -1)
        if i in E:supply-=1
        if i==n+j0:supply+=d
        if supply>0:add(s,i,supply);tot+=supply
        else:add(i,t,-supply)
        if i<n:add(i,2*n+v,caps[i]);add(4*n+v,i,zcap[i])
        else:add(3*n+v,i,caps[i]);add(i,5*n+v,zcap[i])
    for i,j in product(range(n),repeat=2):
        if A[i][j]==1:add(2*n+i,3*n+j,1)
        elif A[i][j]==-1:add(n+j,i,1)
        elif rows[i][2]>=2 and cols[j][2]>=2:add(5*n+j,4*n+i,1)
    val,fl=nx.maximum_flow(G,s,t)
    assert val==tot,(n,g,a,h,b,tot-val)
    B=[r[:] for r in A]
    for i in E:B[i][j0]-=3
    for i,j in product(range(n),repeat=2):
        if fl[2*n+i].get(3*n+j):B[i][j]-=3
        if fl[n+j].get(i):B[i][j]+=3
        if fl[5*n+j].get(4*n+i):B[i][j]+=3
    assert all(sum(x)==3 and sum(-min(0,v) for v in x)<=2*(n//3) for x in B+transpose(B))
    assert all((B[i][j]-A[i][j])%3==0 for i,j in product(range(n),repeat=2))
    return d

def planted(n,g,a,h,b,rng,density):
    assert a>=g and a%3==1 and b%3==1 and h>=3*a and h<=n-b-1 and g%3==0 and h%3==0
    A=[[None]*n for _ in range(n)]
    for i in range(g):A[i]=[1]*b+[-1]*(n-b)
    for i in range(n):
        for j in range(b,b+h):A[i][j]=-1 if i<a else 1
    for i in range(g,n):
        for j in range(b):A[i][j]=0
    for i in range(g,n-1):
        for j in range(b+h,n-1):A[i][j]=rng.choice([-1,1]) if rng.random()<density else 0
        A[i][-1]=(-sum(v for v in A[i][:-1] if v is not None)+1)%3-1
    for j in range(b+h,n):A[-1][j]=(-sum(A[i][j] for i in range(n-1))+1)%3-1
    assert all(sum(x)%3==0 for x in A+transpose(A))
    return A

if __name__=="__main__":
    rng=Random(739234);C=Counter()
    for n in [26,29,35,50,80,101,149]:
        for trial in range(25 if n<100 else 10):
            b=rng.choice([1,4]) if n>=50 else 1
            g=3*(b+1)+3*rng.randrange(max(1,(n//3-3*(b+1))//6));a=g+1
            if 3*a+3>n-b-1:continue
            h=rng.randrange(3*a+3,n-b,3)
            A=planted(n,g,a,h,b,rng,rng.random())
            f,_=check(A);v,_=check(neg(A))
            if f or v:C["original succeeds"]+=1;continue
            hybrid(A,set(range(g)),set(range(b,b+h)),set(range(b)),set(range(a)))
            C["hybrid succeeds"]+=1
        print(n,C,flush=True)
    for n in [26,29,50,101,200,401]:
        A=[[0]*n for _ in range(n)]
        for i in range(6):A[i]=[1]+[-1]*(n-1)
        for i in range(n):
            for j in range(1,25):A[i][j]=-1 if i<7 else 1
        assert not check(A)[0] and not check(neg(A))[0]
        if n>=101:assert not check(A,negative=True)[0] and not check(neg(A),negative=True)[0]
        d=hybrid(A,set(range(6)),set(range(1,25)),{0},set(range(7)))
        print("sparse",n,"repaired",d,flush=True)
