#!/usr/bin/env python3
"""Exact independent certificate checker for the exceptional 3-uniform targets.

No SAT solver, twin pruning, random sampling, or external dependencies.
Triples and multiset types are ordered lexicographically, labels start at 0.
Each certificate row is (n,H,root_nonedge,cross_mode,repeat_bits,
                              root_edge,cross_mode,repeat_bits).
An outside-old label n has unconstrained all-old triples. Root labels are
singletons; every nonroot template label and the outside-old label may repeat.
"""
from itertools import combinations, combinations_with_replacement, permutations
from collections import Counter

CERTS = [
 (5,7,9,0,34,0,1,3),
 (5,15,4,1,514,2,2,1232024),
 (5,31,6,0,48,0,0,0),
 (5,87,3,0,0,0,0,0),
 (6,127,10,0,208,0,0,0),
 (6,255,10,0,32,0,0,0),
 (6,1151,19,0,0,0,0,0),
 (6,1279,11,0,0,0,0,0),
 (6,1711,11,0,192,0,0,5),
 (6,1727,11,0,0,0,0,0),
 (6,3487,14,0,0,0,0,0),
 (6,3519,14,0,0,0,0,0),
 (6,4022,0,0,4,1,0,4),
 (6,4023,12,0,0,0,0,0),
 (6,11763,2,0,0,0,0,0),
 (6,1663,7,0,0,0,0,0),
 (6,3199,19,0,0,0,0,0),
 (6,3455,7,0,0,0,0,0),
 (6,7375,8,0,517,0,0,0),
 (6,7391,8,0,0,0,0,0),
 (6,15609,8,0,64,0,0,0),
 (6,3327,12,0,34,0,0,0),
 (6,7295,7,0,1544,0,0,0),
]

def triples(n):
    return list(combinations(range(n), 3))

def make_mask(n, rule):
    return sum(int(rule(t)) << i for i,t in enumerate(triples(n)))

def targets(n):
    """All 5-vertex mixed-extreme targets up to relabeling, and all 6-vertex
    mixed-extreme targets for which neither edge shadow is 4-connected.
    Repetitions are fine: the analytic proof gives the fixed pair/path labels.
    """
    ts=triples(n)
    if n==5:
        zero={t for t in ts if {0,1} <= set(t)}
        full={t for t in ts if {2,3} <= set(t)}
        free=[t for t in ts if t not in zero|full]
    elif n==6:
        zero={t for t in ts if any({0,b} <= set(t) for b in (1,2))}
        full={t for t in ts if any({3,b} <= set(t) for b in (4,5))}
        free=[t for t in ts if t not in zero|full]
    else:
        raise ValueError(n)
    assert not zero&full
    assert len(free)=={5:4,6:6}[n]
    for bits in range(1<<len(free)):
        E=full|{t for i,t in enumerate(free) if bits>>i&1}
        yield make_mask(n,lambda t:t in E)

def orbit(n,H):
    ts=triples(n)
    index={t:i for i,t in enumerate(ts)}
    E=[t for i,t in enumerate(ts) if H>>i&1]
    allbits=(1<<len(ts))-1
    for p in permutations(range(n)):
        x=sum(1<<index[tuple(sorted(p[v] for v in t))] for t in E)
        yield x
        yield allbits^x

def check_gadget(n,H,root,mode,bits,expected_target_bit):
    ts=triples(n)
    S=set(ts[root]); B=set(range(n))-S
    assert (H>>root)&1==expected_target_bit
    tbit={t:(H>>i)&1 for i,t in enumerate(ts)}
    # -1 denotes an unconstrained old triple. All other entries are fixed.
    status={}
    i=0
    for t in combinations_with_replacement(range(n+1),3):
        a,b,c=t
        if any(t.count(v)>1 for v in S):
            continue # impossible by singleton capacities
        new=bool(set(t)&B)
        out=(n in t)
        distinct=(a<b<c)
        if not new:
            value=1-expected_target_bit if distinct and not out else -1
        elif distinct and not out:
            value=tbit[t]
        elif out and mode in (0,1):
            value=mode
        else:
            value=bits>>i&1
            i+=1
        for p in set(permutations(t)):
            status[p]=value
    assert bits < (1<<i)
    # Test every possible category assignment by a direct, independent
    # partial-map enumeration. A map passing all specified triples could
    # represent an unwanted H; all-old unknowns are never used for pruning.
    nodes=0
    f=[]
    def dfs(used_roots,new_seen):
        nonlocal nodes
        nodes+=1
        j=len(f)
        if j==n:
            return list(f) if new_seen else None
        for x in range(n+1):
            if x in used_roots: continue
            valid=True
            for u,v in combinations(range(j),2):
                k=status[f[u],f[v],x]
                if k!=-1 and k!=tbit[u,v,j]:
                    valid=False;break
            if not valid: continue
            f.append(x)
            bad=dfs(used_roots|({x} if x in S else set()),new_seen or x in B)
            f.pop()
            if bad is not None:return bad
        return None
    bad=dfs(set(),False)
    assert bad is None, (n,H,root,mode,bits,bad)
    return i,nodes

def main():
    byn=Counter(); checks=Counter(); nodecounts=Counter(); universe={}
    for n in (5,6):
        universe[n]=set(targets(n))
    covered={5:set(),6:set()}
    for n,H,r0,m0,b0,r1,m1,b1 in CERTS:
        o=set(orbit(n,H))
        assert o&universe[n], (n,H,'not an exceptional target')
        assert not covered[n]&o,(n,H,'duplicate isomorphism/complement class')
        covered[n]|=o
        for e,r,m,b in [(0,r0,m0,b0),(1,r1,m1,b1)]:
            nv,nodes=check_gadget(n,H,r,m,b,e)
            checks[n]+=1;nodecounts[n]+=nodes
        byn[n]+=1
    for n in (5,6):
        assert universe[n]<=covered[n], (n,universe[n]-covered[n])
        print(f'n={n}: input masks={len(universe[n])}, classes={byn[n]}, '
              f'gadgets={checks[n]}, partial-map nodes={nodecounts[n]}, PASS')
    print('All exceptional targets have both universally H-free attachment gadgets.')

if __name__=='__main__':main()
