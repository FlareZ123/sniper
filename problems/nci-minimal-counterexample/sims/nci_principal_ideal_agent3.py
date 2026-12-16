#!/usr/bin/env python3
"""Exact diagnostics for principal-ideal lifting of literal NCI words.

No dependency on prior NCI constructors. Meet-closed bitmask families represent
finite lattices; all state updates and resources use exact Python integers.
"""
from itertools import combinations
from random import Random
import argparse


def le(x, y): return x & y == x

def close(g, seeds):
    F = {0, (1 << g)-1, *seeds}
    for x in list(F):
        for y in list(F):
            F.add(x & y)
    while True:
        G = F | {x & y for x in F for y in F}
        if G == F: return tuple(sorted(F))
        F = G


def mu(F):
    lo, hi = {}, {}
    U = max(F)
    for x in F:
        lo[x] = 1 if x == 0 else -sum(lo[y] for y in F if y != x and le(y, x))
    for x in reversed(F):
        hi[x] = 1 if x == U else -sum(hi[y] for y in F if y != x and le(x, y))
    return lo, hi


def upset(R, x): return {y for y in R if le(x, y)}


def move(S, R, x, e):
    D = upset(R, x)
    assert D and ((not (S & D)) if e == 1 else D <= S), (S,R,x,e)
    return S ^ D


def checkword(F, forbidden, word):
    S, R = set(), set(F)-{0}
    for x,e in word:
        assert x not in forbidden
        S = move(S,R,x,e)
    assert S == R


def guarded(S, stage, x, e, w):
    R,K,C,a,b = stage
    D = upset(R,x)
    if not D or (S & D if e==1 else not D <= S): return False
    old = S if e==1 else S-D
    s = sum(w[r] for r in old)
    return -C+b[x] <= s <= K-a[x]


def compatibility(S, y, stage, w):
    R,K,C,a,b = stage
    v = w[y]
    Q = K+C
    # Coordinates of the reduced vertex, reflected when the eliminated weight is negative.
    s = C+max(v,0)+sum(w[r] for r in S if r!=y)
    A,B = a[y],b[y]
    if v<0:
        s=Q+abs(v)-s
        A,B=B,A
    return (s >= A or y in S) and (s <= Q-B or y not in S)


def lift_core(word, y, stage, w, stats):
    R,K,C,a,b = stage
    small=R-{y}
    S,T=set(),set()
    result=[]
    assert compatibility(S,y,stage,w)
    for x,e in word:
        Tnext=move(T,small,x,e)
        candidates=[]
        for bit in (0,1):
            source=T|({y} if bit else set())
            if not guarded(source,stage,x,e,w): continue
            target=move(source,R,x,e)
            if compatibility(source,y,stage,w) and compatibility(target,y,stage,w):
                assert target-{y}==Tnext
                candidates.append((source,target))
        assert candidates, (R,y,x,e,T,w,a,b,K,C)
        source,target=next((p for p in candidates if p[0]==S),candidates[0])
        if S!=source:
            assert S^source=={y}
            sign=1 if y in source else -1
            assert guarded(S,stage,y,sign,w)
            S=move(S,R,y,sign);result.append((y,sign))
        assert S==source
        S=move(S,R,x,e);result.append((x,e));T=Tnext
        assert S==target
        stats['lift_edges']+=1
    assert T==small
    assert compatibility(R,y,stage,w)
    if S!=R:
        assert R-S=={y}
        assert guarded(S,stage,y,1,w)
        S=move(S,R,y,1);result.append((y,1))
    assert S==R
    return result


