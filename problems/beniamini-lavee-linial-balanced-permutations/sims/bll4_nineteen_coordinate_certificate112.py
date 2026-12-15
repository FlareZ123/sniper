#!/usr/bin/env python3
"""Exact additional witnesses for the nineteen-coordinate moment repair.
Imports the fixed standard-library seventeen/eighteen certificate.
"""
from itertools import permutations, combinations
from fractions import Fraction as Q
from bll4_eighteen_coordinate_certificate112 import (
    T17,T18,parse,profile,inverse_exact,trade_check,density_check
)
T19=['1234', '1243', '1423', '1432', '2314', '2341', '2413', '2431', '3124', '3142', '3241', '3412', '3421', '4123', '4132', '4213', '4231', '4312', '4321']
CENTER19=[-3705410285236552746520, 19459524546031603897718, -19204508778561766897119, 9129948859299471574470, -27270805911233930199040, 27668559239081055293214, -9697812530355123519488, -9512948673730781904896, 26527787361871645900800, -14288733547318975299826, 19729671863102200770201, -6984553867561081503744, 6881565939172048610801, 20543962303608203198949, -35390852001163663951374, 23713404936677692014592, -15678650297428469061602, -824761923504586453062, 11864234233505560792133, -31626943346606614773760, 34934370918214032949248, -53157700913206227059142, 43546641974827398725632, -21821382020034100985856, -19644981266256719228409, 20453016217669286055254, -8970994490126107672576, 25992221132073322113606, -26020135957604806098120, 19931667258769338793984, 10983428625494572587884, -11289381804643861921792, 14892881483801798115328, -25003182520699984019456, 23682665662793625108480, -13940395581577409593344]
ACTIVE19=[0, 3, 18, 14, 28, 25, 5, 30, 16, 12, 2, 1, 10, 17, 21, 13, 9, 24, 27]
TRADES3=[('2431','3241'),('1342','2143'),('1342','1423'),('1432','4123')]
P3=list(permutations(range(3)))
P4=list(permutations(range(4)))
G=[3,2,2,1,1,0]
ELL=[1,1,1,-1,-1,-3]

def moment_check():
    assert set(T19)==set(T18)|{'1234'}
    omitted=[p for p in P4 if p not in set(map(parse,T19))]
    assert set(omitted)==set(map(parse,['1324','1342','2134','2143','3214']))
    assert G==[profile(p,2)[(0,1)] for p in P3]
    assert ELL==[2*g-3-2*int(i==0) for i,g in enumerate(G)]
    B=[g*(g-1) for g in G]
    assert B==[6,2,2,0,0,0]
    def d(p):
        s=0
        for i,j in combinations(range(4),2):
            k,l=[t for t in range(4) if t not in (i,j)]
            s+=int(p[i]<p[j] and p[k]<p[l])
        return s
    def k(p): return d(p)-sum(a*profile(p,3)[u] for a,u in zip(ELL,P3))
    assert all(profile(p,3)[parse('312')]==0 and k(p)==0 for p in omitted)
    assert profile(parse('1423'),3)[parse('312')]==1
    assert profile(parse('1234'),3)[parse('312')]==0
    assert k(parse('1234'))==2
    cols=[]
    for p,q in TRADES3:
        p,q=map(parse,(p,q))
        assert sorted(p)==sorted(q)==list(range(4))
        assert profile(p,2)==profile(q,2)
        a,b=profile(p,3),profile(q,3)
        cols.append([b[u]-a[u] for u in P3[2:]])
    det,A=inverse_exact(list(map(list,zip(*cols))))
    assert abs(det)==1
    assert all(v.denominator==1 for row in A for v in row)
    assert G[0]-G[1]==1
    print('PASS: full triple repair determinant',det)
    print('PASS: omitted support moment relation, 312 and K forcing coefficients')
    # The parity proof for n=576m uses n/72=8m, mu2=144m(n-1).
    # These are symbolic factor identities; this finite sanity check is not
    # the proof of the unbounded integrality assertion.
    for m in range(1,21):
        n=576*m;mu2=n*(n-1)//4
        V=Q(n*(n-1)*(2*n+5),72)
        L=2*mu2-1-2*(n-3)*(n-2)
        assert V.denominator==1 and V.numerator%2==0 and L%2==1
    print('PASS: arithmetic sanity checks on admissible progression')

if __name__=='__main__':
    trade_check()
    moment_check()
    density_check(T19,CENTER19,ACTIVE19,12000000)
