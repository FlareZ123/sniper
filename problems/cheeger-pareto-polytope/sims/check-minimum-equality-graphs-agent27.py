#!/usr/bin/env python3
"""Exact constant-size cut identities for the all-order minimizer classification.

The analytic proof handles arbitrary trees and arbitrary positive integer s.
This checker verifies only the fixed eleven-node quotient identities and the
six-port implication, with ordinary integer arithmetic and no dependencies.
"""

import itertools
import json
from collections import Counter
from math import comb


def main():
    pairs = tuple(itertools.combinations(range(4), 2))
    q = {p: 4+i for i,p in enumerate(pairs)}
    hub = 10
    sizes = [4]*4 + [2]*7  # Coefficients of s, so n=30s.
    edges = [(i,q[p]) for p in pairs for i in p]
    edges += [(q[p],hub) for p in pairs]
    assert len(edges) == 18

    def boundary(nodes):
        return sum((u in nodes) != (v in nodes) for u,v in edges)

    def size(nodes):
        return sum(sizes[i] for i in nodes)

    # Root-rounding inequalities for every possible root-count triple.
    triples = 0
    for a in range(5):
        for b in range(7):
            for z in range(2):
                W = 4*a+2*b+2*z
                E = min(3*a,2*b,b+comb(a,2))
                D = 3*a+3*b+6*z-2*E-2*z*b
                assert 2*D >= min(W,30-W)
                if z:
                    assert 2*D+max(W-15,0) >= 12
                triples += 1
    assert triples == 70
    for mask in range(1<<11):
        nodes = {i for i in range(11) if mask>>i&1}
        W,D = size(nodes),boundary(nodes)
        assert 2*D >= min(W,30-W)
        if hub in nodes:
            assert 2*D+max(W-15,0) >= 12

    stars = [{i,hub} | {q[p] for p in pairs if i in p} for i in range(4)]
    assert all(size(S)==12 and boundary(S)==6 for S in stars)
    triangle_checks = 0
    for i in range(4):
        for j,k in itertools.combinations([a for a in range(4) if a!=i],2):
            L = {j,k,q[tuple(sorted((i,j)))],q[tuple(sorted((i,k)))],q[tuple(sorted((j,k)))]}
            assert size(L)==14 and boundary(L)==7
            triangle_checks += 1

    family = []
    for p in pairs:
        crosses = [e for e in pairs if len(set(e)&set(p))==1]
        assert len(crosses)==4
        for two in itertools.combinations(crosses,2):
            L = {p,*two}
            U = {hub,*p} | {q[e] for e in L}
            assert len(L)==3 and size(U)==16 and boundary(U)==7
            family.append(L)
    assert len(family)==36
    assert all(sum(e in L for L in family)==18 for e in pairs)

    survivors = []
    subset_checks = 0
    for mask in range(64):
        A = {pairs[i] for i in range(6) if mask>>i&1}
        shifts = [2*len(A&L)-len(A) for L in family]
        assert sum(shifts)==0
        if all(d>=0 for d in shifts):
            assert set(shifts)=={0}
            assert not A or A==set(pairs)
            survivors.append(mask)
        subset_checks += 1
    assert survivors==[0,63]

    def cycles(permutation):
        left=set(range(len(permutation)))
        count=0
        while left:
            count+=1
            i=min(left)
            while i in left:
                left.remove(i)
                i=permutation[i]
        return count

    cycle_table=Counter()
    for p in itertools.permutations(range(4)):
        qp=[pairs.index(tuple(sorted((p[i],p[j])))) for i,j in pairs]
        cycle_table[cycles(p),cycles(qp)]+=1
    assert cycle_table=={(4,6):1,(3,4):6,(2,4):3,(2,2):8,(1,2):6}

    def multiset_coefficient(max_degree,cutoff,tree_counts):
        coefficients=[1]+[0]*max_degree
        for j in range(1,cutoff+1):
            following=[0]*(max_degree+1)
            for degree,value in enumerate(coefficients):
                if not value:
                    continue
                for count in range((max_degree-degree)//j+1):
                    following[degree+count*j]+=value*comb(tree_counts[j]+count-1,count)
            coefficients=following
        return coefficients[max_degree]

    rooted_counts=[0,1]
    for n in range(2,7):
        rooted_counts.append(multiset_coefficient(n-1,n-1,rooted_counts))
    assert rooted_counts==[0,1,1,2,4,9,20]
    enumerations=[]
    for s in (1,2,3):
        a=multiset_coefficient(4*s-1,2*s,rooted_counts)
        b=rooted_counts[2*s]
        total=b*sum(multiplicity*a**pc*b**qc for (pc,qc),multiplicity in cycle_table.items())
        assert total%24==0
        enumerations.append({'s':s,'a':a,'b':b,'isomorphism_types':total//24})
    assert [r['isomorphism_types'] for r in enumerations]==[5,489206800,16079789426234898000]

    print('PASS', json.dumps({
        'root_count_triples':triples,
        'whole_core_masks':1<<11,
        'tight_stars':len(stars),
        'fourteen_s_triangle_cuts':triangle_checks,
        'sixteen_s_hub_cuts':len(family),
        'port_subset_checks':subset_checks,
        'port_subset_survivors':survivors,
        'core_automorphisms':sum(cycle_table.values()),
        'isomorphism_enumerations':enumerations,
        'graph_bridge':'analytic; arbitrary positive integer s and arbitrary cell trees'
    },sort_keys=True))


if __name__=='__main__':
    main()
