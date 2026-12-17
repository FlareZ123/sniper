#!/usr/bin/env python3
"""Exhaust q generic letters, two disjoint home intervals in each core,
with no slack extra words, for four outsiders.  All choices are exact.
"""
from itertools import product, permutations, combinations

def intervals(q):
    # Ordered disjoint home intervals. [l,r) of covered U positions.
    # Exactly one U lies outside both intervals, since the two outsiders
    # share the core and exactly one extra word.
    return [(range(a,b),range(c,d)) for a in range(q+1) for b in range(a,q+1)
            for c in range(b,q+1) for d in range(c,q+1) if a+(c-b)+(q-d)==1]

def check(q):
    candidates=0;direction_cases=0;solutions=0
    for X,Y in product(intervals(q),repeat=2):
        I=X+Y # labels a,c,b,d; Y order is in U indexing, reverse core order
        E=[set(range(q))-set(J) for J in I]
        if any(len(E[i]&E[j])!=2 for i in [0,1] for j in [2,3]):continue
        candidates+=1
        # All pair directions required in extras. Same-core order a<c in u,
        # d<b in v (because v reverses U order), so extras require c<a,b<d.
        target={(1,0),(2,3)} | {(i,j) for i in [0,1] for j in [2,3]} | {(j,i) for i in [0,1] for j in [2,3]}
        opts=[]
        for h in range(q):
            before=[];after=[]
            for i,J in enumerate(I):
                if h not in E[i]:continue
                # If i in X and U is earlier in u, outsider must precede U
                # in extra. For Y the core order is reversed.
                isprefix=h<J.start
                if isprefix==(i<2):before.append(i)
                else:after.append(i)
            choices=[]
            for a,b in product(permutations(before),permutations(after)):
                z=a+b;directions={(x,y) for r,x in enumerate(z) for y in z[r+1:]}
                if directions<=target:choices.append((z,directions))
            opts.append(choices)
        def go(h,used,orders):
            nonlocal solutions,direction_cases
            direction_cases+=1
            if h==q:
                if used==target:
                    solutions+=1;print('solution',q,I,orders)
                return
            for z,D in opts[h]:
                if not used&D:go(h+1,used|D,orders+[z])
        go(0,set(),[])
    print(q,'interval pairs',len(intervals(q)),'candidates',candidates,'search nodes',direction_cases,'solutions',solutions)
    return solutions
if __name__=='__main__':
    assert check(5)==0
    assert check(6)==0
