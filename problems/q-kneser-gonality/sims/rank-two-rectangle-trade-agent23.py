#!/usr/bin/env python3
"""Exact finite-field verification of three double-quadric complement witnesses."""
from itertools import product
WITNESSES = {
3: [(48,37),(39,64),(75,46),(66,73),(27,1),(9,3)],
5: [(105,1),(5,251),(205,376),(155,501),(580,276),(30,401),(605,526),(230,301),(455,426),(405,551),(480,326),(530,451),(80,576),(280,351),(355,476),(330,601),(25,126),(125,55)],
7: [(203,1),(1085,344),(7,687),(1281,1030),(2016,1716),(2212,2059),(56,393),(1330,736),(546,1079),(2310,1765),(1183,2108),(497,442),(1673,785),(1575,1128),(1428,1814),(1967,2157),(1918,491),(399,834),(938,1177),(301,1863),(840,2206),(889,540),(987,883),(154,1226),(742,1912),(252,2255),(2261,589),(1869,932),(2114,1275),(644,1961),(595,2304),(1624,638),(2359,981),(1771,1324),(1232,2010),(1526,2353),(49,1373),(343,105)]
}
def verify(q,pairs):
    def norm(v):
        f=next(a for a in v if a%q)
        return tuple(a*pow(f,-1,q)%q for a in v)
    def line(u,v):
        L={norm(v)} | {norm(tuple(a+s*b for a,b in zip(u,v))) for s in range(q)}
        assert len(L)==q+1
        return L
    def unpack(x):return tuple(x//q**i%q for i in range(4))
    P={(0,)*i+(1,)+z for i in range(4) for z in product(range(q),repeat=3-i)}
    corners={tuple(int(i==j) for i in range(4)) for j in range(4)}
    def rulings(c):
        return ([line((1,0,s,0),(0,1,0,c*s)) for s in range(1,q)],
                [line((1,s,0,0),(0,0,1,c*s)) for s in range(1,q)])
    R,S=rulings(1);T,U=rulings(2)
    target={v for v in P if (v[0]*v[3]-v[1]*v[2])%q==0 or (v[0]*v[3]-2*v[1]*v[2])%q==0}-corners
    for A in [R+U,S+T]:
        assert len(A)==2*q-2 and sum(map(len,A))==len(set.union(*A))
        assert set.union(*A)==target
    C=[line(unpack(u),unpack(v)) for u,v in pairs]
    assert len(C)==q*q-2*q+3
    assert sum(map(len,C))==len(set.union(*C))
    assert set.union(*C)==P-target
    print("q =",q,": exact trade and",len(C),"complement lines PASS")
if __name__=="__main__":
    for q,pairs in WITNESSES.items():verify(q,pairs)
