"""Replay exact examples; no floating-point arithmetic or dependencies."""
from fractions import Fraction as F
from itertools import combinations
from enum_exact import maps,templates
from exact_rays import forest,solve,certificate,generic,angle_rays,mul

THIN=[(-5,-5),(-20,-19),(-1,-5),(20,14),(3,2)]
CHAIN=[(0,0),(1,-1),(2,-4),(3,-9),(F(3,2),10)]
CHAIN2=[(0,0),(1,-1),(2,-4),(3,-9),(100,100)]
T_THIN=(6,4,(0,1,2,4,5),(((0,0),(1,0),(2,0),(6,0),(7,1)),((0,0),(7,0),(8,0),(5,0)),((2,0),(3,0),(9,0),(6,0)),((3,0),(4,0),(5,0),(8,0),(9,1)),((6,0),(9,0),(8,0),(7,0))))
T_CHAIN=(7,4,(0,1,2,3,4),(((0,0),(1,0),(7,0),(8,1),(6,0)),((1,0),(2,0),(9,0),(7,0)),((2,1),(3,0),(4,0),(5,0),(10,1),(9,0)),((5,0),(6,0),(8,0),(10,0)),((7,0),(9,0),(10,0),(8,0))))

def check_no_four(P,r,ts):
    assert generic(P)
    # The only non-tree four-piece template is the cyclic four-original ear.
    for ix in combinations(range(5),4):
        a=angle_rays([P[i] for i in ix]);assert mul(a[0],a[2])[1]!=0
    for t in ts:
        if not forest(t)[3]:assert solve(P,t,[]) is None
    return True

if __name__=='__main__':
    ms4=maps(4,5);ms5=maps(5,5);assert len(ms4)==6 and len(ms5)==74
    t4={r:templates(4,5,r,ms4) for r in [(),(2,),(1,2),(1,3)]}
    t5={r:templates(5,5,r,ms5) for r in t4}
    assert [len(t4[r]) for r in t4]==[65,26,2,11]
    assert [len(t5[r]) for r in t5]==[1511,725,138,351]
    for P,r,t,z in [(THIN,(),T_THIN,[F(39,17)]),(CHAIN,(1,2),T_CHAIN,[])]:
        assert t in t5[r] and check_no_four(P,r,t4[r])
        pts=solve(P,t,z);assert pts is not None and certificate(P,t,pts)
        print('exact minimum 5, input',P,'half-angle parameters',z)
    assert generic(CHAIN2)
    for t in t4[(1,2)]:
        pts=solve(CHAIN2,t,[])
        if pts is not None:assert certificate(CHAIN2,t,pts);break
    else:raise AssertionError('four-piece example failed')
    print('exact minimum 4, input',CHAIN2)
