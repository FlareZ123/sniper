#!/usr/bin/env python3
"""Finite strategy certificate for the exact eventual radius-two batch threshold.
The infinite-dimensional lift is proved in the accompanying manuscript.
Search rounds 2--4; independently verify every branch and terminal witness.
"""
from itertools import combinations
from functools import lru_cache
from collections import Counter

def subsets(X,s): return [frozenset(x) for x in combinations(X,s)]
def legal(A,t,S):return len(A)>=t and all(len(A^B)>t-j for j,B in enumerate(S,2))
def fresh_patterns(m,lower,q):
    for i in range(q+1):
        if q-i>m-lower:continue
        for X in combinations(range(lower,m),q-i):
            yield frozenset(X)|frozenset(range(m,m+i))
def old_sources(F,m,batches,S,t):
    out=set()
    for q in range(3):
        for E in fresh_patterns(m,0,q):
            A=F^E
            if legal(A,t,S):out.add(A)
    for P,lower,q in batches:
        for X in fresh_patterns(m,lower,q):
            A=P|X
            if legal(A,t,S):out.add(A)
    return out

def new_family_disjoint(A,F,batches):
    if len(A^F)<=2:return False
    return not any(P<=A and len(A-P)==q and all(x>=lower for x in A-P) for P,lower,q in batches)
def omit_ok(P,S):return all(2*len(A-P)>len(A)-j for j,A in enumerate(S,2))
def survives(D,S):return all(len(A)-j < 2-len(D)+2*len(A&D) for j,A in enumerate(S,2))
def robust(W,c):
    if len(W)<3:return False
    # Any problematic center is a neighbor of some member of W.
    candidates=set(W)
    for D in W:
        candidates.update(D^frozenset([x]) for x in range(c))
    return all(sum(len(B^D)>1 for D in W)>=2 for B in candidates)

@lru_cache(None)
def terminal(m,S):
    c=m+2;C=frozenset(range(c))
    singles=[D for s in (0,1) for D in subsets(range(c),s) if survives(D,S)]
    pairs=[D for D in subsets(range(c),2) if survives(D,S)]
    Ps=[P for P in subsets(range(c),2) if omit_ok(P,S)]
    Ls={ell:[L for L in subsets(range(c),ell) if omit_ok(C-L,S)] for ell in (1,2)}
    for P in Ps:
        for L in Ls[1]:
            if not P&L:continue
            W=singles+[D for D in pairs if D&P and D&(C-L)]
            if robust(W,c):return P,0,L,None,tuple(W),c
        options=[L for L in Ls[2] if P&L]
        for L in options:
            W0=singles+[D for D in pairs if D&P and D&(C-L)]
            for M in options:
                if M==L:continue
                W=[D for D in W0 if len(D)<2 or D&(C-M)]
                if robust(W,c):return P,0,L,(0,M),tuple(W),c
            for ell in (0,1):
                for M in subsets(range(c),ell):
                    if not all(2*len(A&(M))>len(A)-j-1 for j,A in enumerate(S,2)):continue
                    W=[D for D in W0 if len(D)==0 or D&(C-M)]
                    if robust(W,c):return P,0,L,(1,M),tuple(W),c
    # New type: use excess-one sources throughout the late phase. This
    # automatically avoids every earlier on-time source, even if it is contained.
    for P in Ps:
        W0=singles+[D for D in pairs if D&P]
        if all(len(A)-j<1 for j,A in enumerate(S,2)) and robust(W0,c):
            return P,1,frozenset(),None,tuple(W0),c
        options=[frozenset([x]) for x in range(c) if all(2*int(x in A)>len(A)-j-1 for j,A in enumerate(S,2))]
        for L,M in combinations(options,2):
            W=[D for D in W0 if len(D)==0 or D&(C-L) and D&(C-M)]
            if robust(W,c):return P,1,L,(1,M),tuple(W),c
    return None

@lru_cache(None)
def solve(F,m,batches,S):
    t=len(S)+2
    if t==5:return terminal(m,S)
    old=old_sources(F,m,batches,S,t)
    opts=[(P,q) for p,q in {2:((0,2),(0,3),(1,3),(0,4),(1,2),(2,2)),3:((0,3),(1,3),(0,4),(1,2),(2,2)),4:((1,3),(0,4),(2,2))}[t] for P in subsets(range(m),p)]
    opts.sort(key=lambda z:(len(z[0])+z[1],-sum(bool(z[0]&A) for A in S),-bool(z[0]&F),-len(z[0]),tuple(sorted(z[0]))))
    valid=[]
    for P,q in opts:
        new=P|frozenset(range(m,m+q))
        if legal(new,t,S) and new_family_disjoint(new,F,batches):valid.append((P,q,new))
    if t==4:
        oldmoves=[]
        for A in sorted(old,key=lambda A:tuple(sorted(A))):
            mm=max(m,max(A,default=-1)+1)
            sol=terminal(mm,S+(A,))
            if sol is None:return None
            oldmoves.append((A,sol))
        good=[]
        for P,q,A in valid:
            mm=max(m,max(A,default=-1)+1)
            sol=terminal(mm,S+(A,))
            if sol is None:continue
            if q>=3:return ((P,q),),tuple(oldmoves+[(A,sol)])
            good.append((P,q,A,sol))
            if len(good)>=2:
                return tuple((P,q) for P,q,A,sol in good[:2]),tuple(oldmoves+[(A,sol) for P,q,A,sol in good[:2]])
        return None
    groups=[(z,) for z in valid if z[1]>=3]+list(combinations([z for z in valid if z[1]==2],2))
    # Prefer q2 pairs, then q3 or q4 single families.
    groups.sort(key=lambda g:(max(len(z[2]) for z in g),max(z[1] for z in g),-sum(len(z[0]) for z in g)))
    for group in groups:
        options=sorted(old|{A for P,q,A in group},key=lambda A:(-len(A),len(A&F),tuple(sorted(A))))
        moves=[]
        bb=batches+tuple((P,m,q) for P,q,A in group)
        for A in options:
            mm=max(m,max(A,default=-1)+1)
            sol=solve(F,mm,bb,S+(A,))
            if sol is None:break
            moves.append((A,sol))
        else:return tuple((P,q) for P,q,A in group),tuple(moves)
    return None

