"""Finite diagnostics: one-petal systems with core-only options.
Run: python3 core_option_cover55.py [trials] [seed].
The arbitrary-cardinality proof is analytic; this is a finite stress test.
"""
import itertools as it
import random
import sys
from optional_group_cover55 import union, max_matching


def construct(W, groups, ordinary, cross, rng, stats):
    groups = set(groups)
    portgroup = {q:T for T in groups for q in T}
    L = max_matching(W, ordinary)
    A0 = set(L)
    for w in sorted(W-union(L)):
        A0.add(rng.choice([e for e in ordinary if w in e]))
    A = set(A0)
    R = {T for T in groups if T <= union(A)}
    P = groups-R
    B = set()
    all_edges = set(ordinary)|groups|{T|{q} for T,q in cross}
    V = W|union(groups)
    assert W <= union(A)
    assert all(not W <= union(A-{e}) for e in A)
    reserves = {rng.choice([e for e in A if v in e])
                for v in union(A) if sum(v in e for e in A)>1}
    for v in union(A):
        if sum(v in e for e in A)>1:
            assert sum(v in e for e in reserves) <= (1 if v in W else len(portgroup[v]))
    def ext(A,B):
        return union(A)|{q for T,q in B}
    def invariant():
        E = ext(A,B)
        X = {T for T,q in B}
        assert len(X)==len(B)
        assert groups == R|P|X and not (R&P or R&X or P&X)
        assert all(T <= E for T in R)
        assert all(not T <= E for T in P|X)
        assert W <= union(A)
        assert len(A)==len(A0)==len(W)-len(L)
        assert all(not W<=union(A-{e}) for e in A)
        for T,q in B:
            assert portgroup[q] in R
            assert q not in union(A) and sum(q==p for S,p in B)==1
        C = A|P|{T|{q} for T,q in B}
        assert V <= union(C)
        assert all(not V <= union(C-{e}) for e in C)
    def legal_a(e,h,T):
        if e not in A or h in A or T not in P or len(h&W)!=1 or not h&T:
            return False
        H = (A-{e})|{h}
        E=ext(H,B)
        return W <= union(H) and all(U<=E for U in R|{T})
    def legal_b(T,q,S):
        return T in P and S in P and T!=S and S-ext(A,B)=={q}
    def a_candidates():
        for e in A:
            for h in ordinary:
                for T in P:
                    if legal_a(e,h,T):yield ('a',e,h,T)
    def b_candidates():
        for T,q in cross:
            S=portgroup[q]
            if legal_b(T,q,S):yield ('b',T,q,S)
    invariant()
    candidates = list(a_candidates())+list(b_candidates())
    rng.shuffle(candidates)
    inserted = set()
    removed = set()
    for rp in (False,True):
        for kind,e,h,T in candidates:
            if kind=='a':
                if (e in reserves)!=rp or not legal_a(e,h,T):continue
                assert e in A0 and e not in removed and h not in A0 and h not in inserted
                old = A
                A=(A-{e})|{h}
                removed.add(e);inserted.add(h)
                assert all(sum(w in f for f in A)<=sum(w in f for f in old) for w in W)
                R.add(T);P.remove(T)
                stats['A_moves']+=1
                if len(h-W)>1:stats['whole_core_moves']+=1
            else:
                if rp or not legal_b(e,h,T):continue
                B.add((e,h));P.remove(e);P.remove(T);R.add(T)
                stats['cross_moves']+=1
            invariant()
    assert not list(a_candidates()), ('missed A',W,groups,ordinary,cross,A,P,B)
    assert not list(b_candidates()), ('missed B',W,groups,ordinary,cross,A,P,B)
    C = A|P|{T|{q} for T,q in B}
    for e,f in it.combinations(C,2):
        missing=V-union(C-{e,f})
        for g in all_edges-C:
            stats['swap_checks']+=1
            assert not missing<=g,('swap',W,groups,ordinary,cross,C,e,f,g,missing)
    stats['instances']+=1
    stats['mandatory_triangles']+=int(any(all(frozenset(e) in ordinary for e in it.combinations(t,2)) for t in it.combinations(W,3)))


def main():
    trials=int(sys.argv[1]) if len(sys.argv)>1 else 30000
    seed=int(sys.argv[2]) if len(sys.argv)>2 else 551213
    rng=random.Random(seed)
    stats=dict(instances=0,mandatory_triangles=0,A_moves=0,whole_core_moves=0,cross_moves=0,swap_checks=0)
    for _ in range(trials):
        W=frozenset(range(rng.randint(0,8)))
        n=len(W);groups=[]
        for j in range(rng.randint(1,5)):
            k=rng.randint(1,4);groups.append(frozenset(range(n,n+k)));n+=k
        options=[frozenset({u}) for u in W]
        options += [frozenset(e) for e in it.combinations(W,2)]
        options += [frozenset({u,v}) for u in W for v in range(len(W),n)]
        options += [T|{u} for T in groups for u in W]
        p=rng.choice([0.1,0.2,0.35,0.5,0.8])
        ordinary=sorted({e for e in options if rng.random()<p},key=lambda e:tuple(sorted(e)))
        for u in sorted(W-union(ordinary)):
            ordinary.append(rng.choice([e for e in options if u in e]))
        ordinary=sorted(set(ordinary),key=lambda e:tuple(sorted(e)))
        cross=sorted([(T,q) for T in groups for S in groups if S!=T for q in S if rng.random()<p],key=lambda x:(tuple(sorted(x[0])),x[1]))
        construct(W,groups,ordinary,cross,rng,stats)
    print(dict(seed=seed,**stats,status='PASS'))


if __name__=='__main__':main()
