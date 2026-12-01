#!/usr/bin/env python3
"""Finite strategy certificate for the quadratic liminal-hypercube range.
No external libraries. Search only rounds 2--4 after a radius-two initial reveal.
The manuscript proves the dimension-independent middle/late extension.
"""
from itertools import combinations
from functools import lru_cache
from collections import Counter


def subsets(X,s):
    return [frozenset(x) for x in combinations(X,s)]


def legal(A,t,S):
    return len(A)>=t and all(len(A^B)>t-j for j,B in enumerate(S,2))


def fresh_patterns(m,lower,q):
    # Exactly one representative for each orbit of unknown coordinates.
    for X in combinations(range(lower,m+q),q):
        fresh=tuple(x for x in X if x>=m)
        if fresh==tuple(range(m,m+len(fresh))):
            yield frozenset(X)


def old_sources(F,m,batches,S,t):
    out=set()
    for q in range(3):
        for E in fresh_patterns(m,0,q):
            A=F^E
            if legal(A,t,S):out.add(A)
    for P,lower in batches:
        for X in fresh_patterns(m,lower,2):
            A=P|X
            if legal(A,t,S):out.add(A)
    return out


def new_family_disjoint(A,F,batches):
    if len(A^F)<=2:return False
    return not any(P<=A and len(A-P)==2 and all(x>=lower for x in A-P)
                   for P,lower in batches)


def omit_ok(P,S):
    return all(2*len(A-P)>len(A)-j for j,A in enumerate(S,2))


def survives(D,S):
    return all(len(A)-j < 2-len(D)+2*len(A&D) for j,A in enumerate(S,2))


def robust(W,c):
    if len(W)<3:return False
    for size in range(4):
        for B in subsets(range(c),size):
            if sum(len(B^D)>1 for D in W)<2:return False
    return True


@lru_cache(None)
def terminal(m,S):
    c=m+2 # two extra witness coordinates
    C=frozenset(range(c))
    singles=[D for s in (0,1) for D in subsets(range(c),s) if survives(D,S)]
    pairs=[D for D in subsets(range(c),2) if survives(D,S)]
    for ell in (1,2):
        for L in subsets(range(c),ell):
            Q=C-L
            if not omit_ok(Q,S):continue
            goodpairs=[D for D in pairs if D&Q]
            for P in subsets(range(c),2):
                if not P&L or not omit_ok(P,S):continue
                W=singles+[D for D in goodpairs if D&P]
                if robust(W,c):return (P,L,tuple(W),c)
    return None


@lru_cache(None)
def solve(F,m,batches,S):
    t=len(S)+2
    if t==5:return terminal(m,S)
    sizes={2:(1,),3:(1,2),4:(2,)}[t]
    old=old_sources(F,m,batches,S,t)
    opts=[P for p in sizes for P in subsets(range(m),p)]
    opts.sort(key=lambda P:(-sum(bool(P&A) for A in S),-bool(P&F),-len(P),tuple(sorted(P))))
    for P in opts:
        new=P|frozenset((m,m+1))
        if not legal(new,t,S) or not new_family_disjoint(new,F,batches):continue
        options=sorted(old|{new},key=lambda A:(-len(A),len(A&F),tuple(sorted(A))))
        moves=[]
        for A in options:
            mm=max(m,max(A,default=-1)+1)
            sol=solve(F,mm,batches+((P,m),),S+(A,))
            if sol is None:break
            moves.append((A,sol))
        else:
            return (P,tuple(moves))
    return None


# Independent certificate verification: enumerate all subsets of a domain with two
# extra coordinates, then canonicalize the resulting source, rather than using
# fresh_patterns. Check terminal inequalities with literal Hamming distances.
def canon(A,m):
    fresh=sorted(x for x in A if x>=m)
    return frozenset(x for x in A if x<m)|frozenset(range(m,m+len(fresh)))


def mask(A):return sum(1<<x for x in A)


def verify(F,m,batches,S,tree,stats):
    t=len(S)+2
    stats[f'round{t}']+=1
    assert m<=8
    if t==5:
        P,L,W,c=tree
        assert c==m+2<=10 and len(P)==2 and len(L) in (1,2)
        C=frozenset(range(c));Q=C-L
        assert P<=C and L<=C and P&L
        # All early-source constraints for later rank-t sets reduce to these.
        for A,j in zip(S,(2,3,4)):
            assert 2*len(A-P)>len(A)-j and 2*len(A-Q)>len(A)-j
        # Check early protection in a concrete large cube; the n terms cancel.
        U=(1<<24)-1
        assert len(W)==len(set(W))>=3
        for D in W:
            assert D<=C and len(D)<=2
            target=U^mask(D)
            assert target.bit_count()>21
            assert all((target^mask(A)).bit_count()>22-j for A,j in zip(S,(2,3,4)))
            if len(D)==2:assert D&P and D&Q
        # Literal radius-one balls, including centers with an outside coordinate.
        for B in range(1<<(c+1)):
            if B.bit_count()<=3:
                assert sum((B^mask(D)).bit_count()>1 for D in W)>=2
        stats['max_core']=max(stats['max_core'],c)
        stats['ell'+str(len(L))]+=1
        stats['min_witnesses']=min(stats.get('min_witnesses',100),len(W))
        return
    P,children=tree
    assert P<=frozenset(range(m)) and len(P) in {2:(1,),3:(1,2),4:(2,)}[t]
    assert m<=6
    Anew=P|frozenset((m,m+1))
    # All actual new candidates have identical distance to early sources and
    # identical membership in every previous family, since both variables fresh.
    assert len(Anew)>=t and all(len(Anew^A)>t-j for A,j in zip(S,range(2,t)))
    assert len(Anew^F)>2
    for H,lower in batches:
        assert not(H<=Anew and len(Anew-H)==2 and min(Anew-H)>=lower)
    domain=range(m+2)
    possible={Anew}
    for e in range(3):
        possible.update(F^E for E in subsets(domain,e))
    for H,lower in batches:
        possible.update(H|E for E in subsets(range(lower,m+2),2))
    actual={canon(A,m) for A in possible if len(A)>=t and all(len(A^B)>t-j for B,j in zip(S,range(2,t)))}
    assert {A for A,_ in children}==actual and len(children)==len(actual)
    for A,child in children:
        mm=max(m,max(A)+1)
        verify(F,mm,batches+((P,m),),S+(A,),child,stats)


def main():
    total=0
    for f in (0,1,2):
        F=frozenset(range(f));tree=solve(F,2,(),())
        assert tree is not None, f
        stats=Counter();verify(F,2,(),(),tree,stats)
        print('first radius',f,dict(stats),flush=True)
        total+=stats['round5']
    print('PASS:',total,'terminal histories; all early choices, disjoint families, and robust witness sets verified.')


if __name__=='__main__': main()
