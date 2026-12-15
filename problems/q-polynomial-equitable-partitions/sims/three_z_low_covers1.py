"""Finite induced-cover test for the three-gap/three-Z branch.
The BB-coatom and mixed-complement implications are proved in the manuscript.
"""
from itertools import combinations, combinations_with_replacement

O=63
A,B,C=1,2,4
S=A|B|C
F=O^S
MASKS=[m for m in range(1,O) if m.bit_count()<=3]


def private(t):
    return tuple(t[i] & ~(t[(i+1)%3]|t[(i+2)%3]) for i in range(3))


def cover(t):
    return t[0]|t[1]|t[2]==O and all(u|v!=O for u,v in combinations(t,2))


def p_ok(I,J):
    if not I or (I.bit_count()==1 and not I&J): return False
    if I.bit_count()==2 and (not I&S or I&S==B): return False
    return True


def sh_ok(I,J):
    return (I&S).bit_count()>=2 or (I.bit_count()==1 and bool(I&J))


def admissible(F0,F1,J):
    for H,K in ((F0,F1),(F1,F0)):
        if any(u|v==O for u,v in combinations(H,2)): return False
        sh=[u for u in H if any(u&~v==0 for v in K)]
        if any((u|v).bit_count()>=5 for u,v in combinations(sh,2)): return False
        for t in combinations(H,3):
            if not cover(t): continue
            P=private(t)
            if not all(p_ok(I,J) for I in P): return False
            oc=[any(I&~v==0 for v in K) for I in P]
            if all(oc) or any(sh and not sh_ok(I,J) for I,sh in zip(P,oc)): return False
    return True


def census(J):
    seeds=[]
    for t in combinations(MASKS,3):
        if not cover(t): continue
        P=private(t)
        if not all(p_ok(I,J) for I in P): continue
        for i,I in enumerate(P):
            if I.bit_count()!=3 or I&S not in (0,B): continue
            j,k=[v for v in range(3) if v!=i]
            if not sh_ok(P[j],J) or not sh_ok(P[k],J): continue
            assert I==t[i]
            seeds.append((t[i],t[j],t[k]))
    survivors=[]
    for s,t in combinations_with_replacement(seeds,2):
        R,M,N=s; r,m,n=t
        shared={M,N,m,n}
        if admissible(shared|{R},shared|{r},J): survivors.append((s,t))
    types=(sum(r==F for r,_,_ in seeds),sum(r!=F for r,_,_ in seeds))
    print(f"J={J}: foreign / b+foreign seeds {types}; paired seeds surviving {len(survivors)}")
    return types,len(survivors)


if __name__=='__main__':
    assert census(A)==((1,0),0)
    assert census(A|C)==((3,3),0)
