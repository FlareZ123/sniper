#!/usr/bin/env python3
"""Exact standard-library replay of the seven-site chain-connector proof.
Run without -O: python3 replay25.py [allcerts.json.gz].
The graph-theoretic hypotheses and disjunctions are proved in the manuscript.
"""
import itertools as I
import gzip, json, pathlib, sys
from collections import Counter
from functools import lru_cache

N=7
RED=tuple(range(N))
EXCEPTION=(0,1,3,2,4,6,5)
def edge(a,b):return tuple(sorted((a,b)))
def edges(word):return [edge(word[i],word[(i+1)%N]) for i in range(N)]
def canon(b):
    return min(seq[i:]+seq[:i] for s in (1,-1) for t in range(N)
               for z in (1,-1) for seq in [tuple((s*x+t)%N for x in b[::z])]
               for i in [seq.index(0)])
@lru_cache(None)
def paths(es,a,b):
    if a==b:return ((),)
    adj={i:[] for i in range(N)}
    for u,v in es:adj[u].append(v);adj[v].append(u)
    out=[]
    def dfs(x,seen,p):
        if x==b:out.append(tuple(p));return
        for y in adj[x]:
            if y not in seen:dfs(y,seen|{y},p+[edge(x,y)])
    dfs(a,{a},[])
    return tuple(out)

def data(b):
    re,be=edges(RED),edges(b); es=tuple(sorted(set(re+be)))
    m=len(es); ix={e:i for i,e in enumerate(es)}
    def vec(ls):
        c=Counter(ls);return tuple(c[e] for e in es)
    rv,bv=vec(re),vec(be); total=vec(re+be)
    sing=[e for e in es if total[ix[e]]==1]
    doub=[e for e in es if total[ix[e]]==2]
    unit={e:tuple(int(g==e) for g in es) for e in es}
    sub=lambda a,b:tuple(x-y for x,y in zip(a,b))
    neg=lambda a:tuple(-x for x in a)
    base={(sub(rv,bv),0),(sub(bv,rv),0),(neg(rv),-9)}
    for e in es:
        if e in doub:base.add((sub(tuple(2*v for v in unit[e]),rv),0))
        a,d=e
        for p in paths(tuple(g for g in es if g!=e),a,d):
            base.add((sub(vec(p+(e,)),rv),0))
    wlo={e:(neg(unit[e]),-1) for e in es}
    wocc={e:(neg(unit[e]),-2) for e in es}
    whi={e:(unit[e],1) for e in es}
    allrows=base|set(wlo.values())|set(wocc.values())|set(whi.values())
    raw={}
    for e,f in I.combinations(es,2):
        av=tuple(g for g in es if total[ix[g]]>(e==g)+(f==g))
        a,b=e;c,d=f
        rr=set()
        for x,y,z,w in ((a,c,b,d),(a,d,b,c)):
            for p in paths(av,x,y):
                for q in paths(av,z,w):
                    rr.add((sub(vec(p+q+(e,f)),tuple(2*v for v in rv)),-2))
        raw[e,f]=rr;allrows|=rr
    rows=sorted(allrows);ridx={r:i for i,r in enumerate(rows)}
    ids=lambda rr:frozenset(ridx[r] for r in rr)
    return re,be,es,sing,doub,rows,ids(base),{e:ridx[r] for e,r in wlo.items()},{e:ridx[r] for e,r in wocc.items()},{e:ridx[r] for e,r in whi.items()},{k:ids(v) for k,v in raw.items()}

