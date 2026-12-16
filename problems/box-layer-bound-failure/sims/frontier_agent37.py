#!/usr/bin/env python3
"""Exact finite checks for the 6x8, 8x8 and 5x10 frontier."""
from itertools import combinations
from collections import Counter
from math import factorial, comb

LAYERS = [33627017258796,218581814507925,167630202128049,32723133962650,217298691856812,95298453148122,32764985652908,216029989619482,95299011023580,223298245408533,222970129049355,125800863442266,32752018299989,126520717384459,51837483272604,195446070360690,117013528214124,216026313770354,34266799493868,48888216377970,216013714170601,126557219542706,216015743269274,186202697614983,32764354259569,183728438953611,126566689960684,182118904439253,194278322804073,169971375233841,116315006465355,126535854400199,196362434862246,167912497589383,123945604032945,183803949397798,126540594465894,117381073325170,222561265626183,32741233728651,216033400826460,50213152476309]

def slots(a,b,m):
    return {(i,j,k,l,c) for i,j in combinations(range(a),2)
            for k,l in combinations(range(b),2) for c in range(2)
            if all((m>>(a*y+x))&1 == c for x in (i,j) for y in (k,l))}

def min_multisets(a,b):
    pairs=list(combinations(range(a),2))
    masks=[m for m in range(1<<a) if m.bit_count() in {a//2,(a+1)//2}]
    inc={m:[2*k+((m>>i)&1) for k,(i,j) in enumerate(pairs)
            if ((m>>i)^(m>>j))&1==0] for m in masks}
    cnt=[0]*(2*len(pairs)); chosen=[]; out=[]
    def dfs(start):
        if len(chosen)==b:
            if min(cnt)>=1: out.append(tuple(chosen))
            return
        for k in range(start,len(masks)):
            m=masks[k]; v=inc[m]
            if any(cnt[i]==2 for i in v): continue
            for i in v: cnt[i]+=1
            chosen.append(m); dfs(k); chosen.pop()
            for i in v: cnt[i]-=1
    dfs(0); return out

def cycle_multisets(cycle):
    pairs=list(combinations(range(8),2)); index={p:i for i,p in enumerate(pairs)}
    masks=[m for m in range(256) if m.bit_count()==4]
    inc=[sum(1<<k for k,(i,j) in enumerate(pairs) if m>>i&1 and m>>j&1) for m in masks]
    by=[[i for i,x in enumerate(inc) if x>>e&1] for e in range(28)]
    one=0
    for i in range(8):
        j=(i//cycle)*cycle+(i+1)%cycle
        one |= 1<<index[tuple(sorted((i,j)))]
    two=((1<<28)-1)^one
    chosen=[]; out=[]; nodes=0
    def use(o,t,x):
        if x&~(o|t): return None
        return (o&~x)|(t&x), t&~x
    def dfs(o,t):
        nonlocal nodes
        nodes+=1
        if not(o|t):
            assert len(chosen)==8
            out.append(tuple(sorted(chosen))); return
        opts=None; best=None; best_e=None
        for e in range(28):
            if not((o|t)>>e&1): continue
            v=[i for i in by[e] if not inc[i]&~(o|t)]
            if not v: return
            k=len(v) if o>>e&1 else len(v)*(len(v)+1)//2
            if best is None or k<best:
                opts,best,best_e=v,k,e
                if k==1: break
        for z,i in enumerate(opts):
            q=use(o,t,inc[i]); assert q is not None
            chosen.append(masks[i])
            if o>>best_e&1: dfs(*q)
            else:
                for j in opts[z:]:
                    r=use(*q,inc[j])
                    if r is not None:
                        chosen.append(masks[j]); dfs(*r); chosen.pop()
            chosen.pop()
    dfs(one,two)
    assert len(out)==len(set(out))
    return sorted(out), nodes

def main():
    seen=set()
    assert len(LAYERS)==len(set(LAYERS))==42
    for m in LAYERS:
        assert 0<=m<1<<48
        s=slots(6,8,m)
        assert len(s)==18 and seen.isdisjoint(s)
        seen |= s
    assert len(seen)==756
    print("6x8 literal height 42, 756 slots PASS")
    ms=min_multisets(6,8)
    assert len(ms)==600
    assert Counter(len(set(x)) for x in ms)=={8:480,7:120}
    assert Counter(tuple(sorted(sum(m>>i&1 for m in x) for i in range(6))) for x in ms)=={
        (3,4,4,4,4,5):360,(4,4,4,4,4,4):240}
    assert sum(factorial(8)//(2 if len(set(x))==7 else 1) for x in ms)==21772800
    print("6x8 minimum multisets 600, 21,772,800 ordered layers PASS")
    ms=min_multisets(5,10)
    assert len(ms)==12 and all(len(set(x))==10 for x in ms)
    print("5x10 minimum multisets 12, 43,545,600 ordered layers PASS")
    expected={
       4: [(53,83,92,106,154,166,169,197),
           (58,83,92,101,149,166,169,202),
           (53,86,89,106,154,163,172,197),
           (58,86,89,101,149,163,172,202)],
       8: [(43,86,89,101,149,172,178,202),
           (53,77,83,106,154,166,169,212)]}
    for cyc,n in [(4,657),(8,617)]:
        out,nodes=cycle_multisets(cyc)
        assert out==sorted(expected[cyc]) and nodes==n
        for x in out:
            assert len(set(x))==8
            m=sum(v<<(8*j) for j,v in enumerate(x))
            assert len(slots(8,8,m))==40
        print("8x8 fixed cycle length",cyc,"multisets",len(out),"nodes",nodes,"PASS")
    assert (comb(8,4)//2*9*4+factorial(7)//2*2)*factorial(8)==254016000
    print("8x8 ordered minimum layers 254,016,000 PASS")
if __name__=="__main__":
    main()
