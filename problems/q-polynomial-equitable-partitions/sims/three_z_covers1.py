"""Exact bitmask census of the terminal three-Z higher-gap cover gates.
The Fourier and projection lemmas supplying these necessary gates are analytic.
No bound on prime-power exponents is imposed.
"""
from itertools import combinations

O = 63
A, B, C = 1, 2, 4
Z = A | B | C
MASKS = [m for m in range(1, O) if m.bit_count() <= 3]

def private(t):
    return tuple(t[i] & ~(t[(i+1)%3] | t[(i+2)%3]) for i in range(3))


def cover(t):
    return (t[0] | t[1] | t[2]) == O and all((x|y) != O for x,y in combinations(t,2))


def shared(I):
    z = (I & Z).bit_count()
    return z >= 2 or I == A


def private_ok(I, S):
    Y = S & ~Z
    n = I.bit_count()
    if n == 0 or not I & S or (n == 1 and I != A):
        return False
    if n == 2 and not I & Z and (I & Y).bit_count() != 2:
        return False
    # The small Z coatom is BB and all foreign primes separate A,B,C.
    if I & B and not I & (A|C):
        if n == 2 or (n == 3 and (I & Y).bit_count() != 2):
            return False
    return True


def admissible(F,G,S):
    for H,K in ((F,G),(G,F)):
        if any((u|v)==O for u,v in combinations(H,2)):
            return False
        opp = [u for u in H if any((u & ~v)==0 for v in K)]
        if any((u|v).bit_count() >= 5 for u,v in combinations(opp,2)):
            return False
        for t in combinations(H,3):
            if not cover(t):
                continue
            P = private(t)
            if not all(private_ok(I,S) for I in P):
                return False
            oc = [any((I & ~v)==0 for v in K) for I in P]
            if all(oc) or any(sh and not shared(I) for I,sh in zip(P,oc)):
                return False
    return True


def census(k):
    S = (1 << k)-1
    seeds=[]
    for t in combinations(MASKS,3):
        if not cover(t):
            continue
        P=private(t)
        if not all(private_ok(I,S) for I in P):
            continue
        for i in range(3):
            if P[i] & Z:
                continue
            j,l=[j for j in range(3) if j!=i]
            if not shared(P[j]) or not shared(P[l]):
                continue
            if P[j] != A:
                j,l=l,j
            assert P[j]==A and P[l] & Z == B|C
            seeds.append((t[i],t[j],t[l],P[i],P[j],P[l]))
    pairs=[]
    for s,t in combinations(seeds,2):
        R,M,N,*_=s
        r,m,n,*_=t
        common={M,N,m,n}
        F,G=common|{R},common|{r}
        if not admissible(F,G,S):
            continue
        assert k==6
        assert R==s[3] and r==t[3] and R.bit_count()==r.bit_count()==2 and R!=r
        assert M==m==A and N==(Z & ~A)|(O & ~Z & ~R) and n==(Z & ~A)|(O & ~Z & ~r)
        for U in MASKS:
            if U&A and U&(B|C):
                assert not admissible(F|{U},G,S)
                assert not admissible(F,G|{U},S)
        pairs.append((s,t))
    print(f"|S|={k}: {len(seeds)} seeds, {len(pairs)} compatible pairs")
    return len(seeds),len(pairs)


if __name__ == "__main__":
    out=[census(k) for k in (4,5,6)]
    assert out==[(1,0),(6,0),(16,3)]
    print(out)
