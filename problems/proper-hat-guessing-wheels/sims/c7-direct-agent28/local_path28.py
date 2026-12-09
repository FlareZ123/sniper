#!/usr/bin/env python3
"""Independent bounded overlap-graph and Type-II checks for the C7 proof.
No SAT or prior finite classification is used here.
"""
from itertools import product,combinations,permutations
from functools import lru_cache
Q=range(5); ALL=31
E=list(combinations(Q,2)); subsets=lambda S:[m for m in range(32) if m&~S==0]

def graph(R):return sum(1<<j for j,(a,b) in enumerate(E) if R[a]&R[b])
def bit(S):return sum(1<<i for i in S)
def independent(g,S):return all(not (g>>j&1 and S>>a&1 and S>>b&1) for j,(a,b) in enumerate(E))
@lru_cache(None)
def choices(g,c,maximal=True):
    V=ALL^(1<<c)
    ind=[S for S in subsets(V) if independent(g,S)]
    if maximal:ind=[S for S in ind if not any(S!=T and S&~T==0 for T in ind)]
    return tuple(V^S for S in ind)
@lru_cache(None)
def successors(g):return frozenset(graph(R) for R in product(*(choices(g,c) for c in Q)))
@lru_cache(None)
def canreach(g,j,B):
    if j==0:return independent(g,B)
    return any(canreach(h,j-1,B) for h in successors(g))

def init(A,a,F):return tuple(A&~(1<<c)&~(1<<F[c]) for c in Q)
def special(A,F):
    return all(A>>x&1 for x in F) and len({F[c] for c in Q if A>>c&1})==3 and len({F[c] for c in Q if not A>>c&1})==2

def triples(R):return [T for T in combinations(Q,3) if all(R[i] for i in T) and independent(graph(R),bit(T))]

def type2_basic(A):
    A=set(A);L=[]
    for c,e in permutations(sorted(set(Q)-A)):
        for b,d,f in permutations(sorted(A)):
            for dcol in ({e,b,f},{c,b},{c,e}):
                for fcol in ({c,b,d},{e,b},{c,e}):
                    P={c:{e},e:{b,f},b:{c,d},d:dcol,f:fcol}
                    L.append((tuple(bit(P[j]) for j in Q),tuple(sorted((c,e,b)))))
    return L

def balanced_check():
    A=7;a=3;rows=list(product(*([z for z in Q if z not in (a,c)] for c in Q)))
    assert len(rows)==324
    valid=[0,0];bad=[0,0];feasible=set()
    for F in rows:
        R=init(A,a,F);g=graph(R)
        for k in (2,3):
            for B in combinations(Q,3):
                if not canreach(g,k,bit(B)):continue
                valid[k-2]+=1;feasible.add(F)
                assert special(A,F),(F,k,B,R)
                if k==2:assert len(set(B)&{0,1,2})!=1
                if k==3:assert set(B)!={0,1,2}
    print('balanced row feasible pairs lengths 2,3:',valid,'distinct rows',len(feasible))
    assert len(feasible)==12
    # For every special initial row, every abstract next relation with a
    # disjoint triple has a Type-II basic subrelation with exact triple.
    forms=type2_basic((0,1,2));cnt=good=0
    for F in sorted(feasible):
        R=init(A,a,F);g=graph(R)
        for S in product(*(choices(g,c,False) for c in Q)):
            cnt+=1;Ts=triples(S)
            if not Ts:continue
            good+=1
            assert len(Ts)==1
            T=Ts[0]
            assert any(T==U and all((P[j]==S[j] if j in T else P[j]&~S[j]==0) for j in Q) for P,U in forms),(F,S,T)
    print('all possible second relations:',cnt,'triple-bearing:',good,'basic forms:',len(forms))

def sparse_check():
    A=3;a=2
    def sparse(R):
        E=[c for c in Q if not R[c]];V=[R[c] for c in Q if R[c]]
        return len(E)==2 and len(V)==3 and all(v.bit_count()==1 and v&~bit(E)==0 for v in V) and len(set(V))==2
    # all inclusion-minimal initial maps: empty safe indices; others each singleton.
    initS=[(0,0,*V) for V in product((1,2),repeat=3)]
    visited=[set(initS)]
    for k in range(3):
        visited.append(set(S for R in visited[-1] for S in product(*(choices(graph(R),c) for c in Q))))
    # Backward viable relation paths for terminal 4 columns excluding a.
    for end in Q:
        viable={R for R in visited[-1] if independent(graph(R),31^(1<<end))}
        assert all(sparse(R) for R in viable)
        print('sparse terminal excluded',end,'viable counts',end=' ');sz=[len(viable)]
        for k in range(2,-1,-1):
            viable={R for R in visited[k] if any(S in viable for S in product(*(choices(graph(R),c) for c in Q)))}
            assert all(sparse(R) for R in viable)
            sz.append(len(viable))
        print(sz[::-1])
    print('sparse forward layers',list(map(len,visited)))
    # In a split transition, new empty pair equals old duplicate pair.
    cnt=0
    for layer in visited[:-1]:
        for R in layer:
            if not sparse(R):continue
            H={i for i in Q if R[i] and sum(R[i]==v for v in R)==2}
            assert len(H)==2
            for S in product(*(choices(graph(R),c) for c in Q)):
                assert {i for i in Q if not S[i]}==H
                assert all((v==0 or v.bit_count()==1 and v&~bit(H)==0) for v in S)
                cnt+=1
    print('sparse transition checks',cnt)

if __name__=='__main__':
    balanced_check();sparse_check()
