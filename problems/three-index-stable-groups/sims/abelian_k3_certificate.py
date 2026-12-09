"""Finite certificates for the abelian three-index-stability classification."""
from itertools import combinations,product

def verify(d,e,B,C):
    D={(0,0),(1%d,0),(-1%d,0),(0,1%e),(0,-1%e),(1%d,-1%e),(-1%d,1%e)}
    G=set(product(range(d),range(e)))
    assert len(B)!=len(C)
    for U in (B,C):
        assert len(U)==len(set(U)) and set(U)<=G
        assert all(((x-a)%d,(y-b)%e) not in D for (x,y),(a,b) in combinations(U,2))
        assert {((x+a)%d,(y+b)%e) for x,y in U for a,b in D}==G
    print((d,e),len(B),len(C))

if __name__=="__main__":
    cases=[
        (4,4,[(0,3),(1,0),(3,1)],[(0,3),(1,1),(2,3),(3,1)]),
        (5,5,[(0,0),(0,2),(1,3),(2,1),(3,2),(3,4)],[(0,2),(1,3),(2,4),(3,0),(4,1)]),
        (2,6,[(1,1),(1,3),(1,5)],[(0,0),(0,3)]),
        (3,6,[(0,3),(1,5),(2,0),(2,2)],[(0,1),(0,4),(1,2),(1,5),(2,0),(2,3)]),
        (2,8,[(0,3),(1,0),(1,6)],[(0,0),(1,2),(1,4),(1,6)]),
    ]
    for p in (7,11):
        B=[(x,y) for x,y in product(range(p),repeat=2) if (x-y)%p in ((0,3) if p==7 else (0,3,6))]
        C=[(x,y) for x,y in product(range(p),repeat=2) if (x+3*y)%p in ((0,) if p==7 else (0,4))]
        cases.append((p,p,B,C))
    for case in cases:verify(*case)
    print("PASS")