def lift_buffers(F, B, coreword, w):
    R=set(F)-{0};U=max(F);B=set(B)
    S=set();word=[]
    def toggle(x,e):
        nonlocal S
        S=move(S,R,x,e);word.append((x,e))
    def prepare(u,T):
        assert len(T)==u-sum(w[x] for x in S-B-{U})
        if int(U in S)!=u:
            if u: toggle(min(B-S),1)
            else: toggle(min(B&S),-1)
        while S&B!=T:
            p=min(T-S);q=min((S&B)-T)
            if u: toggle(q,-1);toggle(p,1)
            else: toggle(p,1);toggle(q,-1)
        assert int(U in S)==u and S&B==T
    for x,e in coreword:
        inc={b for b in B if le(x,b)}
        W=sum(w[x] for x in S-B-{U})
        if e==1:
            assert 0<=-W<=len(B-inc)
            prepare(0,set(sorted(B-inc)[:-W]))
        else:
            assert len(inc)<=1-W<=len(B)
            prepare(1,inc|set(sorted(B-inc)[:1-W-len(inc)]))
        toggle(x,e)
    prepare(1,B)
    assert S==R
    return word


def top_lift(F,z,lower_word,rng,stats):
    U=max(F);assert z!=U
    lo,hi=mu(F);assert lo[U]==0
    proper=set(F)-{0,U}
    B={x for x in proper if not any(x!=y and le(x,y) for y in proper) and not le(x,z)}
    if not B:
        assert all(le(x,z) for x in proper)
        checkword(F,{U},lower_word)
        return lower_word
    w={x:-hi[x] for x in proper}
    R=proper-B;K=0;C=len(B)-1
    a={x:0 for x in proper};b={x:sum(le(x,y) for y in B)-1 for x in proper}
    stages=[]
    def invariant():
        assert sum(w[x] for x in R)==K-C
        for x in proper:
            assert 0<=a[x]<=K and -1<=b[x]<=C
            assert sum(w[y] for y in R if le(x,y))==a[x]-b[x]
            if not le(x,z): assert b[x]>=0
    invariant()
    while any(not le(x,z) for x in R):
        Y=sorted(x for x in R if not le(x,z) and not any(x!=y and le(x,y) for y in R))
        y=rng.choice(Y);v=w[y]
        if min(a[y],b[y])>min((min(a[x],b[x]) for x in R),default=0): stats['nonmin']+=1
        if any(b[x]==-1 for x in R): stats['uncovered_stages']+=1
        if v<0: stats['negative_deletions']+=1
        if v>0: stats['positive_deletions']+=1
        stages.append((y,(R,K,C,a,b)))
        R=R-{y};K+=max(-v,0);C+=max(v,0)
        a={x:a[x]+max(-v,0)*le(x,y) for x in proper}
        b={x:b[x]+max(v,0)*le(x,y) for x in proper}
        invariant()
    assert R=={x for x in proper if le(x,z)}
    S=set()
    for x,e in lower_word:
        assert guarded(S,(R,K,C,a,b),x,e,w)
        S=move(S,R,x,e)
    assert S==R
    for y,stage in reversed(stages):
        lower_word=lift_core(lower_word,y,stage,w,stats)
    return lift_buffers(F,B,lower_word,w)


def outside_fill(F,z,word):
    R=set(F)-{0};S=set();out=[]
    def act(x,e):
        nonlocal S
        S=move(S,R,x,e);out.append((x,e))
    for x,e in word: act(x,e)
    def setbit(x,b):
        if (x in S)==b:return
        above=sorted(upset(R,x)-{x},reverse=True)
        saved={y:y in S for y in above}
        old=x in S
        for y in above:setbit(y,old)
        act(x,1 if b else -1)
        for y in above:setbit(y,saved[y])
    for x in sorted(R):
        if not le(x,z):setbit(x,True)
    assert S==R
    return out


def solve_chain(F,chain,rng,stats):
    chain=tuple(sorted(chain));lo,_=mu(F)
    assert all(lo[x]==0 for x in chain)
    assert all(le(x,y) for x,y in zip(chain,chain[1:]))
    if not chain:return outside_fill(F,0,[])
    U=max(F);z=chain[-1]
    if z!=U:
        return outside_fill(F,z,solve_chain(tuple(x for x in F if le(x,z)),chain,rng,stats))
    z=chain[-2] if len(chain)>1 else 0
    I=tuple(x for x in F if le(x,z))
    return top_lift(F,z,solve_chain(I,chain[:-1],rng,stats),rng,stats)


