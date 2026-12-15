#!/usr/bin/env python3
"""Full literal UD obstruction search, not merely bayonet-only SAT.

Exhaustion is exact at fixed k,h; budget exhaustion is UNKNOWN.
All core pruning is necessary by orientation-free first-deficit saturation.
"""
from collections import Counter, defaultdict
from itertools import combinations, combinations_with_replacement
from math import comb
from rank_four_gate34 import step, sp

class Budget(Exception):
    pass

def heads(k,h,m):
    def rec(ell,st,rows):
        if ell==k:
            if st==(h,1):
                yield rows+[(0,h+4,h-2,1,0),(0,0,0,1,0),(0,0,0,0,1)]
            return
        x,y=st
        for occ in (0,1):
            for nxt in step(st,ell,m,occ):
                u,v=nxt
                row=(0,occ,x+y-v,y,0)
                assert u==x+1-occ
                if u>h: continue
                yield from rec(ell+1,nxt,rows+[row])
    yield from rec(1,(0,0),[])

def shape(w):
    l=len(w)-len(w.lstrip('b'))
    r=len(w)-len(w.rstrip('b'))
    g=tuple(len(s) for s in w.strip('b').split('a')[1:-1])
    return l,g,r

def word(l,g,r):
    return 'b'*l+'a'+''.join('b'*x+'a' for x in g)+'b'*r

def allcores(a,cap):
    for b in range(cap+1):
        for positions in combinations_with_replacement(range(a-1),b):
            g=[0]*(a-1)
            for i in positions: g[i]+=1
            yield tuple(g)

def realizations(words,m,a,cap):
    """Count all lower-A factor lists with marker copies only between factors."""
    shapes=[shape(w) for w in words if 'a' in w]
    D=[defaultdict(int) for _ in range(a+1)]
    for l,g,r in shapes:
        n=len(g)+1
        assert n<a
        if sum(g)<=cap: D[n][g,r]+=1
    for n in range(1,a):
        for (g,r),cnt in D[n].items():
            for l,G,R in shapes:
                N=n+len(G)+1
                if N>a: continue
                B=cap-sum(g)-sum(G)-r-l
                for extra in range(0,B+1,m):
                    D[N][g+(r+l+extra,)+G,R]+=cnt
    out=Counter()
    for (g,r),cnt in D[a].items(): out[g]+=cnt
    return out

def full_search(k,h,budget):
    e=k-2
    nodes=0
    profiles=0
    def tick():
        nonlocal nodes
        nodes+=1
        if nodes>budget: raise Budget
    def layers(req,m,a,chosen):
        tick()
        if a>k-1:
            assert sp(chosen)
            return chosen
        ranks=req.get(a,Counter())
        need=sum(ranks.values())
        cap=4 if a<=e else max(ranks,default=0)
        lower=realizations(chosen,m,a,cap)
        if any(v>m for v in lower.values()): return
        groups=[]
        total=0
        for g in allcores(a,cap):
            missing=m-lower[g]
            if not missing: continue
            b0=sum(g)
            cand=[(j,word(l,g,j-b0-l)) for j in ranks if j>=b0
                  for l in range(j-b0+1)]
            total+=missing
            groups.append((missing,cand))
        if a<e and total!=need: return
        if a==e and not (0<=total-need<=1): return
        if a>e and total<need: return
        # Core groups with few candidate choices first.
        groups.sort(key=lambda t:len(t[1]))
        forced=total-need if a<=e else None
        avail=[0]*(len(groups)+1)
        for i in range(len(groups)-1,-1,-1):
            c,ws=groups[i]
            avail[i]=avail[i+1]+min(c,len(ws))
        rem=dict(ranks)
        selected=[]
        def fill(i,left,slack):
            tick()
            if left>avail[i]: return
            if i==len(groups):
                if left or (slack is not None and slack): return
                new=chosen+selected
                if sp(new): return layers(req,m,a+1,new)
                return
            c,ws=groups[i]
            lo=max(0,c-slack) if slack is not None else 0
            hi=min(c,left,len(ws))
            for n in range(lo,hi+1):
                for option in combinations(ws,n):
                    counts=Counter(j for j,w in option)
                    if any(counts[j]>rem[j] for j in counts): continue
                    for j,v in counts.items(): rem[j]-=v
                    selected.extend(w for j,w in option)
                    ans=fill(i+1,left-n,None if slack is None else slack-(c-n))
                    if ans is not None: return ans
                    if n: del selected[-n:]
                    for j,v in counts.items(): rem[j]+=v
            return
        return fill(0,need,forced)
    try:
        for m in (1,2,3):
            for rows in heads(k,h,m):
                tick()
                profiles+=1
                req=defaultdict(Counter)
                for ell,row in enumerate(rows,1):
                    for j,num in enumerate(row):
                        if num:
                            if ell==j:
                                assert j==m and num==1
                            else:
                                assert ell>j>0
                                req[ell-j][j]+=num
                ans=layers(req,m,1,['b'*m])
                if ans is not None:
                    hist=Counter((len(w),w.count('b')) for w in ans)
                    expected={(ell,j):n for ell,row in enumerate(rows,1)
                              for j,n in enumerate(row) if n}
                    assert hist==expected and len(ans)==len(set(ans)) and sp(ans)
                    print(f'k={k} h={h} SAT FULL UD witness={ans} nodes={nodes}',flush=True)
                    return 'SAT'
        print(f'k={k} h={h} UNSAT (exhausted all literal codes) profiles={profiles} nodes={nodes}',flush=True)
        return 'UNSAT'
    except Budget:
        print(f'k={k} h={h} UNKNOWN (node budget) profiles={profiles} nodes={nodes}',flush=True)
        return 'UNKNOWN'

def controls():
    # Basic representation, composition, and marker-concatenation identities.
    assert shape('bbabaaabb')==(2,(1,0,0),2)
    assert word(*shape('bbabaaabb'))=='bbabaaabb'
    for a in range(1,8):
        for b in range(5):
            n=sum(sum(g)==b for g in allcores(a,b))
            assert n==(int(b==0) if a==1 else comb(a+b-2,b))
    # ab and ba give the zero-gap aa core once, the one-gap aba
    # twice (one realization each order? ab+ab, ba+ba, ba+b+ab
    # actually 3), and a two-gap core four times with marker b.
    r=realizations(['ab','ba'],1,2,4)
    assert r[(0,)]==1 and r[(1,)]==3 and r[(2,)]==4
    # Same two orientations without arbitrary one-b insertion.
    r=realizations(['ab','ba'],2,2,4)
    assert r[(0,)]==1 and r[(1,)]==2 and r[(2,)]==2
    print('PASS core DP controls',flush=True)

if __name__=='__main__':
    import argparse
    parser=argparse.ArgumentParser()
    parser.add_argument('--lo',type=int,default=6)
    parser.add_argument('--hi',type=int,default=12)
    parser.add_argument('--budget',type=int,default=250000)
    a=parser.parse_args()
    controls()
    out=Counter()
    for k in range(a.lo,a.hi+1):
        for h in (2,3):
            if k>=h+4:
                out[full_search(k,h,a.budget)]+=1
    print('Full literal gate:',dict(out),'no all-length claim.',flush=True)
