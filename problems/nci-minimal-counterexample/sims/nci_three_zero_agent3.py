#!/usr/bin/env python3
"""Exact literal replay of two-bag protected lifting and three-zero avoidance.

Uses integer bitmask lattices. All proof assumptions are checked, no heuristic
acceptance. The arbitrary outside deletion is the previously proved Agent3
principal-ideal compatible-copy lift, reproduced here for general ideals.
"""
from itertools import combinations
from random import Random
from collections import Counter
import argparse


def le(x,y): return x&y==x

def close(g,seeds):
    F={0,(1<<g)-1,*seeds}
    while True:
        G=F|{x&y for x in F for y in F}
        if G==F:return tuple(sorted(F))
        F=G

def mu(F):
    lo,hi={},{}; U=max(F)
    for x in F:lo[x]=1 if x==0 else -sum(lo[y] for y in F if y!=x and le(y,x))
    for x in reversed(F):hi[x]=1 if x==U else -sum(hi[y] for y in F if y!=x and le(x,y))
    return lo,hi

def ideal(F,z):return {x for x in F if x and le(x,z)}

def interval(F,z):return tuple(sorted(ideal(F,z)|{0}))

def upset(R,x):return {r for r in R if le(x,r)}

def inverse(word):return [(x,-e) for x,e in reversed(word)]

def restrict(word,R):return [(x,e) for x,e in word if x in R]

def move(S,R,x,e):
    D=upset(R,x)
    assert D and (not S&D if e==1 else D<=S),(S,R,x,e)
    return S^D

def replay(R,word,forbidden=(),S=None,target=None):
    S=set() if S is None else set(S)
    for x,e in word:
        assert x not in forbidden
        S=move(S,R,x,e)
    assert S==(R if target is None else target),(S,R,target)
    return S

def outside_fill(F,V,word):
    """All labels outside the protected ideal are allowed; preserve projection."""
    R=set(F)-{0}; S=set(); out=[]
    assert all(ideal(F,v)<=V for v in V)
    def act(x,e):
        nonlocal S
        S=move(S,R,x,e);out.append((x,e))
    def setbit(x,b):
        assert x not in V
        if (x in S)==b:return
        above=sorted(upset(R,x)-{x},reverse=True)
        saved={y:y in S for y in above}; old=x in S
        for y in above:setbit(y,old)
        act(x,1 if b else -1)
        for y in above:setbit(y,saved[y])
    for x,e in word:
        for y in sorted(upset(R,x)-V,reverse=True):setbit(y,e==-1)
        act(x,e)
    assert S&V==V
    for x in sorted(R-V):setbit(x,True)
    assert S==R and restrict(out,V)==word
    return out

def guarded(S,stage,x,e,w):
    R,K,C,a,b=stage;D=upset(R,x)
    if not D or (bool(S&D) if e==1 else not D<=S):return False
    P=S if e==1 else S-D
    return -C+b[x]<=sum(w[r] for r in P)<=K-a[x]

def compatible(S,y,stage,w):
    R,K,C,a,b=stage;v=w[y];Q=K+C
    s=C+max(v,0)+sum(w[r] for r in S if r!=y);A,B=a[y],b[y]
    if v<0:s=Q+abs(v)-s;A,B=B,A
    return (s>=A or y in S) and (s<=Q-B or y not in S)

def lift_core(word,y,stage,w,stats):
    R,K,C,a,b=stage;small=R-{y}; S,T=set(),set();out=[]
    assert compatible(S,y,stage,w)
    for x,e in word:
        Tnext=move(T,small,x,e); candidates=[]
        for bit in (0,1):
            source=T|({y} if bit else set())
            if not guarded(source,stage,x,e,w):continue
            target=move(source,R,x,e)
            if compatible(source,y,stage,w) and compatible(target,y,stage,w):
                assert target-{y}==Tnext
                candidates.append((source,target))
        assert candidates,(R,y,x,e,T,w,a,b,K,C)
        source,target=next((p for p in candidates if p[0]==S),candidates[0])
        if S!=source:
            sign=1 if y in source else -1
            assert S^source=={y} and guarded(S,stage,y,sign,w)
            S=move(S,R,y,sign);out.append((y,sign))
        S=move(S,R,x,e);out.append((x,e));T=Tnext
        assert S==target;stats['lift_edges']+=1
    assert T==small and compatible(R,y,stage,w)
    if S!=R:
        assert R-S=={y} and guarded(S,stage,y,1,w)
        S=move(S,R,y,1);out.append((y,1))
    assert S==R and restrict(out,small)==word
    return out

