"""Exact finite witness for R(k)<=8k+2499. Python 3, no dependencies.
The period parameters are Agent26's immutable period304 proof.
All sums/differences below are ordinary integer sets, not modular.
"""
H=(0,2,3,4,7,11,12,14)
B=304
P=((1494,-95),(906,-57),(1070,-57),(817,-57),(1433,-95),(213,57),
(998,-64),(918,-64),(151,48),(167,48),(1624,-96),(1352,-96),
(57,16),(377,-16),(186,64),(266,64),(267,128),(107,128),
(172,128),(12,128),(109,144),(61,144),(2078,-128),(126,128),
(1983,-128),(31,128),(2016,-144),(48,144),(2193,-144),(2145,-144),
(18,128),(1970,-128),(1299,-80),(1123,-80),(228,16),(244,-16),
(373,-16),(53,16))
LENS=((442,82,258,710,732,377,1,370,1,376,383,1),
(58,109,117,224,457,29,321,149,30,172,166,58))
EXTRA=(
((3705,1),(2180,-1),(1747,1),(2054,1),(2022,1),(3686,1),(1808,1),(1898,1),(3706,-1),(1899,-1),(2202,1),(3725,-1),(1989,1),(1762,1),(1970,-4),(1730,1),(3629,4),(2040,11),(2004,-11),(1707,12)),
((2254,-1),(2348,1),(2667,1),(2938,1),(2470,-1),(2650,1),(2521,1),(2765,-1),(2793,1),(2624,1),(2489,1),(2581,1),(2847,1),(2733,1),(2771,1),(2899,-1),(2277,-1),(2397,-1),(2347,-1),(2724,-1),(2225,1),(2554,1),(2836,-1),(2702,-1),(2550,-1),(2323,-1),(2611,-1),(2418,1),(2445,-1),(2288,1),(2799,1),(2354,1),(2923,-1),(2257,1),(2876,-1),(2483,1),(2400,1),(2922,1),(2294,1),(2905,-1),(2696,-1),(2630,1),(2377,1),(2617,-1),(2791,-1),(2816,1),(2341,-1),(2742,2),(2451,-1),(2545,2),(2498,2),(2575,1),(2727,1),(2718,-1),(2944,1),(2882,-1),(2450,1),(2841,1),(2519,11),(1295,14),(2231,12),(1475,-12),(2755,-25)),
((1696,1),(1027,1),(935,-1),(1061,1),(1723,1),(773,1),(1738,1),(1681,1),(1778,1),(1814,-1),(1173,1),(1095,-1),(1754,1),(841,-1),(1015,-1),(751,-2),(1823,-2),(1493,-1),(1050,-2),(893,-2),(955,-1),(1117,2),(714,-2),(1717,1),(1247,2),(1218,2),(1464,1),(589,-2),(1205,1),(1130,4),(916,-4),(1258,4),(725,-4),(628,-4),(1279,2),(906,4),(1256,4),(1248,-7),(1101,-1),(647,-7),(684,-2),(1702,1),(1806,-5),(701,5),(890,-12),(1107,-15),(769,12),(679,31)),
((1516,6),(1442,-1),(1403,-5),(1657,-21),(1846,-1),(1413,3),(1665,-1),(1872,1),(1359,-3),(1628,-6),(1611,-6),(1382,18),(1637,-8),(1567,-18),(1647,-2),(335,7),(1547,7),(421,-4),(1420,-2),(1642,-10),(1845,1),(1566,6),(1349,6),(469,-13),(1340,15),(1865,-1),(495,-2),(1399,15),(1866,1)))
EXPECTED=((906,6820,6819),(868,5812,5811),(408,3545,3539),(271,3317,3287))
def tile(a,d):
    assert d
    return {a+d*h for h in H}
def exact(S):
    return len(S),len({x+y for x in S for y in S}),len({x-y for x in S for y in S})
def bitcheck(S):
    a=sum(1<<x for x in S);s=d=0
    for x in S:
        s|=a<<x;d|=a>>x
    return len(S),s.bit_count(),2*d.bit_count()-1
def check_partition(parts,U):
    assert all(parts) and set().union(*parts)==U
    assert sum(map(len,parts))==len(U)
def main():
    assert exact(set(H))==(8,26,25)
    T=[tile(a,d) for a,d in P]
    assert len(T)==38 and min(map(min,T))>=0
    assert sorted(x%B for t in T for x in t)==list(range(B))
    q={x%B:x//B for t in T for x in t}
    F={r+B*j for r,x in q.items() for j in range(x)}
    m=max(F)+1
    assert (len(F),m,max(q.values()))==(595,1890,7)
    FL={m-1-x for x in F};FR=set(range(m))-F
    capsets=[]
    for i,R in enumerate((FL,FR)):
        Q=sum(LENS[i]);U=R|set(range(m,Q))
        A=set();z=0
        for j,w in enumerate(LENS[i]):
            assert w>0
            if j%2==0:A.update(range(z,z+w))
            z+=w
        assert z==Q
        A&=U
        pieces=[]
        for j,S in enumerate((A,U-A)):
            rest=set(S);idx=2*i+j
            assert bitcheck(rest)[1]>bitcheck(rest)[2]
            for a,d in EXTRA[idx]:
                t=tile(a,d)
                assert len(t)==8 and t<=rest
                assert exact(t)==(8,26,25)
                pieces.append(t);rest-=t
                c=bitcheck(rest);assert c[1]>c[2]
            c=exact(rest);assert c==EXPECTED[idx]==bitcheck(rest)
            assert c[1]>c[2]
            pieces.append(rest)
        check_partition(pieces,U);capsets.append(pieces)
    QL,QR=map(sum,LENS);J=QL-m;C=sum(map(len,capsets))
    assert (QL,QR,J,C)==(3733,1890,1843,164)
    assert list(map(len,capsets))==[85,79]
    assert J+QR-8*C+2*39==2499
    for L in (7,8,10):
        strip=[{J+x+B*j for x in t} for t in T for j in range(L)]
        U=({J+x for x in range(B*L)}-{J+x for x in F})|{J+B*L+x for x in F}
        check_partition(strip,U)
        left=[{J+m-1-x for x in S} for S in capsets[0]]
        right=[{J+B*L+x for x in S} for S in capsets[1]]
        check_partition(left+strip+right,set(range(J+B*L+QR)))
    assert C+2+7*38==432 and 2*431<=2499
    for k in range(432,432+38):
        L=(k-C-2)//38;u=k-C-38*L
        assert L>=7 and 2<=u<=39 and J+B*L+QR+10*u<=8*k+2499
    print("PASS: 304 residues, 160 extracted MSTD tiles, four exact remainders, 164 cap classes; R(k)<=8k+2499")
if __name__=="__main__":main()
