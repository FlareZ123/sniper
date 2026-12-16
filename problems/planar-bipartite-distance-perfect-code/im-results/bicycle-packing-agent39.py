#!/usr/bin/env python3
"""Diagnostics for strengthened colored-path rigidity and bicycle packing."""
from itertools import combinations,product
from math import gcd
from collections import Counter
import importlib.util
from pathlib import Path
import random

def load(name,file):
    spec=importlib.util.spec_from_file_location(name,Path(__file__).with_name(file))
    mod=importlib.util.module_from_spec(spec);spec.loader.exec_module(mod);return mod

B=load('bicycle','bicycle-spectrum-agent39.py')
stable,bipartition,kernel,layered,random_regular,forward=(getattr(B,x) for x in ('stable','bipartition','kernel','layered','random_regular','forward'))

def forward_any(M,t,k=3):
    assert M>=3 and M%2 and 1<=t<M and gcd(M,t)==1
    return [k]+[k-1 if (i*t)%M<=M//2 else 1 for i in range(1,M)]+[0]

def marked_path(f,colors,k):
    A=[[] for _ in f]
    for i,c in enumerate(colors):
        A[i].extend([(i+1,c)]*f[i]);A[i+1].extend([(i,c)]*(k-f[i+1]))
    return A

def ring_links(f,k):
    return tuple(i for i in range(len(f)-1) if f[i]==k-1 and f[i+1]==1)

def check_words():
    n=0
    for M in range(3,44,2):
        for t in range(1,M):
            if gcd(t,M)!=1:continue
            f=forward_any(M,t);R=ring_links(f,3)
            assert len(R)==(t if t<=M//2 else M-t-1)
            subsets=[z for s in range(1,len(R)+1) for z in combinations(R,s)] if len(R)<=8 else [(i,) for i in R]+list(zip(R,R[1:]))+([R] if R else [])
            for S in subsets:
                c=[int(i in S) for i in range(M)]
                assert len(set(stable(marked_path(f,c,3),[i%2 for i in range(M+1)])))==M+1
                n+=1
    rng=random.Random(310391);m=0
    for _ in range(1000):
        M=2*rng.randrange(1,151)+1;t=rng.choice([j for j in range(1,M) if gcd(j,M)==1]);k=rng.choice([3,4,5,6])
        f=forward_any(M,t,k);c=[rng.randrange(4) for i in range(M)]
        if len(set(c))==1:continue
        assert len(set(stable(marked_path(f,c,k),[i%2 for i in range(M+1)])))==M+1;m+=1
    print('marked subsets',n,'random nonconstant markings',m,flush=True)

def decode(G,C,k,E,y):
    n=len(G);adj=[[] for _ in G]
    for (u,v),a in zip(E,y):adj[u].append((v,a));adj[v].append((u,a))
    col=stable(adj,C);classes=sorted(set(col));reps={a:col.index(a) for a in classes}
    Q={a:{col[w] for w in G[reps[a]]} for a in classes}
    if any(a in Q[a] or len(Q[a]) not in (1,2) for a in classes):return None
    endpoints=[a for a in classes if len(Q[a])==1]
    if len(endpoints)!=2 or C[reps[endpoints[0]]]==C[reps[endpoints[1]]]:return None
    path=[next(a for a in endpoints if C[reps[a]]==0)]
    while True:
        N=Q[path[-1]]-set(path)
        if not N:break
        if len(N)!=1:return None
        path.append(next(iter(N)))
    if len(path)!=len(classes):return None
    M=len(path)-1
    if M<3 or M%2!=1:return None
    typ={a:i for i,a in enumerate(path)};z=tuple(typ[a] for a in col)
    f=[sum(z[w]==i+1 for w in G[reps[a]]) for i,a in enumerate(path)];R=ring_links(f,k)
    if not R:return None
    t=len(R) if f[1]==k-1 else M-len(R)-1
    if not 1<=t<M or gcd(M,t)!=1 or f!=forward_any(M,t,k):return None
    if not all(sum(z[w]==z[v]+1 for w in G[v])==f[z[v]] and
               sum(z[w]==z[v]-1 for w in G[v])==k-f[z[v]] for v in range(n)):return None
    labels={}
    for (u,v),a in zip(E,y):
        i=min(z[u],z[v]);assert abs(z[u]-z[v])==1
        if i not in R and a:return None
        if i in labels and labels[i]!=a:return None
        labels[i]=a
    if not any(labels.values()):return None
    return M,t,z

def enumerate_markers(G,p,dim=None,cutoff=13):
    C=bipartition(G);B=kernel(G,p);beta=len(B);k=len(G[0]);E=[(u,v) for u,row in enumerate(G) if C[u]==0 for v in row]
    if dim is not None:B=B[:dim]
    if p**len(B)>2**cutoff:return None,beta
    out=Counter()
    for a in product(range(p),repeat=len(B)):
        if not any(a):continue
        q=[sum(x*b[v] for x,b in zip(a,B))%p for v in range(len(G))]
        y=tuple((q[v]-q[u])%p for u,v in E)
        z=decode(G,C,k,E,y)
        if z is not None:out[z]+=1
    if dim is None:
        for (M,t,z),count in out.items():
            r=t if t<=M//2 else M-t-1
            assert count==p**r-1,(M,t,count,r)
        assert sum(out.values())<=p**beta-1
    return out,beta

def check_graphs():
    rng=random.Random(314159);graphs=[];witnesses=0
    for k,p in [(3,2),(4,3),(5,2)]:
        for h in range(1,7):
            for t in range(1,h+1):
                if gcd(t,2*h+1)!=1:continue
                G,z=layered(h,t,k)
                if len(G)>200:continue
                C=bipartition(G);E=[(u,v) for u,row in enumerate(G) if C[u]==0 for v in row];R=ring_links(forward(h,t,k),k)
                for i in R:
                    y=tuple(int(min(z[u],z[v])==i) for u,v in E)
                    assert decode(G,C,k,E,y)==(2*h+1,t,z);witnesses+=1
                if len(G)<=100:graphs.append((G,p))
        for n in range(k,k+7):
            for _ in range(4):graphs.append((random_regular(n,k,rng),p))
    graph=load('switch','nearhalf-switch-agent39.py').graph
    for n in range(1,4):
        V,E=graph(n);G=[[] for _ in V]
        for u,v in E:G[u].append(v);G[v].append(u)
        graphs.append((G,2))
    full=states=hits=skips=0
    for G,p in graphs:
        out,beta=enumerate_markers(G,p,cutoff=12)
        if out is None:skips+=1;continue
        full+=1;states+=len(out)
        for r0 in range(1,beta+1):
            if not any((t if t<=M//2 else M-t-1)>=r0 for M,t,z in out):continue
            got,b=enumerate_markers(G,p,dim=beta-r0+1,cutoff=12)
            want={s for s in out if (s[1] if s[1]<=s[0]//2 else s[0]-s[1]-1)>=r0}
            assert want=={s for s in got if (s[1] if s[1]<=s[0]//2 else s[0]-s[1]-1)>=r0}
            hits+=1
    print('single-ring witness decodes',witnesses,'full enumerations',full,'states',states,'subspace hitting tests',hits,'skips',skips,flush=True)

if __name__=='__main__':
    check_words();check_graphs()
