"""Finite base witnesses for the generalized-dicyclic all-k theorem.
All tests are direct multiplication/packing checks, not a search claim.
"""
from itertools import product


def dic_table(moduli,z):
    H=list(product(*(range(m) for m in moduli)))
    G=[(a,b) for b in (0,1) for a in H]
    ix={g:i for i,g in enumerate(G)}
    def mul(g,h):
        a,b=g;c,d=h
        return (tuple((u+(-1 if b else 1)*v+b*d*w)%m
                      for u,v,w,m in zip(a,c,z,moduli)),b^d)
    T=[[ix[mul(g,h)] for h in G] for g in G]
    return G,ix,T


def is_maximal(T,A,B):
    P={T[a][b] for a in A for b in B}
    return len(P)==len(A)*len(B) and all(any(T[a][x] in P for a in A)
                                         for x in range(len(T)))


def inv(T,x):
    return T[x].index(0)


def differences(T,A):
    R={T[inv(T,a)][b] for a in A for b in A}
    L={T[a][inv(T,b)] for a in A for b in A}
    return R,L


# Dic_3 and Dic_4, with elements a^i and a^i x indexed i and 2m+i.
for m,A,B,C in [
    (3,(0,1,6),(0,2,4),(0,3,7,10)),
    (4,(0,1,8),(0,2,5),(0,2,4,6)),
]:
    _,_,T=dic_table((2*m,),(m,))
    assert len(B)!=len(C) and is_maximal(T,A,B) and is_maximal(T,A,C)
    print('right instability at k=3 verified for Dic',m)

# Extra base H=C8 x C2, z=(4,0). At k=9, left D is full, right D not full.
S=[(0,0),(0,1),(1,0)]
U=[(1,1),(2,0),(2,1),(3,0),(3,1),(6,0)]
G,ix,T=dic_table((8,2),(4,0))
A=tuple(ix[(s,0)] for s in S)+tuple(ix[(u,1)] for u in U)
R,L=differences(T,A)
assert len(A)==9 and len(L)==32 and ix[((0,0),1)] not in R
assert len({T[a][ix[((0,0),1)]] for a in A}.intersection(A))==0
print('ordinary instability at k=9 verified for C8 x C2, z=(4,0)')

# Universal cyclic quotient constructions at q=6,7; both central extensions
# C_{2q} and C_q x C2 are permitted, and both are checked.
for q in (6,7):
    for moduli,z,section in [((2*q,),(q,),lambda i:(i,)),
                            ((q,2),(0,1),lambda i:(i,0))]:
        G,ix,T=dic_table(moduli,z)
        plusz=lambda a:tuple((x+y)%m for x,y,m in zip(a,z,moduli))
        S=[section(i) for i in (0,1,3)]+[plusz(section(0))]
        U=[section(i) for i in range(q) if i not in (0,1,3)]+[plusz(section(2))]
        A=tuple(ix[(s,0)] for s in S)+tuple(ix[(u,1)] for u in U)
        R,L=differences(T,A)
        assert len(A)==q+2 and len(L)==4*q and len(R)<4*q
        print('small cyclic quotient upper witness',moduli,'verified')
print('all finite base witnesses PASS')