def lift_buffers(F,B,word,w):
    R=set(F)-{0};U=max(F);B=set(B);S=set();out=[]
    def act(x,e):
        nonlocal S
        S=move(S,R,x,e);out.append((x,e))
    def prepare(u,T):
        assert len(T)==u-sum(w[x] for x in S-B-{U})
        if int(U in S)!=u:
            if u:act(min(B-S),1)
            else:act(min(B&S),-1)
        while S&B!=T:
            p=min(T-S);q=min((S&B)-T)
            if u:act(q,-1);act(p,1)
            else:act(p,1);act(q,-1)
        assert int(U in S)==u and S&B==T
    for x,e in word:
        inc={b for b in B if le(x,b)}; W=sum(w[x] for x in S-B-{U})
        if e==1:
            assert 0<=-W<=len(B-inc)
            prepare(0,set(sorted(B-inc)[:(-W)]))
        else:
            assert len(inc)<=1-W<=len(B)
            prepare(1,inc|set(sorted(B-inc)[:1-W-len(inc)]))
        act(x,e)
    prepare(1,B);assert S==R
    return out

def prepare_top(F,V,rng,stats):
    U=max(F);lo,hi=mu(F);assert lo[U]==0
    P=set(F)-{0,U};assert V<=P and all(ideal(F,v)<=V for v in V)
    B={x for x in P-V if not any(x!=y and le(x,y) for y in P)}
    w={x:-hi[x] for x in P};R=P-B;K=0;C=len(B)-1
    A=Counter();N=Counter({b:1 for b in B})
    a={x:0 for x in P};b={x:sum(le(x,y) for y in B)-1 for x in P};stages=[]
    def invariant():
        assert sum(w[x] for x in R)==K-C
        assert sum(A.values())==K and sum(N.values())==C+1
        for x in P:
            assert 0<=a[x]<=K and -1<=b[x]<=C
            assert sum(w[y] for y in R if le(x,y))==a[x]-b[x]
            assert a[x]==sum(v for y,v in A.items() if le(x,y))
            assert b[x]+1==sum(v for y,v in N.items() if le(x,y))
            if x not in V:assert b[x]>=0
    invariant()
    while R-V:
        Y=sorted(x for x in R-V if not any(x!=y and le(x,y) for y in R))
        y=rng.choice(Y);v=w[y];stages.append((y,(R,K,C,a,b)))
        R=R-{y};K+=max(-v,0);C+=max(v,0)
        if v<0:A[y]+=-v
        if v>0:N[y]+=v
        a={x:a[x]+max(-v,0)*le(x,y) for x in P}
        b={x:b[x]+max(v,0)*le(x,y) for x in P}
        invariant();stats['deletions']+=1
    assert R==V
    return B,w,(R,K,C,a,b),A,N,stages

def check_meet_weights(F,stage,A,N,w,z,T,base):
    R,K,C,a,b=stage;D={r for r in R if not r&z};P={r for r in R if r&z in T}
    assert not P&D
    val=sum(w[x] for x in P)
    rhs=int(z in T)+sum(v for y,v in A.items() if y&z in T)-sum(v for y,v in N.items() if y&z in T)
    assert val==rhs
    if base:
        assert sum(w[x] for x in D)==int(z==0)+sum(v for y,v in A.items() if not y&z)-sum(v for y,v in N.items() if not y&z)
        P|=D
    return P

def guarded_two(F,a,b,wa,wb,stage,A,N,w,stats,loops=0):
    """Two phase word. Optional loops are selected by triangle-interface lane.

    loops bit 1: prefix delta delta^-1; bit 2: after wa delta^-1 delta;
    bit 4: suffix delta^-1 delta. They preserve the intended endpoints.
    """
    R,K,C,aa,bb=stage;I=ideal(F,a);J=ideal(F,b);c=a&b;L=ideal(F,c)
    assert R==I|J
    delta=restrict(wa,L);assert restrict(wb,L)==delta
    first=(delta+inverse(delta) if loops&1 else [])+wa+(inverse(delta)+delta if loops&2 else [])+inverse(delta)
    second=wb+(inverse(delta)+delta if loops&4 else [])
    S=set();T=set()
    for z,local,base in ((a,first,False),(b,second,True)):
        T=set();Z=ideal(F,z)
        assert S==check_meet_weights(F,stage,A,N,w,z,T,base)
        for x,e in local:
            assert guarded(S,stage,x,e,w),(F,a,b,S,x,e,stage,w)
            S=move(S,R,x,e);T=move(T,Z,x,e)
            assert S==check_meet_weights(F,stage,A,N,w,z,T,base)
            stats['phase_edges']+=1
    assert S==R
    return first+second

