#!/usr/bin/env python3
"""Exhaustive free-polyomino enumeration and exact lattice rep-k^2 tilings."""
from collections import Counter
from functools import lru_cache
import argparse, json, time
DIRS=((1,0),(-1,0),(0,1),(0,-1))
def normalize(S):
    x0=min(x for x,y in S); y0=min(y for x,y in S)
    return tuple(sorted((x-x0,y-y0) for x,y in S))
def orientations(S):
    return sorted({normalize([(sx*(y if flip else x),sy*(x if flip else y)) for x,y in S])
            for flip in (False,True) for sx in (-1,1) for sy in (-1,1)})
def canon(S): return min(orientations(S))
def next_size(shapes):
    nxt=set()
    for S in shapes:
        ss=set(S)
        candidates={(x+dx,y+dy) for x,y in S for dx,dy in DIRS}-ss
        for p in candidates: nxt.add(canon(S+(p,)))
    return nxt
def rectangle(S):
    return len(S)==(1+max(x for x,y in S))*(1+max(y for x,y in S))
def has_hole(S):
    ss=set(S); w=max(x for x,y in S)+1; h=max(y for x,y in S)+1
    todo=[(-1,-1)]; outside=set(todo)
    for x,y in todo:
        for dx,dy in DIRS:
            p=x+dx,y+dy
            if -1<=p[0]<=w and -1<=p[1]<=h and p not in ss and p not in outside:
                outside.add(p); todo.append(p)
    return len(outside)+len(S)!=(w+2)*(h+2)
def tile(S,k):
    T=sorted((k*x+i,k*y+j) for x,y in S for i in range(k) for j in range(k))
    return tile_target(S,T)
def tile_target(S,T):
    T=sorted(T)
    index={p:i for i,p in enumerate(T)}
    full=(1<<len(T))-1
    W=1+max(x for x,y in T); H=1+max(y for x,y in T)
    masks=set()
    for Q in orientations(S):
        w=1+max(x for x,y in Q); h=1+max(y for x,y in Q)
        for a in range(W-w+1):
            for b in range(H-h+1):
                mask=0
                for x,y in Q:
                    j=index.get((x+a,y+b))
                    if j is None: break
                    mask|=1<<j
                else: masks.add(mask)
    bycell=[[] for p in T]
    for m in sorted(masks):
        b=m
        while b:
            v=b&-b; b-=v
            bycell[v.bit_length()-1].append(m)
    if any(not B for B in bycell): return None
    @lru_cache(None)
    def dfs(uncovered):
        if uncovered==0: return ()
        remaining=uncovered; best=None
        while remaining:
            b=remaining&-remaining; remaining-=b
            options=[m for m in bycell[b.bit_length()-1] if m&uncovered==m]
            if not options: return None
            if best is None or len(options)<len(best):
                best=options
                if len(best)==1: break
        for m in best:
            r=dfs(uncovered^m)
            if r is not None: return (m,)+r
        return None
    sol=dfs(full)
    if sol is None: return None
    witness=[[p for i,p in enumerate(T) if m>>i&1] for m in sol]
    assert len(witness)*len(S)==len(T) and sum(map(len,witness))==len(T)
    assert set(p for Q in witness for p in Q)==set(T)
    assert all(canon(tuple(Q))==S for Q in witness)
    return witness
def picture(S):
    ss=set(S)
    return '\n'.join(''.join('#' if (x,y) in ss else '.' for x in range(max(x for x,y in S)+1)) for y in range(max(y for x,y in S),-1,-1))
def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--max-area',type=int,default=10); ap.add_argument('--scales',type=int,nargs='+',default=[2,3]); ap.add_argument('--out',default='reptile-results.json'); ap.add_argument('--skip-holes',action='store_true'); args=ap.parse_args()
    shapes={((0,0),)}; rows=[]; survivors=[]
    for n in range(1,args.max_area+1):
        t=time.monotonic(); row={'area':n,'free':len(shapes)}; counts=Counter()
        for S in sorted(shapes):
            if args.skip_holes and has_hole(S):
                counts['holes_skipped']+=1; continue
            witnesses={}
            for k in args.scales:
                w=tile(S,k)
                if w is None: break
                counts['pass_'+str(k)]+=1; witnesses[str(k)]=w
            if len(witnesses)==len(args.scales):
                survivors.append({'area':n,'shape':S,'rectangle':rectangle(S),'witnesses':witnesses})
                if not rectangle(S): print('SURVIVOR',n,S,'\n'+picture(S),flush=True)
        row.update(counts); row['seconds']=round(time.monotonic()-t,3); rows.append(row)
        print(json.dumps(row),flush=True)
        with open(args.out,'w') as f: json.dump({'scales':args.scales,'counts':rows,'survivors':survivors},f,indent=2)
        if n<args.max_area: shapes=next_size(shapes)
if __name__=='__main__': main()
