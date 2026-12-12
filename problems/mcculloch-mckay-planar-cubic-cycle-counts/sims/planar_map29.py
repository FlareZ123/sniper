#!/usr/bin/env python3
"""Independent planar-map enumeration for cubic cycle spectra (standard library)."""
from collections import defaultdict
from itertools import combinations
from math import comb
import time

def perm_cycles(p):
    seen=set(); out=[]
    for i in range(len(p)):
        if i not in seen:
            a=[]; j=i
            while j not in seen:
                seen.add(j); a.append(j); j=p[j]
            assert j==i
            out.append(a)
    return out

def faces(s): return perm_cycles([s[d^1] for d in range(len(s))])

def endpoints(s):
    vs=perm_cycles(s)
    assert all(len(v)==3 for v in vs)
    vmap={d:i for i,v in enumerate(vs) for d in v}
    edges=[(vmap[d],vmap[d^1]) for d in range(0,len(s),2)]
    assert all(u!=v for u,v in edges)
    assert len(vs)-len(edges)+len(faces(s))==2
    return len(vs),edges

def canon(s):
    """Canonical connected rotation system, allowing global mirror."""
    inv=[0]*len(s)
    for d,e in enumerate(s): inv[e]=d
    best=None
    for p in (s,inv):
        for root in range(len(s)):
            ids=[-1]*len(s); ids[root]=0; order=[root]; out=[]
            for d in order:
                for e in (d^1,p[d]):
                    if ids[e]<0:
                        ids[e]=len(order); order.append(e)
                    out.append(ids[e])
            assert len(order)==len(s)
            b=bytes(out)
            if best is None or b<best: best=b
    return best

def subdiv(s,a):
    """Subdivide oriented dart a; return forward dart of second segment."""
    A=a^1; e=len(s); pred=s.index(A); nxt=s[A]
    s[pred]=e+1; s[A]=e; s.extend((A,nxt))
    return e

def insert(s,a,b):
    """Add an ear in a face, using oriented boundary darts a,b."""
    t=list(s); e=subdiv(t,a)
    if a==b: b=e
    else: assert a//2!=b//2
    subdiv(t,b)
    x=a^1; y=b^1; c=len(t)
    t.extend((t[x],t[y])); t[x]=c; t[y]=c+1
    return tuple(t)

