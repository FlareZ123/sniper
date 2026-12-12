#!/usr/bin/env python3
"""Independent exact path-list replay of A55's FRONTIER4-MINDEG3-v1 certificate.
Only Python stdlib. This file does not use A55 transition logic.
"""
from collections import defaultdict
from functools import lru_cache
from itertools import combinations, permutations
from pathlib import Path
import sys

PAIRS = tuple(combinations(range(4), 2))
POS = {p:i for i,p in enumerate(PAIRS)}
TARGET = {4,8,16}

def deficit_decode(v):
    ds=[]
    while v:
        v,b=divmod(v,5)
        assert 1<=b<=4
        ds.append(b-1)
    assert len(ds)<=4 and ds==sorted(ds)
    return tuple(ds)

@lru_cache(None)
def paths(code):
    """Return each path as ((live-label, distance from start), ...)."""
    assert 0<=code<16**6
    adj=defaultdict(list)
    for i,(u,v) in enumerate(PAIRS):
        d=(code>>(4*i))&15
        if d:
            adj[u].append((v,d));adj[v].append((u,d))
    assert all(1<=len(ns)<=2 for ns in adj.values())
    done=set(); out=[]
    for s in sorted(adj):
        if s in done or len(adj[s])!=1:continue
        cur=s;prev=None;dist=0;seq=[]
        while True:
            assert cur not in done
            done.add(cur);seq.append((cur,dist))
            nxt=[(j,d) for j,d in adj[cur] if j!=prev]
            if not nxt:break
            assert len(nxt)==1
            j,d=nxt[0];prev,cur=cur,j;dist+=d
        out.append(tuple(seq))
    assert done==set(adj), ('nonforest',code)
    assert sum(p[-1][1]+2 for p in out)<=16
    return tuple(out)

def reverse(p):
    return tuple((v,p[-1][1]-d) for v,d in reversed(p))

@lru_cache(None)
def attach(code, T, x):
    """Independent concatenation of path lists. Returns (cycle length, new paths)."""
    ps=list(paths(code)); pieces=[]; used=set()
    if not T:return 0,tuple(ps)
    for t in T:
        found=None
        for i,p in enumerate(ps):
            where=[k for k,(v,d) in enumerate(p) if v==t]
            if not where:continue
            j=where[0]
            if j not in (0,len(p)-1):return 0,None
            found=i
            oriented=p if j==len(p)-1 else reverse(p)
            pieces.append(oriented)
            break
        if found is None:
            pieces.append(((t,0),))
        elif found in used:
            # Both distinct members of T are opposite endpoints of one path.
            assert len(T)==2
            return ps[found][-1][1]+2,None
        else:used.add(found)
    # Path p ends at T[0], then x, then optional path q starts at T[1].
    p=pieces[0]; last=p[-1][1]+1; seq=p+((x,last),)
    if len(T)==2:
        q=reverse(pieces[1]);seq+=tuple((v,d+last+1) for v,d in q)
    return 0,tuple(ps[i] for i in range(len(ps)) if i not in used)+(seq,)

@lru_cache(None)
def relabel(ps, mapping):
    """Remove forgotten internal labels by restricting cumulative coordinates."""
    out=0; cost=0
    for p in ps:
        if mapping[p[0][0]]<0 or mapping[p[-1][0]]<0:return None
        cost+=p[-1][1]+2
        if cost>16:return None
        keep=[(mapping[v],d) for v,d in p if mapping[v]>=0]
        for (u,d),(v,e) in zip(keep,keep[1:]):
            idx=POS[tuple(sorted((u,v)))];length=e-d
            assert 0<length<16 and (out>>(4*idx))&15==0
            out|=length<<(4*idx)
    return out

def subsets(seq, max_size=None):
    return (t for k in range(min(len(seq),max_size if max_size is not None else len(seq))+1) for t in combinations(seq,k))

@lru_cache(None)
def transitions(ds):
    n=len(ds); ret=[]
    for S in subsets(tuple(range(n))):
        d=tuple(max(0,ds[i]-(i in S)) for i in range(n))+(max(0,3-len(S)),)
        zeros=tuple(i for i,v in enumerate(d) if v==0)
        for F in subsets(zeros):
            if n+1-len(F)>4:continue
            survivors=sorted((d[i],i) for i in range(n+1) if i not in F)
            out=tuple(z for z,i in survivors)
            mapping=tuple(next((j for j,(z,t) in enumerate(survivors) if t==i),-1) for i in range(n+1))
            ret.append((S,F,out,mapping))
    return tuple(ret)

@lru_cache(None)
def equal_deficit_perms(ds):
    return tuple(p for p in permutations(range(len(ds))) if tuple(ds[i] for i in p)==ds)

@lru_cache(None)
def permute(code,p):
    return relabel(paths(code),p)

def check(file, emit=None):
    with open(file) as f:
        header,num=f.readline().split();assert header=='FRONTIER4-MINDEG3-v1'
        rows=[]; by_d=defaultdict(list)
        for line in f:
            nums=list(map(int,line.split()));assert len(nums)>=3
            d,count,*codes=nums;ds=deficit_decode(d)
            assert len(codes)==count and len(set(codes))==count and 0 in codes
            for code in codes:
                assert all(v<len(ds) for p in paths(code) for v,_ in p)
            rows.append((ds,frozenset(codes)))
            by_d[ds].append(len(rows)-1)
        assert len(rows)==int(num) and len(set(rows))==len(rows)
    assert ((),frozenset({0})) in rows
    total=bad=cover=0
    witness_rows=[]
    for i,(ds,P) in enumerate(rows):
        witnesses=[]
        for S,F,new_d,mp in transitions(ds):
            total+=1
            generated={}; cyc=None
            for c in sorted(P):
                for T in subsets(S,2):
                    L,ps=attach(c,T,len(ds))
                    if L in TARGET:cyc=(c,T);break
                    if ps is None:continue
                    code=relabel(ps,mp)
                    if code is not None:generated.setdefault(code,(c,T))
                if cyc:break
            if cyc is not None:
                bad+=1
                witnesses.append((S,F,'cycle',cyc));continue
            assert new_d, ('terminal escape',i,S,F)
            assert 0 in generated
            found=None
            for j in by_d[new_d]:
                _,Q=rows[j]
                if len(Q)>len(generated):continue
                for p in equal_deficit_perms(new_d):
                    if all(permute(c,p) in generated for c in Q):
                        found=(j,p,tuple((c,generated[permute(c,p)]) for c in sorted(Q)))
                        break
                if found:break
            assert found, ('uncovered',i,S,F,new_d,len(generated))
            cover+=1;witnesses.append((S,F,'cover',found))
        witness_rows.append(witnesses)
    assert total==bad+cover
    print(dict(rows=len(rows),deficit_types=len(by_d),transitions=total,forbidden=bad,covered=cover))
    if emit:
        import json
        Path(emit).write_text(json.dumps({'rows':[(d,sorted(P)) for d,P in rows], 'witnesses':witness_rows},separators=(',',':')))
    return total,bad,cover

if __name__=='__main__':
    check(sys.argv[1],sys.argv[2] if len(sys.argv)>2 else None)