def canonical(A,m):
    return frozenset(x for x in A if x<m)|frozenset(range(m,m+sum(x>=m for x in A)))


def mask(A):return sum(1<<x for x in A)


def verify(F,m,batches,S,tree,stat):
    """Independent checker using literal distances and all finite-domain subsets.
    Does not call the search's legality, old-source or terminal functions.
    """
    t=len(S)+2;stat[f'round{t}']+=1
    assert m<=9
    if t==5:
        P,e,L,extra,W,c=tree
        assert c==m+2<=11 and len(P)==2 and e in (0,1)
        C=frozenset(range(c))
        assert P<=C and L<=C and len(L)<=2-e
        assert len(W)==len(set(W))>=3
        assert all(D<=C and len(D)<=2 for D in W)
        # Concrete 32-cube checks are dimension-independent: the early sources
        # are wholly in C, and the distance difference is t-j plus a core term.
        U=(1<<32)-1;late_t=28;early_t=5
        def test_pattern(R,d,t):
            X=R|frozenset(range(c,c+t+d-len(R)))
            assert len(X)==t+d
            for A,j in zip(S,(2,3,4)):
                assert len(X^A)>t-j
            for D in W:
                assert ((U^mask(D))^mask(X)).bit_count()>30-t
        for D in W:
            assert all(((U^mask(D))^mask(A)).bit_count()>30-j for A,j in zip(S,(2,3,4)))
        test_pattern(P,0,early_t)
        test_pattern(C-L,e,late_t)
        if e==0:assert P&L
        q=4-e-len(L)
        if extra is None:assert q>=3
        else:
            ee,LL=extra
            assert q==2 and ee in (e,1) and LL<=C and len(LL)<=2-ee
            if ee==0:assert P&LL
            if ee==e:assert LL-L # previous main core not contained in new core
            test_pattern(C-LL,ee,late_t)
        # Complement centers of size >=4 cannot hit any witness; one
        # outside coordinate represents all other potentially hitting centers.
        for B in range(1<<(c+1)):
            if B.bit_count()<=3:
                assert sum((B^mask(D)).bit_count()>1 for D in W)>=2
        stat['maxcore']=max(stat['maxcore'],c)
        stat['minW']=min(stat.get('minW',100),len(W))
        stat[f'mode{e}-ell{len(L)}-extra{extra[0] if extra else "none"}']+=1
        return
    G,children=tree
    assert t in (2,3,4) and m<=7
    assert (len(G)==1 and G[0][1] in (3,4)) or (len(G)==2 and all(q==2 for P,q in G))
    assert len(set(G))==len(G)
    domain=range(m+4)
    all_new=set()
    all_old=set()
    for i in range(3):all_old.update(F^E for E in subsets(domain,i))
    for H,lower,q in batches:
        all_old.update(H|E for E in subsets(range(lower,m+4),q))
    for P,q in G:
        assert P<=frozenset(range(m)) and 2<=len(P)+q<=4 and len(P)+q>=t
        raw={P|X for X in subsets(range(m,m+4),q)}
        assert raw.isdisjoint(all_old) and raw.isdisjoint(all_new)
        assert all(all(len(A^B)>t-j for B,j in zip(S,range(2,t))) for A in raw)
        all_new.update(raw)
    possible=all_old|all_new
    actual={canonical(A,m) for A in possible if len(A)>=t and all(len(A^B)>t-j for B,j in zip(S,range(2,t)))}
    assert {A for A,_ in children}==actual and len(children)==len(actual)
    bb=batches+tuple((P,m,q) for P,q in G)
    for A,child in children:
        mm=max(m,max(A)+1)
        verify(F,mm,bb,S+(A,),child,stat)


def main():
    total=0
    for f in (0,1,2):
        F=frozenset(range(f));tree=solve(F,3,(),())
        assert tree is not None, f
        stat=Counter();verify(F,3,(),(),tree,stat)
        print('first radius',f,dict(sorted(stat.items())),flush=True)
        total+=stat['round5']
    print('PASS:',total,'terminal histories; independently verified full early families, cumulative source choices, and late patterns.')

if __name__=='__main__':main()
