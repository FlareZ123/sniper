#!/usr/bin/env python3
"""Irredundant all-n classification; no isomorphism search on the large graph.
Each yielded tuple consists of (kernel order/code, never-vertex count,
finite skeleton code, multiplicities of nonempty subsets of never vertices).
"""
from collections import Counter
from itertools import permutations, product
from pathlib import Path
from verify_catalogue33 import adjacency, encode, independent, connected, load


def automorphisms(A):
    n=len(A)
    return [p for p in permutations(range(n))
            if all(A[p[i]].bit_count()==A[i].bit_count() for i in range(n))
            and encode(A,p)==encode(A,tuple(range(n)))]


def weak_compositions(n,k):
    if k==0:
        if n==0:yield ()
    elif k==1:yield (n,)
    else:
        for a in range(n+1):
            for b in weak_compositions(n-a,k-1):yield (a,)+b


def skeletons(H,f):
    w=len(H);g=encode(H,tuple(range(w)));j=w*(w-1)//2
    group=[(p, q, p+tuple(w+i for i in q))
           for p in automorphisms(H) for q in permutations(range(f))]
    for k in range(1<<((w+f)*(w+f-1)//2-j)):
        s=g|(k<<j);A=adjacency(w+f,s)
        orbit=[(encode(A,p),q) for _,q,p in group]
        if min(t for t,_ in orbit)!=s:continue
        # q maps new never positions to old ones; maps new masks to old masks.
        actions={tuple(sum(1<<q[i] for i in range(f) if T>>i&1)-1
                       for T in range(1,1<<f)) for t,q in orbit if t==s}
        yield s,A,sorted(actions)


def extension_tests(H,A,b,f):
    w=len(H);F=[v>>w for v in A[w:]]
    tests=[]
    for U in range(1,1<<f):
        if not independent(F,U):continue
        forbidden=0
        for i in range(f):
            if U>>i&1:forbidden|=A[w+i]&((1<<w)-1)
        h=max(S.bit_count() for S in range(1<<w) if not S&forbidden and independent(H,S))
        req=U.bit_count()+h-b+1
        if req>0:tests.append((tuple(T-1 for T in range(1,1<<f) if U&T),req))
    return tests


def admissible(A,w,p,tests):
    if any(sum(p[i] for i in idx)<req for idx,req in tests):return False
    B=A[:]
    for T,v in enumerate(p,1):
        if not v:continue
        for i in range(T.bit_length()):
            if T>>i&1:B[w+i]|=(T^(1<<i))<<w
    return connected(B)


def classify(n,wanted=None):
    for (a,b,T),codes in sorted(load(Path(__file__).with_name('catalogue33.txt')).items()):
        if wanted is not None and T!=wanted:continue
        f=4-a;c=n-4-b
        if c<0 or (not f and c):continue
        for g in sorted(codes):
            H=adjacency(a+b,g);w=len(H)
            if not f:
                if connected(H):yield T,(w,g,0,g,())
                continue
            for s,A,actions in skeletons(H,f):
                tests=extension_tests(H,A,b,f)
                for p in weak_compositions(c,(1<<f)-1):
                    if not admissible(A,w,p,tests):continue
                    if any(tuple(p[i] for i in act)<p for act in actions):continue
                    yield T,(w,g,f,s,p)


if __name__=='__main__':
    import sys
    if len(sys.argv)>1:
        n=int(sys.argv[1]);wanted=int(sys.argv[2]) if len(sys.argv)>2 else None
        C=Counter(T for T,_ in classify(n,wanted));print(n,dict(sorted(C.items())))
    else:
        exact={5:{5:1},6:{1:1,2:2,3:4,4:7,5:8,6:7,7:4,8:1},
               7:{1:101,2:138,3:112,4:90,5:43,6:25,7:9,8:5,9:1},
               8:{1:2049,2:1363,3:528,4:260,5:71,6:28,7:4,8:4,9:1}}
        for n,expected in exact.items():
            C=Counter(T for T,_ in classify(n));assert C==expected,(n,C,expected)
            print(n,dict(sorted(C.items())),flush=True)
        for n in (9,10,100):
            for T,expected in ((5,69),(6,24),(8,4)):
                assert sum(1 for _ in classify(n,T))==expected
            print(n,'high-count classes PASS',flush=True)
