#!/usr/bin/env python3
"""Exact bounded-cost closure for ternary-chain clean words.

This is finite-state proof construction, not a modulus search. States are the
last at most max(S) occupancy symbols of a word starting with 3. Interior
symbols are 1 (left only) and 2 (right only). A final 3 closes a clean gap.
All target differences are nonnegative and include 0.
"""
import argparse, base64, hashlib, heapq, json, time, zlib
from pathlib import Path

def append_legal(word, symbol, offsets):
    n=len(word)
    if symbol==2:
        return True
    # New left point n. Old right points can only be at n-s.
    neigh=[n-s for s in offsets if s<=n and (symbol if s==0 else word[n-s]) in (2,3)]
    if len(neigh)>1:
        return False
    if not neigh or neigh[0]==n:
        return True
    i=neigh[0]
    # The unique old right point must have had no occupied left neighbor.
    return not any(i+s<n and word[i+s] in (1,3) for s in offsets)

def encode(word):
    anchor=word[0]==3
    bits=word[1:] if anchor else word
    mask=0
    for x in bits:mask=(mask<<1)|(x==2)
    return [len(word),int(anchor),format(mask,'x')]

def decode(row):
    n,anchor,h=row[:3];nb=n-anchor;mask=int(h,16)
    return ((3,) if anchor else ())+tuple(1+((mask>>(nb-1-i))&1) for i in range(nb))

def generate(r):
    M=3**(r-1);S=(0,)+tuple(3**i for i in range(r));W=max(S)
    start=(3,);dist={start:0};q=[(0,start)];edges=0;settled=0
    while q:
        d,u=heapq.heappop(q)
        if d!=dist[u]:continue
        settled+=1
        if append_legal(u,3,S):
            raise AssertionError(('clean gap shorter than asserted cost',r,d,u))
        for c in (1,2):
            dd=d+int(u[-1]==2 and c==1)
            if dd>=M or not append_legal(u,c,S):continue
            v=(u+(c,))[-W:];edges+=1
            if dd<dist.get(v,M):dist[v]=dd;heapq.heappush(q,(dd,v))
    rows=[encode(u)+[d]for u,d in sorted(dist.items())]
    obj={'version':1,'r':r,'offsets':list(S),'width':W,'descent_bound':M,'states':rows}
    raw=(json.dumps(obj,separators=(',',':'))+'\n').encode()
    return obj,raw,{'r':r,'width':W,'descent_bound':M,'states':len(rows),'closure_edges':edges,'settled':settled,'sha256':hashlib.sha256(raw).hexdigest()}

def verify(obj):
    S=tuple(obj['offsets']);W=obj['width'];M=obj['descent_bound']
    assert S==(0,)+tuple(3**i for i in range(obj['r']))
    assert W==max(S) and M==3**(obj['r']-1)
    dist={decode(row):row[3]for row in obj['states']}
    assert len(dist)==len(obj['states']) and dist[(3,)]==0
    edges=0
    for u,d in dist.items():
        assert 1<=len(u)<=W and all(x in (1,2)for x in u[1:]) and u[0]in(1,2,3)
        assert 0<=d<M
        # Independent literal graph construction for the full old state.
        A=[i for i,x in enumerate(u) if x in (1,3)]
        D=[i for i,x in enumerate(u) if x in (2,3)]
        E=[(a,b)for a in A for b in D if a-b in S]
        assert all(sum(a==i for a,b in E)<=1 for i in A)
        assert all(sum(b==i for a,b in E)<=1 for i in D)
        for c in (1,2,3):
            word=u+(c,);n=len(word)
            aa={i for i,x in enumerate(word)if x in (1,3)};bb={i for i,x in enumerate(word)if x in (2,3)}
            # Independently check all neighbors, rather than use append_legal.
            legal=all(sum(j in bb for j in (i-s for s in S))<=1 for i in aa) and all(sum(j in aa for j in (i+s for s in S))<=1 for i in bb)
            if not legal:continue
            assert c!=3,('terminal',u,d)
            dd=d+int(u[-1]==2 and c==1)
            if dd<M:
                v=word[-W:];assert v in dist and dist[v]<=dd,('missing closure',u,c,dd)
                edges+=1
    return {'verified_states':len(dist),'verified_closure_edges':edges}

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--r',type=int,nargs='+',default=[4,5]);ap.add_argument('--output-dir',default='.');ap.add_argument('--verify',type=Path);ap.add_argument('--skip-literal-replay',action='store_true');args=ap.parse_args()
    if args.verify:
        raw=zlib.decompress(base64.b85decode(args.verify.read_text().strip()));obj=json.loads(raw);print(json.dumps(verify(obj)));return
    out=Path(args.output_dir);out.mkdir(parents=True,exist_ok=True)
    for r in args.r:
        tick=time.time();obj,raw,report=generate(r)
        f=out/f'clean_gap_r{r}_113.b85';f.write_text(base64.b85encode(zlib.compress(raw,9)).decode()+'\n')
        if not args.skip_literal_replay:report.update(verify(obj))
        report.update(seconds=time.time()-tick,certificate=str(f),compressed_bytes=f.stat().st_size)
        (out/f'clean_gap_r{r}_113.json').write_text(json.dumps(report,indent=2)+'\n')
        print(json.dumps(report),flush=True)
if __name__=='__main__':main()
