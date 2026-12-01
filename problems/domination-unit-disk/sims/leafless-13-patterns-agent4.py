#!/usr/bin/env python3
"""Exhaustive degree-two neighborhood patterns for the last order-13 candidate."""
from itertools import permutations
from math import comb
N=13;C=3
target=(0,0,0,54,270,702,1188,1395,1161,686,283,78,13,1)
reps=[(25,26,28),(41,42,52),(11,19,28),(35,11,52),(7,11,13),(7,11,21)]
def patterns():
    for edges in range(8):
        E=[{i} for i in range(C)];k=0
        for i in range(C):
            for j in range(i):
                if edges>>k&1:E[i].add(j);E[j].add(i)
                k+=1
        deg=[3-len(a) for a in E]
        def go(i,rem,types):
            if i==8:
                if not any(rem):yield types
                return
            mx=min(rem[j] for j in range(C) if i>>j&1)
            for k in range(mx+1):
                yield from go(i+1,[rem[j]-k*(i>>j&1) for j in range(C)],types+[k])
        for ts in go(1,deg,[]):
            Ns=[sum(1<<j for j in e) for e in E];a=C
            for t,k in enumerate(ts,1):
                for _ in range(k):
                    for i in range(C):
                        if t>>i&1:Ns[i]|=1<<a
                    a+=1
            assert a<=N
            if len(set(Ns))<3 or not any((Ns[i]&Ns[j]).bit_count()==2 for i in range(C) for j in range(i)):continue
            yield Ns
def hitpoly(Es):
    # Direct subset counts, independent of the C++ inclusion-exclusion routine.
    d=[0]*(N+1)
    for S in range(1<<N):
        if all(S&e for e in Es):d[S.bit_count()]+=1
    return tuple(d)
def maxgraph(Ns):
    Rmask=((1<<N)-1)^((1<<C)-1)
    return hitpoly(Ns+[Rmask|sum((1<<i) for i in range(C) if Ns[i]>>v&1) for v in range(C,N)])
def key(ns):
    z=(ns[0]|ns[1]|ns[2]).bit_count();out=[]
    for p in permutations(range(3)):
        for q in permutations(range(3,z)):
            m=p+q;a=[0]*3
            for i,n in enumerate(ns):
                a[m[i]]=sum(1<<m[j] for j in range(z) if n>>j&1)
            out.append(tuple(a))
    return min(out)
if __name__=='__main__':
    pats=list(patterns())
    p1=[ns for ns in pats if all(x>=y for x,y in zip(hitpoly(ns),target))]
    p2=[ns for ns in p1 if all(x>=y for x,y in zip(maxgraph(ns),target))]
    assert (len(pats),len(p1),len(p2))==(25,19,19)
    assert {key(ns) for ns in p2}=={key(ns) for ns in reps}
    print('25 patterns, 19 survive two polynomial bounds, six isomorphism representatives:',reps)