def top_lift(F,V,word_or_builder,rng,stats):
    B,w,stage,A,N,stages=prepare_top(F,V,rng,stats)
    R,K,C,a,b=stage
    word=word_or_builder(stage,A,N,w) if callable(word_or_builder) else word_or_builder
    S=set()
    for x,e in word:
        assert guarded(S,stage,x,e,w)
        S=move(S,R,x,e)
    assert S==R
    out=word
    for y,st in reversed(stages):out=lift_core(out,y,st,w,stats)
    out=lift_buffers(F,B,out,w)
    assert restrict(out,V)==word
    return out

def all_allowed(F):return outside_fill(F,set(),[])

def single(F,rng,stats):return top_lift(F,set(),[],rng,stats)

def two_word(F,a,b,wa,wb):
    """Unguarded two-bag glue with arbitrary interface projection.

    Start from wa, undo its interface projection, then execute wb. The two
    local projection words need not match (unlike the explicit three-cycle
    construction, which chooses them to match deliberately).
    """
    c=a&b;W=ideal(F,c);R=ideal(F,a)|ideal(F,b)
    out=wa+inverse(restrict(wa,W))+wb
    replay(R,out)
    return out

def top_two(F,a,b,wa,wb,rng,stats,loops=0,match=False):
    V=ideal(F,a)|ideal(F,b)
    if not match:
        # The proof allows distinct projections. The checker uses the first
        # interface word, and local second word need not agree.
        def builder(stage,A,N,w):
            R=stage[0];delta=restrict(wa,ideal(F,a&b));word=wa+inverse(delta)+wb
            S=set();T=set()
            for z,local,base in ((a,wa+inverse(delta),False),(b,wb,True)):
                T=set();Z=ideal(F,z)
                assert S==check_meet_weights(F,stage,A,N,w,z,T,base)
                for x,e in local:
                    assert guarded(S,stage,x,e,w)
                    S=move(S,R,x,e);T=move(T,Z,x,e)
                    assert S==check_meet_weights(F,stage,A,N,w,z,T,base)
                    stats['phase_edges']+=1
            assert S==R
            return word
    else:
        def builder(stage,A,N,w):return guarded_two(F,a,b,wa,wb,stage,A,N,w,stats,loops)
    stats['two_bag_lifts']+=1
    return top_lift(F,V,builder,rng,stats)

def maxima(H):return sorted(x for x in H if not any(x!=y and le(x,y) for y in H))

def three_incomparable(F,H,rng,stats):
    a,b,c=sorted(H);p=a&b;q=a&c;r=b&c;d=a&b&c
    assert p&q==p&r==q&r==d
    delta=all_allowed(interval(F,d))
    W={z:outside_fill(interval(F,z),ideal(F,d),delta) for z in {p,q,r}}
    assert all(restrict(w,ideal(F,d))==delta for w in W.values())
    I=W[p]+inverse(delta)+W[q]+inverse(delta)+W[r]
    V=ideal(F,p)|ideal(F,q)|ideal(F,r)
    replay(V,I)
    words={}
    for z,x,y,loops in ((a,p,q,4),(b,p,r,2),(c,q,r,1)):
        J=ideal(F,x)|ideal(F,y)
        if x==y:
            # This also follows from the same formulas; keep the two-phase
            # test enabled to cover the degenerate bag pair.
            pass
        words[z]=top_two(interval(F,z),x,y,W[x],W[y],rng,stats,loops,True)
        assert restrict(words[z],J)==restrict(I,J),(z,x,y,words[z],I)
    # Each non-interface label belongs to exactly one bag. Merge on the
    # shared word I, preserving each local sequence exactly.
    domains={z:ideal(F,z) for z in H};indices={z:0 for z in H};out=[]
    for x,e in I:
        owners=[z for z in H if x in domains[z]];assert len(owners)>=2
        for z in owners:
            w=words[z];i=indices[z]
            while i<len(w) and w[i][0] not in V:
                out.append(w[i]);i+=1
            assert i<len(w) and w[i]==(x,e),(z,i,w,(x,e));indices[z]=i+1
        out.append((x,e))
    for z in H:
        tail=words[z][indices[z]:];assert all(x not in V for x,e in tail)
        out+=tail
    R=set.union(*domains.values());assert all(restrict(out,domains[z])==words[z] for z in H)
    replay(R,out,H);stats['three_incomparable']+=1
    if len({p,q,r})==3 and all(x!=d for x in (p,q,r)):stats['strict_cyclic']+=1
    if d:stats['nonzero_triple_meet']+=1
    return outside_fill(F,R,out)