def verify_orbit(b,certs,proofs):
    re,be,es,sing,doub,rows,base,wlo,wocc,whi,raw=data(b)
    assert len(proofs)==len(re)==7
    supports=[]
    for c in certs:
        assert c and len({i for i,v in c})==len(c)
        assert all(type(i)==type(v)==int and 0<=i<len(rows) and v>0 for i,v in c)
        assert all(sum(rows[i][0][k]*v for i,v in c)==0 for k in range(len(es)))
        assert sum(rows[i][1]*v for i,v in c)<0
        supports.append(frozenset(i for i,v in c))
    nchecks=0
    def reject(k,rr):
        nonlocal nchecks
        assert type(k)==int and 0<=k<len(supports) and supports[k]<=rr
        nchecks+=1
    for fe,proof in zip(re,proofs):
        def adj(e,f):
            x=set(raw[tuple(sorted((e,f)))])
            if e!=fe or e in doub:x.add(wocc[e])
            if f!=fe or f in doub:x.add(wocc[f])
            return frozenset(x)
        root=base|{wlo[e] for e in es if e!=fe or e in doub}
        pairs={d:[adj(d,s)|adj(d,t) for s,t in I.combinations_with_replacement(sing,2) if s!=t or s==fe] for d in doub}
        opp=[(s,t,adj(s,t)) for s in sing if s in re for t in sing if t in be]
        def walk(p,rr,dd):
            tag=p[0]
            if tag=='F':
                assert len(p)==2;reject(p[1],rr)
            elif tag=='O':
                assert len(p)==2 and len(p[1])==len(opp)
                for (_,_,r),k in zip(opp,p[1]):reject(k,rr|r)
            elif tag=='D':
                assert len(p)==4 and type(p[1])==int and 0<=p[1]<len(doub)
                d=doub[p[1]];assert d in dd
                rem=dd-{d};walk(p[2],rr|{whi[d]},rem)
                assert len(p[3])==len(pairs[d])
                for q,r in zip(p[3],pairs[d]):walk(q,rr|r,rem)
            elif tag=='T':
                assert len(p)==2 and not dd and len(p[1])==len(opp)
                for (s,t,r),q in zip(opp,p[1]):
                    rr2=rr|r
                    if q[0]=='F':walk(q,rr2,dd);continue
                    assert q[0]=='C' and len(q)==4
                    assert all(type(i)==int and 0<=i<len(sing) for i in q[1])
                    comp={sing[i] for i in q[1]};assert {s,t}<=comp
                    cut=[(u,v) for u,v in I.combinations(sing,2) if (u in comp)!=(v in comp)]
                    assert len(cut)==len(q[2])
                    for (u,v),k in zip(cut,q[2]):reject(k,rr2|adj(u,v))
                    reject(q[3],rr2|{whi[u] for u in sing if u not in comp})
            else:raise AssertionError(tag)
        walk(proof,root,set(doub))
    return len(certs),nchecks

def verify_exception():
    re,be=edges(RED),edges(EXCEPTION)
    common=set(re)&set(be)
    a=({(0,6),(4,5)},{(0,5),(4,6)})
    b=({(1,2),(3,4)},{(1,3),(2,4)})
    assert common=={(0,1),(2,3),(5,6)}
    assert a[0]|b[0]==set(re)-common and not a[0]&b[0]
    assert a[1]|b[1]==set(be)-common and not a[1]&b[1]
    for part in (a,b):
        assert all(set(e)&set(f) for e in part[0] for f in part[1])
    for i,j in I.product(range(2),repeat=2):
        es=tuple(sorted(common|a[i]|b[j]));assert len(es)==7
        assert all(sum(v in e for e in es)==2 for v in RED)
        reached={0}
        for _ in RED:
            for x,y in es:
                if x in reached or y in reached:reached|={x,y}
        assert reached==set(RED)

if __name__=='__main__':
    path=pathlib.Path(sys.argv[1]) if len(sys.argv)>1 else pathlib.Path(__file__).with_name('seven-site-chain-agent25.json.gz')
    with gzip.open(path,'rt') as f:raw=json.load(f)
    normalized=[(0,)+tail for tail in I.permutations(range(1,N)) if tail[0]<tail[-1]]
    assert len(normalized)==360
    orbits={canon(b) for b in normalized}
    assert len(orbits)==39 and EXCEPTION in orbits
    assert len(raw)==38 and {tuple(b) for b,c,p in raw}==orbits-{EXCEPTION}
    count=checks=0
    for b,c,p in raw:
        a,z=verify_orbit(tuple(b),c,p);count+=a;checks+=z
    verify_exception()
    print(f'PASS: 360 normalized blue orders, 39 orbits; 38 x 7 F placements; {count} integer Farkas certificates, {checks} exact branch uses; 1 all-incident switch orbit')
