#!/usr/bin/env python3
"""Exact rank-four relative packing certificate, standard library only.
Enumerate canonical five-edge witnesses and exhaust every possible completion.
"""
from itertools import combinations, combinations_with_replacement, permutations
from collections import Counter
from functools import lru_cache

RANK=4
MASKS=tuple(m for m in range(1,32) if (m&3).bit_count()<=1 and
    ((m&28).bit_count()<=1 or (m&3).bit_count()==1))
# Singles: <=1 P/Q and <=1 X. Doubles: exactly 1 P/Q and >=2 X.
assert len(MASKS)==19
PERMS=tuple(tuple(p)+tuple(q) for p in permutations((0,1)) for q in permutations((2,3,4)))
MAPS=tuple({m:sum(1<<p[i] for i in range(5) if m>>i&1) for m in MASKS} for p in PERMS)
TR=tuple(combinations_with_replacement(range(5),3))
ALL=(1<<len(TR))-1
BAD={m:sum(1<<j for j,t in enumerate(TR) if sum(m>>i&1 for i in t)>(m.bit_count()+1)//2) for m in MASKS}

def bits(x):
    while x:
        b=x&-x;yield b;x-=b

def subsets(x):
    z=x
    while True:
        yield z
        if not z:return
        z=(z-1)&x

def antichain(es):
    return all(e and f&e!=e for i,e in enumerate(es) for j,f in enumerate(es) if i!=j)

def triple_ok(e,f,g,S,D):
    return not (((e&f)|(f&g)|(g&e))&S or e&f&g&D)

def no_three(es,S,D):
    return not any(triple_ok(e,f,g,S,D) for e,f,g in combinations_with_replacement(es,3))

def cover(es,c):return all(e&c for e in es)

def tight_covers(es,S,D):
    V=S|D
    # The five edges already guarantee tau>=3; verify independently.
    if any(cover(es,b) for b in bits(V)) or any(cover(es,a|b) for a,b in combinations(bits(S),2)):
        return False
    U=0
    for a in bits(D):
        for b in bits(S):
            if cover(es,a|b):U|=a|b
    for a,b,c in combinations(bits(S),3):
        if cover(es,a|b|c):U|=a|b|c
    return U==V

def residual(es,S,D):
    for e in es:
        zero=e&S
        if cover(es,zero):continue
        if not any(cover(es,zero|b) for b in bits((S^zero)|(e&D))):return False
    return True

@lru_cache(maxsize=200000)
def _good(es,S,D):
    return antichain(es) and no_three(es,S,D) and tight_covers(es,S,D) and residual(es,S,D)

def good(es,S,D):
    return _good(tuple(sorted(es)),S,D)

def witnesses(rank=RANK):
    stats=Counter()
    def dfs(rows,last,degs,d,p,q,bad):
        n=len(rows)
        stats['prefix']+=1
        if n>=5 and d>=1 and p>=2 and q>=2 and bad==ALL:
            stats['round']+=1
            if rows==min(tuple(sorted(mp[m] for m in rows)) for mp in MAPS):
                stats['canonical']+=1
                S=sum(1<<i for i,m in enumerate(rows) if m.bit_count()<=2)
                D=((1<<n)-1)^S
                es=tuple(sum(1<<j for j,m in enumerate(rows) if m>>i&1) for i in range(5))
                if good(es,S,D):
                    stats['necessary']+=1
                    yield rows,tuple(sorted(es)),S,D
        if n>=5*rank-8:return
        for i in range(last,len(MASKS)):
            m=MASKS[i]
            nd=d+int(m.bit_count()>=3)
            if nd>2*rank-4:continue
            v=tuple(degs[j]+(m>>j&1) for j in range(5))
            if max(v)>rank:continue
            pp=p+int(m.bit_count()<=2 and bool(m&1))
            qq=q+int(m.bit_count()<=2 and bool(m&2))
            if pp+rank-v[0]<2 or qq+rank-v[1]<2:continue
            # n<=5r-8 generally; if d>=2, n<=5r-2d-5.
            if nd>=2 and n+1>5*rank-2*nd-5:continue
            yield from dfs(rows+(m,),i,v,nd,pp,qq,bad|BAD[m])
    yield from dfs((),0,(0,)*5,0,0,0,0)
    print('profile stats',dict(stats),flush=True)

def violation(ps,R):
    if not ps or 0 in ps:return 0
    common=R
    for p in ps:common &=p
    if common:return 0
    if not any(not p&q for p,q in combinations(ps,2)):return 2
    if R.bit_count()<3:return 0
    if any(not (p&q or p&r or q&r) for p,q,r in combinations(ps,3)):return 0
    if any(cover(ps,a|b) for a,b in combinations(bits(R),2)):return 0
    return 3

def minors(es,V):
    # Iterate retained sets by size and contraction subsets of the complement.
    # Duplicate projection rows harmless, inclusion minimalization unnecessary.
    for R in sorted(range(V+1),key=int.bit_count):
        if R.bit_count()<2:continue
        for C in subsets(V^R):
            dele=V^R^C
            ps=tuple(e&R for e in es if not e&dele)
            t=violation(ps,R)
            if t:yield t,R,C

def repairs(current,available,t,R,C,V,S,D,cutoff=None):
    cur=set(current);dele=V^R^C
    # Any unit minor is already valid; a projected empty edge suffices.
    av=[(e,e&R) for e in current+available if not e&dele]
    result=set()
    for e,p in av:
        if not p:
            assert e not in cur
            result.add((e,))
    if cutoff is not None and len(result)>=cutoff:return None
    av=[(e,p) for e,p in av if p]
    for group in combinations(av,t):
        used=0
        for e,p in group:
            if used&p:break
            used|=p
        else:
            new=tuple(sorted(e for e,p in group if e not in cur))
            assert new
            # Exact monotone necessary conditions for any completion.
            if good(current+new,S,D):
                result.add(new)
                if cutoff is not None and sum(len(r)==1 for r in result)>=cutoff:return None
    # A branch on a smaller subset covers any superset branch as well.
    minimal=[]
    for r in sorted(result,key=lambda r:(len(r),r)):
        if not any(set(a)<=set(r) for a in minimal):minimal.append(r)
    return minimal

def complete(es,S,D,rank=RANK):
    V=S|D;stats=Counter();seen=set()
    universe=tuple(e for e in range(1,V+1) if e.bit_count()<=rank and e not in es and good(es+(e,),S,D))
    stats['initial_candidates']=len(universe)
    trace=[]
    def dfs(current,available):
        current=tuple(sorted(current))
        if current in seen:return
        seen.add(current);stats['nodes']+=1
        assert good(current,S,D)
        available=tuple(e for e in available if e not in current and good(current+(e,),S,D))
        best=None; bestminor=None
        for t,R,C in minors(current,V):
            stats['violations_examined']+=1
            rr=repairs(current,available,t,R,C,V,S,D,None if best is None else len(best))
            if rr is None:continue
            if best is None or len(rr)<len(best):
                best=rr;bestminor=(t,R,C)
            if not rr:break
            # A forced singleton repair is enough; don't scan remaining minors.
            if len(rr)==1:break
        if best is None:
            raise RuntimeError(('COUNTEREXAMPLE',current,S,D))
        trace.append((current,bestminor,tuple(best)))
        if not best:stats['dead_leaves']+=1;return
        for rr in best:
            dfs(current+rr,available)
    dfs(es,universe)
    return stats,trace

if __name__=='__main__':
    import argparse
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--first',type=int,default=1)
    parser.add_argument('--last',type=int,default=116)
    parser.add_argument('--profiles-only',action='store_true')
    parser.add_argument('--trace',action='store_true')
    args=parser.parse_args()
    profiles=list(witnesses())
    assert len(profiles)==116
    if args.profiles_only:
        for i,p in enumerate(profiles,1):print(i,p)
        raise SystemExit(0)
    if not 1<=args.first<=args.last<=len(profiles):
        parser.error('invalid inclusive profile range')
    total=Counter()
    for i in range(args.first,args.last+1):
        rows,es,S,D=profiles[i-1]
        print('profile',i,rows,es,'S',S,'D',D,flush=True)
        stats,trace=complete(es,S,D)
        print('completion',dict(stats),flush=True)
        total.update(stats)
        if args.trace:
            for node in trace:print('node',node,flush=True)
    print('TOTAL',args.last-args.first+1,dict(total),flush=True)
    if args.first==1 and args.last==len(profiles):
        assert total==Counter(initial_candidates=6246,nodes=2113,
                              violations_examined=91148,dead_leaves=613)
