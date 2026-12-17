#!/usr/bin/env python3
"""Literal tournament differential test for modular band/SCC factorization."""
from itertools import combinations, product
from random import Random
from region_algorithm import Cyclic

def transitive(n): return tuple(tuple(i<j for j in range(n)) for i in range(n))
def cyclic(n): return tuple(tuple(0<(j-i)%n<=n//2 for j in range(n)) for i in range(n))
def matrix(n, mask):
    a=[[False]*n for _ in range(n)]
    for i,(u,v) in enumerate(combinations(range(n),2)):
        a[u][v]=bool(mask>>i&1); a[v][u]=not a[u][v]
    return tuple(map(tuple,a))
def acyclic_sets(T):
    bad=[sum(1<<i for i in (u,v,w)) for u,v,w in combinations(range(len(T)),3)
         if T[u][v] and T[v][w] and T[w][u] or T[v][u] and T[u][w] and T[w][v]]
    return {s for s in range(1<<len(T)) if all(s&b!=b for b in bad)}
def capacity(T):
    F=acyclic_sets(T); c=max(s.bit_count() for s in F)
    wc=all(s.bit_count()==c or any(s^(1<<v) in F for v in range(len(T)) if not s>>v&1) for s in F)
    return c,wc
def substitution(Q,B):
    V=[(i,v) for i,T in enumerate(B) for v in range(len(T))]
    return tuple(tuple(B[i][u][v] if i==j else Q[i][j] for j,v in V) for i,u in V)
def literal_graph(T,a,b):
    F={s for s in acyclic_sets(T) if a<=s.bit_count()<=b}; G={}
    for s in F:
        N=set()
        for u in range(len(T)):
            if s>>u&1:
                if a<b and s^(1<<u) in F:N.add(s^(1<<u))
                for v in range(len(T)):
                    if not s>>v&1 and T[u][v]:
                        t=s^(1<<u)^(1<<v)
                        if t in F:N.add(t)
            elif a<b and s^(1<<u) in F:N.add(s^(1<<u))
        G[s]=N
    return G
def reach(G,s):
    R={s}; stack=[s]
    while stack:
        for t in G[stack.pop()]:
            if t not in R:R.add(t);stack.append(t)
    return R
def sccs(G):
    rev={s:set() for s in G}
    for s,N in G.items():
        for t in N:rev[t].add(s)
    seen=set(); done=[]
    for s in G:
        if s in seen:continue
        seen.add(s);stack=[(s,iter(G[s]))]
        while stack:
            u,it=stack[-1];v=next(it,None)
            if v is None:done.append(u);stack.pop()
            elif v not in seen:seen.add(v);stack.append((v,iter(G[v])))
    labels={};comps=[]
    for s in reversed(done):
        if s in labels:continue
        l=len(comps);comp={s};labels[s]=l;stack=[s]
        while stack:
            for t in rev[stack.pop()]:
                if t not in labels:labels[t]=l;comp.add(t);stack.append(t)
        comps.append(comp)
    assert len(labels)==len(G)
    return labels,comps
def occupancy_graph(Q,c,a,b):
    F=acyclic_sets(Q)
    P={p for p in product(*(range(v+1) for v in c)) if a<=sum(p)<=b and sum(1<<i for i,x in enumerate(p) if x) in F}
    E={p:set() for p in P}
    for p in P:
        for i in range(len(c)):
            if p[i]:
                x=list(p);x[i]-=1
                if a<b and tuple(x) in P:E[p].add(tuple(x))
                for j in range(len(c)):
                    if Q[i][j] and p[j]<c[j]:
                        y=x.copy();y[j]+=1
                        if tuple(y) in P:E[p].add(tuple(y))
            if a<b and p[i]<c[i]:
                y=list(p);y[i]+=1
                if tuple(y) in P:E[p].add(tuple(y))
    return E

def check(Q,B,a,b,pair_limit=150):
    caps=[capacity(T) for T in B];assert all(wc for _,wc in caps);c=[v for v,_ in caps]
    G=literal_graph(substitution(Q,B),a,b);P=occupancy_graph(Q,c,a,b)
    gl,gc=sccs(G);pl,pc=sccs(P)
    offsets=[sum(map(len,B[:i])) for i in range(len(B))]
    def loc(s,i):return (s>>offsets[i])&((1<<len(B[i]))-1)
    def occ(s):return tuple(loc(s,i).bit_count() for i in range(len(B)))
    bands=[]
    for C in pc:
        ranges=[(min(p[i] for p in C),max(p[i] for p in C)) for i in range(len(B))]
        H=[literal_graph(B[i],l,r) for i,(l,r) in enumerate(ranges)]
        bands.append((H,[sccs(h)[0] for h in H]))
    seen={};back={};groups=[[] for C in pc]
    for s in G:
        C=pl[occ(s)];groups[C].append(s)
        key=(C,*(L[loc(s,i)] for i,L in enumerate(bands[C][1])))
        assert key not in seen or seen[key]==gl[s],('split',c,a,b,s,key)
        assert gl[s] not in back or back[gl[s]]==key,('merged',c,a,b,s,key)
        seen[key]=gl[s];back[gl[s]]=key
    assert len(seen)==len(gc)
    for C,(_,labels) in enumerate(bands):
        expected=1
        for L in labels:expected*=len(set(L.values()))
        assert sum(key[0]==C for key in seen)==expected
    pairs=0
    for C,S in enumerate(groups):
        if len(S)>pair_limit:continue
        H=bands[C][0];local_R=[{} for _ in B]
        for s in S:
            R=reach(G,s)
            for i,h in enumerate(H):
                v=loc(s,i)
                if v not in local_R[i]:local_R[i][v]=reach(h,v)
            for t in S:
                assert all(loc(t,i) in local_R[i][loc(s,i)] for i in range(len(B)))==(t in R),('reach',c,a,b,s,t)
                pairs+=1
    if Q==cyclic(len(Q)) and len(set(c))==1:
        cap=c[0];r=len(Q)//2;alpha=(r+1)*cap
        if a==b:assert (len(gc)==1)==(a<=alpha and (a<=r*cap or cap==1)),('uniform fixed',c,a)
        elif b<=alpha:assert (len(gc)==1)==(a<=r*cap+1),('uniform band',c,a,b)
    if a==b and Q==cyclic(len(Q)) and len(P)>1:
        assert (len(pc)==1)==Cyclic(c,a).strong(),('slot reduction',c,a)
    return len(G),len(P),pairs

def run():
    import argparse,time
    p=argparse.ArgumentParser();p.add_argument('--exhaustive',action='store_true');args=p.parse_args()
    rng=Random(107);library=[transitive(1),transitive(2),transitive(3),cyclic(3),cyclic(5)]
    cases=[]
    for q in (2,3):
        for mask in range(1<<(q*(q-1)//2)):
            Q=matrix(q,mask)
            for B in product(library[:4],repeat=q):
                if args.exhaustive or rng.randrange(4)==0:cases.append((Q,B))
    for q in (3,5,7):
        for T in library:
            if q*len(T)<=15:cases.append((cyclic(q),(T,)*q))
    for _ in range(40 if not args.exhaustive else 120):
        q=rng.randrange(2,6);B=tuple(rng.choice(library) for _ in range(q))
        if sum(map(len,B))<=13:cases.append((cyclic(q) if q%2 and rng.randrange(2) else matrix(q,rng.randrange(1<<(q*(q-1)//2))),B))
    count=states=patterns=pairs=0;t=time.monotonic()
    for j,(Q,B) in enumerate(cases):
        T=substitution(Q,B);alpha=max(s.bit_count() for s in acyclic_sets(T))
        bands=[(k,k) for k in range(alpha+2)]+[(k,k+1) for k in range(alpha)]
        if alpha>=3:bands += [(0,alpha),(1,alpha),(alpha-2,alpha)]
        for a,b in bands:
            x,y,z=check(Q,B,a,b);states+=x;patterns+=y;pairs+=z;count+=1
        if (j+1)%50==0:print('PASS',j+1,'substitutions',count,'bands',states,'states',patterns,'patterns',pairs,'pairs',round(time.monotonic()-t,2),flush=True)
    print('PASS TOTAL',len(cases),'substitutions',count,'bands',states,'states',patterns,'patterns',pairs,'pairs',round(time.monotonic()-t,2),flush=True)
if __name__=='__main__':run()
