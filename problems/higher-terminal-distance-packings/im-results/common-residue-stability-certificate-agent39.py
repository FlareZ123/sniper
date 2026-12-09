"""Exact certificate for the five-label balanced-cut lemma.

No external dependencies. Labels 0,...,4, quadruples in lexicographic order.
"""
from fractions import Fraction
from itertools import combinations, permutations, product

V=tuple(range(5))
E=tuple(combinations(V,2))
Q=tuple(combinations(V,4))
MATCHES=tuple((frozenset(((a,b),(c,d))),
               frozenset(((a,c),(b,d))),
               frozenset(((a,d),(b,c)))) for a,b,c,d in Q)
# pattern, equal-weight cut list, constraint list with repetitions,
# denominator for constraints, orbit size
CERTS=(
 ('00000','03 13','02+14 04+12 03+24 13+24',2,15),
 ('00001','04 12','03+12 04+13 04+23 12+34',2,60),
 ('00100','01 02 14 24','02+13 01+34 03+24 14+23',2,30),
 ('00101','01 02 14 24','02+13 01+34 03+24 14+23',2,60),
 ('00102','12 24 34','02+13 03+12 04+12 01+34 01+34 03+24',3,60),
 ('00112','12 34','03+12 04+12 01+34 02+34',2,12),
 ('01210','04 14','02+13 03+12 04+23 14+23',2,6),
)

def edge(s):return tuple(map(int,s))
def matching(s):return frozenset(edge(x) for x in s.split('+'))

def rename(pattern,p):
    out=[None]*5
    for i,j in enumerate(pattern):
        q=tuple(sorted(p[v] for v in Q[i])); ni=Q.index(q)
        m=frozenset(tuple(sorted((p[u],p[v]))) for u,v in MATCHES[i][j])
        out[ni]=MATCHES[ni].index(m)
    return tuple(out)

def verify():
    seen=set()
    for pat,cutstr,pairstr,den,size in CERTS:
        pattern=tuple(map(int,pat)); cuts=[set(edge(s)) for s in cutstr.split()]
        constraints=[matching(s) for s in pairstr.split()]
        permitted={m for i,ms in enumerate(MATCHES) for j,m in enumerate(ms) if j!=pattern[i]}
        assert all(m in permitted for m in constraints)
        assert Fraction(len(constraints),den)==2
        for e in E:
            lhs=Fraction(sum((e[0] in c)==(e[1] in c) for c in cuts),len(cuts))
            rhs=Fraction(sum(e in m for m in constraints),den)
            assert lhs<=rhs,(pat,e,lhs,rhs)
        orbit={rename(pattern,p) for p in permutations(V)}
        assert len(orbit)==size and not (seen&orbit)
        seen|=orbit
    assert seen==set(product(range(3),repeat=5))
    print('PASS: 7 exact certificate orbits; all 243 matching selections covered.')

if __name__=='__main__':verify()
