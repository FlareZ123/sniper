#!/usr/bin/env python3
"""Exhaustive size <=7 K5-cluster classification and core-10 exclusions."""
import itertools as it
import pathlib, subprocess, tempfile
from functools import lru_cache
from verify6 import Oracle, B, L, dot, CAP26
from cluster_directions import SIZE, SHAPE

# Representative labels agree with the integer directions. No external graph data.
C = [(30,29,27,23,15),
     (54,61,59,54,47,31), (62,61,59,55,47,31),
     (58,57,120,119,111,95,60), (126,125,123,119,15,15,15),
     (126,53,123,85,111,87,61), (126,125,27,119,111,91,59),
     (110,125,123,87,110,87,63), (110,125,123,119,110,95,63),
     (126,125,123,119,111,95,63)]

def code(a, p=None):
    n=len(a);p=range(n) if p is None else p
    return sum(1<<j for j,(u,v) in enumerate(it.combinations(range(n),2)) if a[p[u]]>>p[v]&1)

def adj(n,z):
    a=[0]*n
    for j,(u,v) in enumerate(it.combinations(range(n),2)):
        if z>>j&1:a[u]|=1<<v;a[v]|=1<<u
    return a

def cliques(a,k):
    for vs in it.combinations(range(len(a)),k):
        if all(a[u]>>v&1 for u,v in it.combinations(vs,2)):yield vs

def cluster(a):
    cs=[set(c) for c in cliques(a,5)]
    if not cs:return False
    U=cs.pop()
    while True:
        j=next((i for i,c in enumerate(cs) if c&U),None)
        if j is None:break
        U|=cs.pop(j)
    return len(U)==len(a) and not cs

def classify():
    # Any cluster has a K5, which can be relabeled to vertices 0..4.
    # Enumerate every remaining edge independently; no graph-atlas dependency.
    seen=set()
    for n in (5,6,7):
        iso={}
        for i,a in enumerate(C):
            if len(a)!=n:continue
            assert cluster(a)
            for p in it.permutations(range(n)):
                z=code(a,p);assert z not in iso or iso[z]==i;iso[z]=i
        pairs=list(it.combinations(range(n),2))
        fixed=sum(1<<j for j,(u,v) in enumerate(pairs) if v<5)
        free=[j for j,(u,v) in enumerate(pairs) if v>=5]
        count=0
        for m in range(1<<len(free)):
            z=fixed+sum(1<<j for k,j in enumerate(free) if m>>k&1)
            if not cluster(adj(n,z)):continue
            assert z in iso,(n,z)
            seen.add(iso[z]);count+=1
        print('CLASSIFY',n,count,flush=True)
    assert seen==set(range(len(C)))

@lru_cache(None)
def canonical(n):
    d={};pairs=list(it.combinations(range(n),2));ps=list(it.permutations(range(n)))
    for z in range(1<<len(pairs)):
        if z in d:continue
        a=adj(n,z)
        for p in ps:d[code(a,p)]=z
    return d

def ext(a,v):
    n=len(a);ns=[u for u in range(n) if a[v]>>u&1];d=len(ns);ds=[a[u].bit_count() for u in ns];out=set()
    for h in range(7-d):
        k=d+h;b=[0]*k
        for i,j in it.combinations(range(d),2):
            if a[ns[i]]>>ns[j]&1:b[i]|=1<<j;b[j]|=1<<i
        pairs=[(i,j) for i in range(k) for j in range(max(d,i+1),k)]
        for z in range(1<<len(pairs)):
            g=b.copy();cnt=[0]*d
            for i,(u,w) in enumerate(pairs):
                if z>>i&1:
                    g[u]|=1<<w;g[w]|=1<<u
                    if u<d:cnt[u]+=1
            if any(x+y>6 for x,y in zip(ds,cnt)):continue
            # Any K4 in the root-neighbor graph containing an external vertex
            # would give a K5 overlapping the existing cluster, impossible.
            if any(max(c)>=d for c in cliques(g,4)):continue
            out.add((k,canonical(k)[code(g)]))
    assert out
    return tuple(sorted(out))

def run(O):
    classify();E=[[ext(a,v) for v in range(len(a))] for a in C];r=10;m=16
    @lru_cache(None)
    def loc(w,k,c,e):return O(r,w,D=k,mink=k,code=c,exact=e)
    @lru_cache(None)
    def price(w,i,e):return sum(min(loc(w,k,c,e) for k,c in opts) for opts in E[i])
    @lru_cache(None)
    def ordinary(w,e):return O(r,w,cap=4,exact=e)
    def base(w,g,e):return L*dot(w,B(0,r))+(g*ordinary(w,e) if g else 0)
    a,w=CAP26[r];assert a==4 and base(w,m,1)>0
    checked=[];usedsize=set();usedshape=set();residual=[];num=0
    for j in range(1,m//5+1):
        for ss in it.combinations_with_replacement(range(len(C)),j):
            d=sum(len(C[i]) for i in ss)
            if d>m:continue
            num+=1;counts=tuple(sum(len(C[i])==s for i in ss) for s in (5,6,7))
            if counts in SIZE:
                if counts not in usedsize:
                    w=SIZE[counts];z=base(w,m-d,0)+sum(k*min(price(w,i,0) for i in range(len(C)) if len(C[i])==s) for k,s in zip(counts,(5,6,7)) if k)
                    assert z>0,(counts,z);checked.append(z);usedsize.add(counts);print('SIZE',counts,z,flush=True)
            elif ss in SHAPE:
                e,w=SHAPE[ss];z=base(w,m-d,e)+sum(price(w,i,e) for i in ss)
                assert z>0,(ss,z);checked.append(z);usedshape.add(ss);print('SHAPE',ss,e,z,flush=True)
            else:residual.append(ss)
    assert usedsize==set(SIZE) and usedshape==set(SHAPE)
    assert residual==[(8,),(9,)],residual
    print('EXACT PASS',num,'nonempty multisets;',len(checked),'positive directions; minimum',min(checked),'oracle nodes',O.nodes,'residual',residual,flush=True)

if __name__=='__main__':
    with tempfile.TemporaryDirectory() as d:
        exe=str(pathlib.Path(d)/'oracle');subprocess.run(['g++','-O3','-std=c++17',str(pathlib.Path(__file__).with_name('degree6.cpp')),'-o',exe],check=True)
        O=Oracle(exe);run(O);O.close()
