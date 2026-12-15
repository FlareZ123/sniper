"""Finite induced-cover census, |S|=3, Z={a,b}, Y={y}, J subset Z.
The graph/Fourier arguments yielding the distinguished triples are analytic.
"""
from itertools import combinations, combinations_with_replacement

O=63
A,B,Y=1,2,4
S=A|B|Y
Z=A|B
F=O^S
MASKS=[m for m in range(1,O) if m.bit_count()<=3]


def private(t):
    return tuple(t[i] & ~(t[(i+1)%3]|t[(i+2)%3]) for i in range(3))


def cover(t):
    return t[0]|t[1]|t[2]==O and all(u|v!=O for u,v in combinations(t,2))


def p_ok(I,J):
    if not I or (I.bit_count()==1 and not I&J): return False
    if I.bit_count()==2 and (not I&S or I&S==Y): return False
    return True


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
            if all(oc): return False
    return True


def census(J):
    seeds=[]
    for t in combinations(MASKS,3):
        if not cover(t): continue
        P=private(t)
        if not all(p_ok(I,J) for I in P): continue
        for i,I in enumerate(P):
            if I.bit_count()!=3 or I&S not in (0,Y): continue
            j,k=[v for v in range(3) if v!=i]
            assert I==t[i]
            seeds.append((t[i],t[j],t[k]))
    pairs=[]
    for s,t in combinations_with_replacement(seeds,2):
        R,M,N=s; r,m,n=t
        shared={M,N,m,n}
        H,K=shared|{R},shared|{r}
        if not admissible(H,K,J): continue
        isolates=[z for z in (A,B) if z in (M,N) and z in (m,n)]
        assert len(isolates)==1
        a=isolates[0]; b=Z^a
        assert (M|N)==O^R and (m|n)==O^r
        assert (M|N)^a==(b|(Y if R==F else (F&~R)))
        assert (m|n)^a==(b|(Y if r==F else (F&~r)))
        for U in MASKS:
            if U&a and U!=a:
                assert not admissible(H|{U},K,J)
                assert not admissible(H,K|{U},J)
        pairs.append((s,t))
    nF=sum(r==F for r,_,_ in seeds)
    nCross=sum(s[0]==F or t[0]==F for s,t in pairs)
    out=(nF,len(seeds)-nF,len(pairs)-nCross,nCross)
    print(f"J={J}: F / y+2F seeds; y/y / F/y pairs: {out}")
    return out


if __name__=='__main__':
    assert census(A)==(1,3,3,3)
    assert census(Z)==(3,9,6,6)
