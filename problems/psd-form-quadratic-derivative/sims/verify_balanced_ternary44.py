#!/usr/bin/env python3
"""Exact certificate for the fractional 3x3x3 line-stochastic vertex.

No LP solver or floating point arithmetic is used in this verifier.
"""
from collections import defaultdict
from functools import reduce
from itertools import product, permutations
from math import gcd, factorial

DEN = 77030722868339160
WEIGHTS = (2,0,0,0,1,1,0,1,1,0,1,1,1,1,0,1,0,1,0,1,1,1,0,1,1,1,0)
DATA = """\
0,0,0,0,0,0,0,1,-1 52100285068614720
0,0,0,0,1,-1,-1,0,1 46034203971922960
0,0,0,0,1,-1,0,-1,1 162984269129483340
0,0,0,1,-1,0,-1,0,1 89438453844490080
0,0,0,1,-1,0,1,-1,0 118815972473798520
0,0,1,-1,0,2,-1,2,0 3532328868783420
0,0,1,-1,0,2,0,2,-1 2752569536436150
0,0,1,-1,0,2,2,-1,0 2509117326746920
0,0,1,-1,0,2,2,0,-1 795267522981860
0,0,1,0,-1,2,2,-1,0 3011368391334120
0,0,2,0,1,1,0,1,1 48324479632739100
0,0,2,0,1,1,1,0,1 40142372846803200
0,0,2,1,0,1,1,0,1 75766687098907940
0,0,2,1,0,1,1,1,0 59614299302007220
0,0,3,0,1,2,1,2,0 978766998304870
0,0,3,0,1,2,2,1,0 7286850570894250
0,0,3,0,1,2,3,0,0 271352107808220
0,0,3,0,1,2,4,-1,0 1075185160730
0,0,3,0,1,2,4,0,-1 21884472726625
0,0,3,1,0,2,1,2,0 3189391228978740
0,1,-4,-4,0,1,0,-2,-1 43122384752850
0,1,-4,-2,-1,0,0,1,-4 68995815604560
0,1,-3,-1,-1,0,1,0,-3 257203229853510
0,1,-2,0,-2,1,0,1,-2 2709618728101660
0,1,-1,-1,0,1,-1,0,1 3086438758242120
0,1,-1,-1,0,1,0,-1,1 37072694589152400
0,1,-1,-1,0,1,1,-1,0 73975444404024990
0,1,1,-1,0,3,0,1,1 366247823519520
0,1,1,-1,0,3,3,-1,0 42867204975585
0,1,1,0,1,1,0,1,1 10834694452898240
0,1,1,0,1,1,2,0,0 261163487470030560
0,1,1,1,0,1,1,0,1 125558366053934790
0,1,2,0,1,2,0,1,2 2371034526448590
0,1,2,0,1,2,1,0,2 4081795950112920
0,1,2,1,0,2,1,0,2 244331114787810
0,1,2,1,0,2,1,2,0 784481804626230
0,1,2,1,0,2,2,1,0 740449395632580
0,1,2,1,0,2,3,0,0 342937639804680
1,-2,0,-2,0,1,1,-2,0 258351100572540
1,-1,0,1,-1,0,1,-1,0 71402295740858560
1,0,0,2,-1,0,2,-1,0 1228811444440056
1,0,1,1,0,1,2,0,0 110675148414627600
1,0,2,1,0,2,1,0,2 270037310542704
1,0,2,1,0,2,1,2,0 3779012311077904
1,0,2,1,0,2,2,1,0 1611735728286780
1,0,2,1,0,2,3,0,0 2041987898163696
1,0,2,2,0,1,2,0,1 178356044216520
2,-1,0,2,-1,0,2,-1,0 5632018395685074
2,-1,0,2,-1,0,2,0,-1 30052141474644
2,0,1,2,0,1,2,1,0 5943085867354150
2,0,1,2,0,1,3,0,0 2184927012942360
"""
NODES = list(product(range(3), repeat=3))
PERMS = list(permutations(range(3)))
INDEX = {v: i for i,v in enumerate(NODES)}

def canon(v):
    g = reduce(gcd, (abs(a) for a in v), 0)
    assert g > 0
    v = tuple(a // g for a in v)
    return v if next(a for a in v if a) > 0 else tuple(-a for a in v)

def image(v, p, s):
    return tuple(s[i][v[p[i]]] for i in range(3))

def groups():
    return [(p,(a,b,c)) for p,a,b,c in product(PERMS,repeat=4)
            if all(WEIGHTS[i] == WEIGHTS[INDEX[image(v,p,(a,b,c))]]
                   for i,v in enumerate(NODES))]

def orbit(v, group):
    out = set()
    for p,s in group:
        b = [0]*9
        for i,j in product(range(3),repeat=2):
            b[3*i+s[i][j]] = v[3*p[i]+j]
        out.add(canon(b))
    return out

def chart(v):
    assert sum(v[:3]) == sum(v[3:6]) == sum(v[6:])
    return (sum(v[:3]),v[1],v[2],v[4],v[5],v[7],v[8])

def powers(d,k):
    if k==1:
        yield (d,)
    else:
        for i in range(d+1):
            for r in powers(d-i,k-1):
                yield (i,)+r

def monomial(v,e):
    a=1
    for x,k in zip(v,e):
        a *= x**k
    return a

def multi(e):
    return factorial(sum(e))//reduce(lambda a,k:a*factorial(k),e,1)

def power(v,d):
    return {e:multi(e)*monomial(v,e) for e in powers(d,7)}

def add(a,b,c=1):
    for e,v in b.items():
        a[e] += c*v

def main():
    group=groups()
    assert len(group)==24
    assert sum(WEIGHTS)==18
    for axis in range(3):
        others=[a for a in range(3) if a!=axis]
        for x,y in product(range(3),repeat=2):
            assert sum(WEIGHTS[i] for i,v in enumerate(NODES)
                       if v[others[0]]==x and v[others[1]]==y)==2
    q=defaultdict(int)
    a=defaultdict(int)
    for i,v in enumerate(NODES):
        x=(1,)+tuple(int(j==k) for j in v for k in (1,2))
        add(q,power(x,4),WEIGHTS[i])
        add(a,power(x,2),WEIGHTS[i])
    target=defaultdict(int)
    for e,x in q.items():
        for f,y in a.items():
            target[tuple(u+v for u,v in zip(e,f))]+=30*DEN*x*y
    lhs=defaultdict(int)
    seen=set()
    n=0
    for line in DATA.splitlines():
        vec,num=line.split()
        v=tuple(map(int,vec.split(',')))
        num=int(num)
        assert len(v)==9 and num>0
        assert all(sum(x!=0 for x in v[i:i+3])<=2 for i in (0,3,6))
        o=orbit(v,group)
        assert not seen.intersection(o)
        seen.update(o)
        n+=1
        for u in o:
            add(lhs,power(chart(u),6),num)
    E=list(powers(6,7))
    assert n==51
    assert len(E)==924
    assert all(lhs[e]==target[e] for e in E)
    print(f"PASS: {n} positive orbits, {len(seen)} rays, {len(E)} integer coefficient identities")

if __name__=="__main__":
    main()
