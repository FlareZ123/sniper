"""Exact certificate for period 208 and R(k) <= 8*k+832; Python 3."""
H = (0, 2, 3, 4, 7, 11, 12, 14)
B = 208
P = [(173,-1),(637,-33),(42,41),(25,17),(120,27),(68,57),(36,53),(19,-1),(177,15),
 (96,49),(1021,-64),(716,-48),(859,-48),(1178,-80),(489,-32),(24,80),(359,-16),
 (38,16),(949,-64),(372,-16),(99,16),(1298,-80),(81,16),(1152,-80),(79,16),(302,-16)]
LL = [152,112,1,188,1,159,1,207,1,207,1]
EL = [(999,2),(1002,2),(809,15),(0,80),(1213,-14),(1218,-24),(1219,-6),(1172,4),(1087,-23)]
ER = [(1087,-1),(786,1),(717,-1),(818,1),(999,-1),(1026,1),(952,-1),(841,1),
 (1032,1),(972,1),(1013,1),(896,1),(691,-1),(195,-1),(625,1),(767,-1),
 (403,-1),(659,-1),(859,1),(264,-1),(498,1),(603,-1),(419,1),(458,1),(883,1),
 (735,1),(1061,-1),(812,1),(622,-1),(777,2),(723,-1),(929,-1),(367,1),
 (675,-1),(550,-1),(951,1),(971,-1),(1060,1),(307,-3),(503,-2),(173,-1),
 (916,-1),(1007,1),(877,1),(587,-2),(227,-1),(331,2),(437,1),(935,-1),(513,2),
 (356,-2),(835,1),(744,2),(665,-8),(305,2),(582,8),(892,-8),(1005,-1),
 (238,-8),(761,-9),(218,15),(516,-16),(525,-17),(387,15),(726,-20)]
def affine(a,d):
    assert d != 0
    return {a+d*h for h in H}
def counts(S):
    assert S
    return len(S),len({x+y for x in S for y in S}),len({x-y for x in S for y in S})
def mstd(S):
    _,a,b=counts(S)
    return a>b
def verify_partition(U,parts):
    seen=set()
    for S in parts:
        assert S and S<=U and not seen&S and mstd(S)
        seen|=S
    assert seen==U
def extract(A,E,expected):
    out=[]; A=A.copy()
    for a,d in E:
        S=affine(a,d)
        assert S<=A and len(S)==8 and mstd(S)
        A-=S;out.append(S)
    assert counts(A)==expected and mstd(A)
    return out+[A]
def small_partition(n):
    if n==20:
        A=affine(2,1);parts=[A,set(range(n))-A]
    elif n==27:
        A={0,1,2,5,8,9,10,11,12,15,19,20,22,23};parts=[A,set(range(n))-A]
    elif n==28:
        A=set(H);C=affine(13,1);parts=[A,C,set(range(n))-A-C]
    elif n==39:
        A=affine(2,1);C={n-1-h for h in affine(17,-1)}
        parts=[A,C,set(range(n))-A-C]
    else:raise ValueError(n)
    verify_partition(set(range(n)),parts)
    return parts
def translate(parts,j):return [{x+j for x in S} for S in parts]
def tail_bound(u):
    q,r=divmod(u,3)
    assert u>=2
    return 28*q+(2,12,20)[r]
def verify():
    assert counts(set(H))==(8,26,25)
    T=[affine(a,d) for a,d in P]
    assert all(min(S)>=0 and len(S)==8 for S in T)
    assert sorted(x%B for S in T for x in S)==list(range(B))
    q={x%B:x//B for S in T for x in S}
    F={r+B*j for r,x in q.items() for j in range(x)};m=max(F)+1
    assert (len(T),len(F),m,max(q.values()),max(abs(d) for a,d in P))==(26,252,1091,6,80)
    FL={m-1-x for x in F};FR=set(range(m))-F
    QL,QR=m+sum(LL),m+1;assert (QL,QR)==(2121,1092)
    A=set(FL);p=m
    for i,n in enumerate(LL):
        if i%2==0:A.update(range(p,p+n))
        p+=n
    left=extract(A,EL,(337,2590,2589))
    runs=[(1243,112,[28]*4),(1356,188,[28]*6+[20]),
          (1545,159,[28]*4+[20,27]),(1705,207,[28]*6+[39]),
          (1913,207,[28]*6+[39])]
    assert ((FL|set(range(m,QL)))-A)=={x for s,n,_ in runs for x in range(s,s+n)}
    for s,n,blocks in runs:
        assert sum(blocks)==n
        for b in blocks:left+=translate(small_partition(b),s);s+=b
    verify_partition(FL|set(range(m,QL)),left)
    assert len(left)==100
    right=extract(FR|{m},ER,(320,2170,2169))
    verify_partition(FR|{m},right)
    assert len(right)==66
    J=QL-m;K=len(left)+len(right)
    assert (J,K)==(1030,166)
    for L in (6,7,11):
        strip=[{x+J+B*j for x in S} for j in range(L) for S in T]
        X=[{J+m-1-x for x in S} for S in left]
        Y=translate(right,J+B*L)
        verify_partition(set(range(J+B*L+QR)),strip+X+Y)
        assert len(strip+X+Y)==26*L+K
    assert max(tail_bound(u)-8*u for u in range(2,28))==38
    assert J+QR-8*K+38==832
    for k in range(324,324+26):
        L=(k-K-2)//26;u=k-K-26*L
        assert L>=6 and 2<=u<=27
        assert J+B*L+QR+tail_bound(u)<=8*k+832
    assert 2*323<=832
    print('PASS: period 208, 252 fringe points, 100+66 cap classes, 74 extracted H tiles, R(k)<=8k+832')
if __name__=='__main__':verify()