def chains(F):
    lo,_=mu(F);Z=[x for x in F if x and lo[x]==0]
    for z in Z:
        yield (z,)
    for a,b in combinations(Z,2):
        if le(a,b):yield (a,b)
    # One deterministic longest chain, to cover multiple consecutive forbidden rows.
    best={}
    for z in Z:
        best[z]=max((best[x]+(z,) for x in best if le(x,z)),key=len,default=(z,))
    if best:
        C=max(best.values(),key=len)
        if len(C)>=3:yield C


def numerical_check(rng,N):
    # Independently sample all abstract pair inequalities, including a=-1 or b=-1.
    good=0;cases=0
    while good<N:
        K,C=rng.randrange(0,30),rng.randrange(0,30)
        A,B=rng.randrange(K+1),rng.randrange(C+1)
        if A<B:continue
        a,b=rng.randrange(-1,K+1),rng.randrange(-1,C+1)
        if min(a,b)<-1 or max(a,b)<0:continue
        # Proper join or disjoint join. For latter, r=0 and possible uncovered row.
        if rng.randrange(2):
            if min(a,b,A,B)<0:continue
            r=rng.randrange(min(a,b,A,B)+1)
        else:r=0
        if a+A>K+r or b+B>C+r:continue
        v=A-B;Q=K+C;l=min(a,b);h=a-b
        for s in range(l,Q+v-l+1):
            t=s+h
            if not l<=t<=Q+v-l:continue
            # Present bit is high copy, absent low copy.
            present=(max(s,t)<=Q-l and max(s,t)<=Q-B)
            absent=(min(s,t)>=l+v and min(s,t)>=A)
            assert present or absent,(K,C,A,B,a,b,r,s,t)
            cases+=1
        good+=1
    return good,cases


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--seed',type=int,default=351206);parser.add_argument('--numeric',type=int,default=50000);parser.add_argument('--random',type=int,default=500);args=parser.parse_args()
    rng=Random(args.seed)
    stats={k:0 for k in ('lift_edges','nonmin','negative_deletions','positive_deletions','uncovered_stages')}
    print('abstract pair cases/edges',numerical_check(rng,args.numeric),flush=True)
    counts=[0,0,0,0,0]; maxorder=0;maxword=0
    def run(F,chain):
        nonlocal maxorder,maxword
        word=solve_chain(F,chain,rng,stats);checkword(F,set(chain),word)
        counts[0]+=1;counts[1]+=len(word);counts[2]+=len(chain)>=2;counts[3]+=len(chain)>=3
        maxorder=max(maxorder,len(F));maxword=max(maxword,len(word))
    for g in range(1,5):
        U=(1<<g)-1
        for bits in range(1<<(U-1)):
            F=(0,)+tuple(x for x in range(1,U) if bits>>(x-1)&1)+(U,)
            if any((x&y) not in F for x in F for y in F):continue
            counts[4]+=1
            for chain in chains(F):run(F,chain)
    print('exhaustive counts (words,moves,pairs,longer,families)',counts,flush=True)
    for _ in range(args.random):
        g=rng.randrange(4,9);U=(1<<g)-1
        F=close(g,rng.sample(range(1,U),rng.randrange(4,min(16,U))))
        # Modest limit only for diagnostic output cost, not a proof premise.
        if len(F)>42:continue
        for chain in chains(F):run(F,chain)
    # Structured long chain of zero labels, with genuine outside rows at each stage.
    # Begin with a chain of length 3, then attach disjoint new atom and its join with old top.
    # Cartesian product with a 2-element chain preserves a zero top coefficient.
    for d in range(1,7):
        base=(0,1,3)
        F=tuple(sorted(x|(m<<2) for x in base for m in range(1<<d)))
        chain=tuple(3|(((1<<j)-1)<<2) for j in range(d+1))
        run(F,chain)
    print('all counts',counts,'maxorder',maxorder,'maxword',maxword,'stats',stats,flush=True)

if __name__=='__main__':main()
