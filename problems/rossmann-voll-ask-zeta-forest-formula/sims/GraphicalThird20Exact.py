#!/usr/bin/env python3
"""Integer-only certificate of the leading local pole 58/3.
Checks graph, all three upper trees, lower tree and exact elimination.
The mathematical proof is in third-integral-local-pole-agent20.md.
"""
from GraphicalClassZeta20 import rank_tree, rank_local_elimination
from collections import Counter

G=(14,((0,3),(1,4),(2,5),(3,4),(4,5),(3,5),(6,0),(6,1),(7,10),(8,11),(9,12),(10,11),(11,12),(10,12),(13,7),(13,8),(6,10),(13,3)))
T1=((0,3),(0,14),(1,4),(1,6),(2,5),(3,4),(3,5),(7,10),(7,14),(8,11),(8,13),(9,12),(10,11),(10,12))
T2=((0,3),(0,6),(1,4),(1,6),(2,5),(2,14),(4,5),(6,10),(7,10),(7,13),(8,11),(8,13),(9,12),(11,12))
T3=((0,3),(0,6),(1,4),(1,6),(2,5),(2,14),(3,13),(4,5),(7,10),(7,13),(8,11),(8,13),(9,12),(11,12))
B=(3,3,3,2,2,2,1)*2

def main():
    n,E=G
    E={tuple(sorted(e)) for e in E}
    assert len(E)==18 and all(0<=i<j<n for i,j in E)
    H=E|{(i,n) for i in range(n)}
    C=[]
    for T in (T1,T2,T3):
        assert len(T)==n
        p=list(range(n+1))
        def find(a):
            while p[a]!=a:a=p[a]
            return a
        for i,j in T:
            assert tuple(sorted((i,j))) in H
            a,b=find(i),find(j);assert a!=b;p[a]=b
        deg=Counter(v for e in T for v in e)
        C.append(tuple(2-deg[i] for i in range(n)))
    coeff=tuple(sum(c[i] for c in C) for i in range(n))
    assert coeff==(0,0,1,0,0,0,0,0,0,3,0,0,0,0)
    print('three-tree upper certificate:',coeff)
    w=B+(0,)
    hist=Counter(w[i]+w[j] for i,j in H)
    assert hist[5]==6 and not any(k>5 for k in hist)
    # Heavy graph (>3) is exactly two components of size 7 and isolated root.
    heavy={e for e in H if w[e[0]]+w[e[1]]>3}
    assert all((i<7 and j<7) or (7<=i<14 and 7<=j<14) for i,j in heavy)
    assert sum(B)==32
    maxW=6*5+6*4+2*3
    assert sum(w[i]+w[j] for i,j in T1)==maxW==60
    assert rank_tree(G,B)==28
    assert sum(B)-rank_tree(G,B)==4
    for k in (3,6,9,12,15):
        b=tuple(x*(k//3) for x in B)
        for p in (2,3,5):
            x=tuple(p**(k-d) for d in b)
            assert rank_local_elimination(G,x,p,k)==28*k//3
        assert sum(b)-rank_tree(G,b)==4*k//3
    print('PASS: three-tree certificate, lower witness, 15 exact modular image comparisons')

if __name__=='__main__':main()