def cycle_masks(s):
    """Enumerate all simple cycles via the facial-boundary cycle-space basis."""
    n,edges=endpoints(s); fm=[]
    for f in faces(s)[:-1]:
        m=0
        for d in f: m^=1<<(d//2)
        fm.append(m)
    allm=[0]
    for x in fm: allm += [x^m for m in allm]
    assert len(set(allm))==len(allm)
    out=[]
    for m in allm[1:]:
        deg=[0]*n; adj=[[] for _ in range(n)]; rem=m
        while rem:
            b=rem&-rem; rem-=b; u,v=edges[b.bit_length()-1]
            deg[u]+=1; deg[v]+=1; adj[u].append(v); adj[v].append(u)
        if any(d not in (0,2) for d in deg): continue
        used={i for i,d in enumerate(deg) if d}; stack=[next(iter(used))]; seen=set(stack)
        for u in stack:
            for v in adj[u]:
                if v not in seen: seen.add(v); stack.append(v)
        if seen==used: out.append(m)
    return tuple(out)

def simple(s):
    _,es=endpoints(s); return len({tuple(sorted(e)) for e in es})==len(es)

def threeconn(s):
    n,es=endpoints(s); adj=[0]*n
    for u,v in es: adj[u]|=1<<v;adj[v]|=1<<u
    for a,b in combinations(range(n),2):
        allowed=((1<<n)-1)^((1<<a)|(1<<b)); seen=allowed&-allowed; frontier=seen
        while frontier:
            x=frontier&-frontier;frontier-=x
            new=adj[x.bit_length()-1]&allowed&~seen; seen|=new;frontier|=new
        if seen!=allowed:return False
    return True

THETA=(2,5,4,1,0,3)
K4=insert(THETA,*faces(THETA)[0])
assert simple(K4) and len(cycle_masks(K4))==7

def enumerate_maps(B,prime):
    start=K4 if prime else THETA
    layer={canon(start):(start,cycle_masks(start))}; allout=[]; counts=[]
    while layer:
        counts.append(len(layer)); allout.extend(layer.values()); nxt={}; seen=set()
        for s,_ in layer.values():
            for f in faces(s):
                pairs=list(combinations(f,2))
                if not prime: pairs += [(a,a) for a in f]
                for a,b in pairs:
                    assert a==b or a//2!=b//2 # no bridges in current map
                    t=insert(s,a,b); key=canon(t)
                    if key in seen: continue
                    seen.add(key)
                    masks=cycle_masks(t)
                    if len(masks)>B: continue
                    if prime:
                        assert simple(t) and threeconn(t)
                    nxt[key]=(t,masks)
        layer=nxt
    return counts,allout

def main():
    start=time.monotonic()
    e,small=enumerate_maps(42,False)
    print('ear_map_levels',e, 'simple_spectrum',sorted({len(m) for s,m in small if simple(s)}),flush=True)
    assert 42 not in {len(m) for s,m in small if simple(s)}
    lev,cores=enumerate_maps(213,True)
    print('prime_levels',lev,'elapsed',time.monotonic()-start,flush=True)
    assert lev==[1,1,2,5,14,50]
    return cores


def bits(x):
    while x:
        y=x&-x; x-=y; yield y.bit_length()-1

def conv(a,b,cap):
    if cap<0:return 0
    if a.bit_count()>b.bit_count():a,b=b,a
    out=0
    for j in bits(a):
        if j<=cap:out|=b<<j
    return out&((1<<(cap+1))-1)

def incidence(s,masks):
    return [[i for i,x in enumerate(masks) if (x>>f)&1] for f in range(len(s)//2)]

def fixedpoint(cores,B):
    states={}; prepared=[(len(ms),incidence(s,ms)) for s,ms in cores]
    while True:
        old=states; states=dict(old); g={}
        for (p,a),v in old.items():g[p]=g.get(p,0)|v
        opts=sorted(g.items())
        def add(p,a,c):
            if p>B:return
            c&=(1<<(B-p+1))-1
            if c: states[p,a]=states.get((p,a),0)|c
        for i,(p,c) in enumerate(opts):
            add(p+1,1,c<<p)
            for q,d in opts[i:]:
                prod=p*q
                if prod<=B:add(prod,0,conv(c,d,B-prod))
                theta=p+q+prod
                if theta<=B:add(p+q,0,conv(c,d,B-theta)<<prod)
                if prod>B and theta>B:break
        for t0,inc in prepared:
            m=len(inc)
            def visit(start,used,weights,T,C):
                if not C:return
                sums=[sum(weights[i] for i in row) for row in inc]
                for f,p in enumerate(sums):
                    if not (used>>f)&1:add(p,0,C<<(T-p))
                for f in range(start,m):
                    if used.bit_count()==m-1:break
                    v=sums[f]
                    for p,c in opts:
                        newT=T+(p-1)*v
                        if newT>B:break
                        d=conv(C,c,B-newT)
                        if not d:continue
                        w=list(weights)
                        for i in inc[f]:w[i]*=p
                        visit(f+1,used|(1<<f),w,newT,d)
            visit(0,0,[1]*t0,t0,1)
        n=sum(x.bit_count() for x in states.values())
        print('network_states',n,flush=True)
        if old==states:break
    return states

def ladder_coverage(cores,Smax=150):
    pairs=set()
    for s,ms in cores:
        if len(ms)<=131:
            for inc in incidence(s,ms):
                p=len(inc); pairs.add((p,comb(p,2)-(len(ms)-p)))
    assert all(w>=0 for p,w in pairs)
    opts=sorted(pairs|{(1,0)})
    # deficit bitset for each (total path weight,clipped number of genuine rungs,clipped all rungs).
    dp=[defaultdict(int) for _ in range(Smax+1)];dp[0][0,0]=1
    for S,row in enumerate(dp):
        for (g,k),v in row.items():
            for p,w in opts:
                if S+p>Smax:break
                key=(min(2,g+(p!=1)),min(4,k+1))
                dp[S+p][key]|=v<<w
    counts=set()
    for S,row in enumerate(dp):
        for w in bits(row.get((2,4),0)):
            C=comb(S,2)-w
            if 1<=C<=2498:counts.add(C)
    return pairs,counts

MISSING={1,2,3,4,5,6,8,9,10,11,12,13,15,16,17,18,19,20,21,23,24,25,27,29,31,32,33,34,35,36,37,40,42,43,44,45,48,51,54,56,58,59,62,64,67,68,70,75,78,86,90,107,112,115,123,131}

def complete():
    t=time.monotonic();cores=main();states=fixedpoint(cores,213)
    small={p+c for (p,a),v in states.items() if not a for c in bits(v)}
    assert small==set(range(1,214))-MISSING
    pairs,ladder=ladder_coverage(cores)
    print('small_spectrum',len(small),'network_pairs',len(pairs),'ladder_count',len(ladder),flush=True)
    assert small|ladder==set(range(1,2499))-MISSING
    print('full finite union PASS',time.monotonic()-t,flush=True)

if __name__=='__main__':complete()