def solve(F,H,rng,stats):
    H=set(H);lo,_=mu(F);assert len(H)<=3 and all(x and lo[x]==0 for x in H)
    if not H:return all_allowed(F)
    M=maxima(H);U=max(F)
    if len(M)==3:return three_incomparable(F,H,rng,stats)
    if len(M)==2:
        a,b=M;wa=solve(interval(F,a),H&ideal(F,a),rng,stats);wb=solve(interval(F,b),H&ideal(F,b),rng,stats)
        return outside_fill(F,ideal(F,a)|ideal(F,b),two_word(F,a,b,wa,wb))
    z=M[0]
    if z!=U:return outside_fill(F,ideal(F,z),solve(interval(F,z),H,rng,stats))
    if len(H)==1:return single(F,rng,stats)
    M=maxima(H-{U})
    if len(M)==1:
        a=M[0];V=ideal(F,a);w=solve(interval(F,a),H-{U},rng,stats)
        return top_lift(F,V,w,rng,stats)
    a,b=M;wa=solve(interval(F,a),{a},rng,stats);wb=solve(interval(F,b),{b},rng,stats)
    stats['unique_max_two']+=1
    if not any(le(a,x) and le(b,x) for x in F if x!=U):stats['unique_max_join_top']+=1
    return top_two(F,a,b,wa,wb,rng,stats)

def main():
    parser=argparse.ArgumentParser();parser.add_argument('--seed',type=int,default=353205);parser.add_argument('--random',type=int,default=100);args=parser.parse_args()
    rng=Random(args.seed);stats=Counter();counts=Counter()
    def run(F,H):
        out=solve(F,H,rng,stats);replay(set(F)-{0},out,H)
        counts['words']+=1;counts['moves']+=len(out);counts[f'forbidden_{len(H)}']+=1
        counts['max_order']=max(counts['max_order'],len(F));counts['max_word']=max(counts['max_word'],len(out))
    def test(F,limit=None):
        lo,_=mu(F);Z=[x for x in F if x and lo[x]==0]
        trials=list(combinations(Z,3))
        if limit is not None and len(trials)>limit:trials=rng.sample(trials,limit)
        for H in trials:run(F,H)
    for g in range(1,5):
        U=(1<<g)-1
        for bits in range(1<<(U-1)):
            F=(0,)+tuple(x for x in range(1,U) if bits>>(x-1)&1)+(U,)
            if any((x&y) not in F for x in F for y in F):continue
            counts['families']+=1;test(F)
    print('exhaustive',dict(counts),dict(stats),flush=True)
    for _ in range(args.random):
        g=rng.randrange(4,9);U=(1<<g)-1
        F=close(g,rng.sample(range(1,U),rng.randrange(4,min(20,U))))
        if len(F)>50:continue
        test(F,25)
    # Pairwise distinct nonbottom intersections, zero triple meet (cycle).
    F=close(6,[1,2,4,8,16,32,1|8,2|8,1|2|8,1|16,4|16,1|4|16,2|32,4|32,2|4|32])
    run(F,(11,21,38))
    # Nonzero triple meet, pairwise distinct intersections, three zero bags.
    F=close(4,[1,2,4,8,3,5,9,7,11,13]);run(F,(7,11,13))
    # Unique max equals join of proper zeros, nonzero and zero pairwise meet.
    # Take a wedge of two 3-chains, attach new top. The wedge's top c is -1,
    # so add a third atom below top to balance when the two chains are disjoint.
    F=close(5,[1,3,4,12,16,17]);lo,_=mu(F)
    if all(lo[x]==0 for x in (3,12,31)):run(F,(3,12,31))
    # Two distinct proper zero labels in a product of 3-chains; their join is U.
    F=tuple(sorted(x|(y<<2) for x in (0,1,3) for y in (0,1,3)));run(F,(7,13,15))
    print('PASS',dict(counts),dict(stats),flush=True)

if __name__=='__main__':main()
