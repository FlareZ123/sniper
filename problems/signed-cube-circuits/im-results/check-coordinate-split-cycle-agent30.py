#!/usr/bin/env python3
from fractions import Fraction as Q
from itertools import product,combinations
from collections import Counter
from pathlib import Path
import importlib.util
spec=importlib.util.spec_from_file_location('tree',Path(__file__).with_name('check-coordinate-tree-circuits-agent30.py'))
tree=importlib.util.module_from_spec(spec);spec.loader.exec_module(tree)
partitions,direct=tree.partitions,tree.direct

def solve(A,b):
    n=len(A);M=[[Q(x) for x in r]+[Q(y)] for r,y in zip(A,b)]
    for i in range(n):
        j=next((j for j in range(i,n) if M[j][i]),None)
        if j is None:return
        M[i],M[j]=M[j],M[i];a=M[i][i];M[i]=[x/a for x in M[i]]
        for j in range(n):
            if j!=i and M[j][i]:
                a=M[j][i];M[j]=[x-a*y for x,y in zip(M[j],M[i])]
    return [r[-1] for r in M]

def split_enum(n,edges,weights):
    w=[x*x for x in weights];inc=[[k for k,e in enumerate(edges) if i in e] for i in range(n)]
    seen=set();out=Counter()
    for ps in product(*(list(partitions(s)) for s in inc)):
        blocks=[];who={}
        for i,p in enumerate(ps):
            for b in p:
                h=len(blocks);blocks.append((i,b))
                for e in b:who[i,e]=h
        adj=[[] for b in blocks]
        for k,(i,j) in enumerate(edges):
            u,v=who[i,k],who[j,k];adj[u].append(v);adj[v].append(u)
        sign=[0]*len(blocks);comp=[-1]*len(blocks);g=0;ok=True
        for h in range(len(blocks)):
            if sign[h]:continue
            stack=[h];sign[h]=1;comp[h]=g
            while stack and ok:
                a=stack.pop()
                for b in adj[a]:
                    if not sign[b]:sign[b]=-sign[a];comp[b]=g;stack.append(b)
                    elif sign[b]==sign[a]:ok=False;break
            if not ok:break
            g+=1
        if not ok or g>n:continue
        W=[[0]*g for _ in range(n)]
        for h,(i,b) in enumerate(blocks):
            W[i][comp[h]]+=sign[h]*sum(w[edges[k][0]^edges[k][1]^i] for k in b)
        for K in combinations(range(n),g):
            v=solve([W[i] for i in K],[1]*g)
            if v is None or not all(v):continue
            values=[[] for _ in range(n)]
            for h,(i,b) in enumerate(blocks):values[i].append(sign[h]*v[comp[h]])
            if any(len(set(r))<len(r) for r in values):continue
            key=tuple(sign[who[i,k]]*v[comp[who[i,k]]] for k,(i,j) in enumerate(edges))
            if key in seen:continue
            seen.add(key)
            miss=sum(sum(a*b for a,b in zip(row,v))==1 for row in W)
            miss+=sum(len(b)*(len(b)-1)//2 for _,b in blocks)
            out[miss]+=1
    return out

def cycle_enum(weights):
    n=len(weights);w=[a*a for a in weights];seen=set();out=Counter()
    for pat in product(range(4),repeat=n):
        vals=[None]*n
        for i,k in enumerate(pat):
            if k==3:
                x=Q(1,w[(i-1)%n]+w[(i+1)%n]);vals[i]=x;vals[(i-1)%n]=-x
        def forward(i,x):
            return -x if pat[i]&1 else (w[(i-1)%n]*x+1)/w[(i+1)%n]
        def backward(i,y):
            return -y if pat[i]&1 else (w[(i+1)%n]*y-1)/w[(i-1)%n]
        if all(pat) and 3 not in pat:
            a,b=Q(1),Q(0)
            for i in list(range(1,n))+[0]:
                b0=forward(i,Q(0));a0=forward(i,Q(1))-b0
                a,b=a0*a,a0*b+b0
            if a==1:continue
            vals[0]=b/(1-a)
        changed=True;valid=True
        while changed:
            changed=False
            for i,k in enumerate(pat):
                if not k:continue
                j=(i-1)%n
                if vals[j] is not None:
                    y=forward(i,vals[j])
                    if vals[i] is None:vals[i]=y;changed=True
                    elif vals[i]!=y:valid=False;break
                elif vals[i] is not None:vals[j]=backward(i,vals[i]);changed=True
            if not valid:break
        if not valid or not all(vals):continue
        actual=tuple(int(vals[i]==-vals[(i-1)%n])+2*int(w[(i+1)%n]*vals[i]-w[(i-1)%n]*vals[(i-1)%n]==1) for i in range(n))
        if actual!=pat:continue
        key=tuple(vals)
        assert key not in seen;seen.add(key)
        out[sum(k.bit_count() for k in pat)]+=1
    return out

def cycle_dp(n):
    H=[h for h in range(-2*n,2*n+1) if h];Hs=set(H)
    def typ(x,y):return int(y==-x)+2*int(y==x+2)
    ans=Counter();gap_counts=Counter()
    for first in H:
        D=Counter({(first,False,0,0):1})
        G=Counter({(first,False,0,0):1})
        for _ in range(1,n):
            N=Counter();J=Counter()
            for (x,p,r,d),c in D.items():
                for y in {-x,x+2}&Hs:
                    t=typ(x,y);N[y,p or t==3,r^(t&1),d+t.bit_count()]+=c
            for (x,p,d,g),c in G.items():
                for y in H:
                    t=typ(x,y)
                    if t:J[y,p or t==3,d+t.bit_count(),g]+=c
                    elif p:J[y,False,d,g+1]+=c
            D,G=N,J
        for (x,p,r,d),c in D.items():
            t=typ(x,first)
            if t and (p or t==3 or r^(t&1)):ans[d+t.bit_count()]+=c
        for (x,p,d,g),c in G.items():
            if p and not typ(x,first):gap_counts[d,g+1]+=c
    for (d,g),c in gap_counts.items():
        assert n*c%g==0
        ans[d]+=n*c//g
    return ans

if __name__=='__main__':
    fs=[(4,[(0,1),(1,2),(2,3),(0,3)]),(5,[(0,1),(1,2),(2,3),(3,4),(0,4)]),(5,[(0,1),(1,2),(2,3),(0,3),(0,4)]),(6,[(0,1),(1,2),(2,3),(3,4),(0,4),(1,5)]),(5,[(0,2),(0,3),(0,4),(1,2),(1,3),(1,4)]),(6,[(0,1),(0,2),(0,3),(1,4),(2,4),(3,5),(4,5)]),(6,[(0,1),(1,2),(2,3),(3,4),(4,5),(0,5),(0,3)])]
    for n,E in fs:
        for w in [[1]*n,list(range(1,n+1))]:
            P=split_enum(n,E,w);R=direct(n,E,w);assert P==R,(n,E,w,P,R)
            print('split',E,w,sum(P.values()),dict(sorted(P.items())),flush=True)
    for n in range(4,8):
        e=[tuple(sorted((i,(i+1)%n))) for i in range(n)]
        for w in [[1]*n,list(range(1,n+1)),[1+(i%2) for i in range(n)]]:
            P=cycle_enum(w);R=direct(n,e,w);assert P==R,(n,w,P,R)
            if w==[1]*n:assert P==cycle_dp(n),(n,P,cycle_dp(n))
            print('cycle',n,w,sum(P.values()),dict(sorted(P.items())),flush=True)
    for n in range(4,11):
        P=cycle_dp(n);print('DP',n,sum(P.values()),dict(sorted(P.items())),flush=True)
