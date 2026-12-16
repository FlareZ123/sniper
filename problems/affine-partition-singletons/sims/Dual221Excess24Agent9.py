#!/usr/bin/env python3
"""Excess 24, J <= 6. Generate/verify exact separators and terminal radial tests."""
from Dual221High9 import feasible_j, star, instance, solve, check
from functools import lru_cache
import json, sys, os, multiprocessing as mp

EXPECTED=[
((14,2,0,0,0,0,0,1,0,0,20,33),446),
((14,3,0,0,0,0,0,1,0,0,0,21,32),480),
((15,1,1,0,0,0,0,0,0,9,8,37),480),
((16,2,0,0,0,0,0,0,0,11,4,39),480),
((17,0,1,0,0,0,0,0,0,10,6,38),480)]

def js(H,E):
    return list(feasible_j(H,E,24,jmax=6))

def vectors(H,n=18):
    def rec(i,left,V):
        if i==len(H):
            yield tuple(V)
            return
        for x in range(min(left,H[i])+1):
            yield from rec(i+1,left-x,V+[x])
    yield from rec(0,n,[])

def candidate_lines(H,E):
    N=sum(H); opts=js(H,E)
    assert len(opts)==1 and opts[0][0]==6 and N+opts[0][1]//2<88
    J,S=opts[0]; d=J//2; D=d*(N+S//2-71)
    assert D>=0 and H[0]-D>=2
    for M in vectors(H):
        if sum((i+1)*v for i,v in enumerate(M))%17!=13:continue
        off=[h-m for h,m in zip(H,M)]
        if sum(max(0,d-i-1)*v for i,v in enumerate(off))<=D:
            yield M,off

def star_blocks(off,M,a):
    O=list(off); O[a-1]-=1; assert O[a-1]>=0
    hm=[18-sum(M)]+list(M)
    types=[i+1 for i,v in enumerate(O) if v]
    h=tuple(O[i-1] for i in types)
    cols={}
    for b,c in enumerate(hm):
        if c:
            cols[b]=[v for v in vectors(h,16)
                     if (sum(x*y for x,y in zip(v,types))+a+b)%17==13]
    order=sorted([b for b,c in enumerate(hm) for _ in range(c)],
                 key=lambda b:len(cols[b]))
    @lru_cache(None)
    def dfs(j,rem,start):
        if j==18:return not any(rem)
        b=order[j]; same=j<17 and order[j+1]==b
        if j==17:return rem in cols[b][start:]
        for i in range(start,len(cols[b])):
            v=cols[b][i]
            if any(x>y for x,y in zip(v,rem)):continue
            rr=tuple(y-x for x,y in zip(v,rem))
            if dfs(j+1,rr,i if same else 0):return True
        return False
    ans=dfs(0,h,0)
    return ans,dfs.cache_info().misses

def terminal():
    total=nodes=0
    for H,E in EXPECTED:
        for m,o in candidate_lines(H,E):
            total+=1
            for a in sorted([a for a in range(1,13) if o[a-1]],
                            key=lambda a:(o[a-1],-a)):
                ok,n=star_blocks(o,m,a); nodes+=n
                if not ok:break
            else:raise AssertionError(('surviving line',H,m))
    assert (total,nodes)==(5,20519)
    print('terminal PASS',len(EXPECTED),total,nodes)

def job(item):
    H,E=item
    C,b=instance(H); y=solve(C,b)
    return H,E,[y,len(C),check(C,b,y)]

def main():
    assert __debug__
    mode,inp,out,*rest=sys.argv[1:]
    all_h=[]
    for line in open(inp):
        a=list(map(int,line.split())); H=tuple(a[:-1]); E=a[-1]
        assert len(H)==12 and sum((i+1)*h for i,h in enumerate(H))==642
        assert E==sum((i+1)*(11-i)*h for i,h in enumerate(H))
        all_h.append((H,E))
    assert len(all_h)==len(set(all_h))==145084
    data={x for x in all_h if js(*x) and star(*x,24)}
    assert len(data)==2636 and set(EXPECTED)<=data
    target=data-set(EXPECTED)
    by={}
    if os.path.exists(out):
        for line in open(out):
            H,E,ans=json.loads(line); key=(tuple(H),E)
            assert key not in by and key in target
            by[key]=ans
    if mode=='generate':
        with mp.Pool(int(rest[0]) if rest else 1) as pool,open(out,'a') as f:
            for H,E,ans in pool.imap_unordered(job,sorted(target-set(by)),chunksize=4):
                f.write(json.dumps([H,E,ans])+'\n');f.flush()
    elif mode=='verify':
        assert set(by)==target and len(by)==2631
        for (H,E),(y,n,s) in by.items():
            C,b=instance(H); assert n==len(C) and check(C,b,y)==s
        print('exact separation PASS',len(by))
        terminal()
    else:raise ValueError(mode)
if __name__=='__main__':main()
