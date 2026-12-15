"""Exact certificate for period 208 and R(k) <= 8*k+991; Python 3."""
H = (0, 2, 3, 4, 7, 11, 12, 14)
B = 208
P = [(2,15),(137,79),(1246,-89),(94,77),(1269,-87),(195,-1),
     (74,65),(1112,-79),(93,53),(205,47),(1268,-80),(27,48),
     (1378,-96),(121,80),(336,-16),(1367,-96),(14,32),(965,-64),
     (332,-16),(179,48),(170,64),(129,80),(200,32),(175,48),(150,48),(29,48)]
LL = [757,2,238,1,201,58,1,202,2,206,1,20]
LR = [124,57,74,232,85,18,83,159,7,154,176,2]
EL = [(913,4),(1195,-1),(756,-11),(931,-13),(937,-10)]
ER = [[(594,1),(1081,-1),(1109,1),(1144,-1),(1031,-1),(1099,-1),
       (1052,1),(1153,1),(534,-2),(995,1),(1100,2),(662,-2),(1008,2),
       (509,2),(564,-2),(1051,-1),(635,-1),(1166,-7)],
      [(707,1),(924,1),(905,-11),(328,2),(794,-1),(697,-1),(366,3),
       (698,2),(725,1),(294,2),(816,-1),(744,2),(389,1),(988,-1),
       (462,-3),(572,1),(769,-2),(460,-3)]]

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

def colors(R,m,L):
    assert all(x>0 for x in L) and sum(L)>=m
    U=R|set(range(m,sum(L))); A=set(); p=0
    for i,n in enumerate(L):
        if i%2==0:A.update(range(p,p+n))
        p+=n
    return A&U,U-A

def extract(A,E,expected):
    out=[]; A=A.copy()
    for a,d in E:
        S=affine(a,d)
        assert S<=A and len(S)==8 and mstd(S)
        A-=S;out.append(S)
    assert counts(A)==expected and mstd(A)
    return out+[A]

def small_partition(n):
    # Explicit accepted A62 three-color witnesses, and known two-color n=20.
    if n==20:
        A=affine(2,1);parts=[A,set(range(n))-A]
    elif n in (28,30,34,38):
        A=set(H)
        C=affine(13,1)
        if n==30:C|={28,29}
        if n==34:C={15,16,18,19,20,23,27,28,30,31,32}
        if n==38:A=affine(2,1);C={n-1-h for h in affine(17,-1)}
        parts=[A,C,set(range(n))-A-C]
    else:raise ValueError(n)
    verify_partition(set(range(n)),parts)
    return parts

def translate(parts,j):return [{x+j for x in S} for S in parts]

def verify():
    assert counts(set(H))==(8,26,25)
    T=[affine(a,d) for a,d in P]
    assert all(min(S)>=0 and len(S)==8 for S in T)
    assert sorted(x%B for S in T for x in S)==list(range(B))
    q={x%B:x//B for S in T for x in S}
    F={r+B*j for r,x in q.items() for j in range(x)};m=max(F)+1
    assert (len(T),len(F),m,max(q.values()))==(26,391,1171,6)
    FL={m-1-x for x in F};FR=set(range(m))-F
    QL,QR=sum(LL),sum(LR);assert (QL,QR)==(1689,1171)
    A,C=colors(FL,m,LL)
    left=extract(A,EL,(383,2504,2503))
    runs=[(1199,58,[28,30]),(1258,202,[28]*6+[34]),
          (1462,206,[28]*6+[38]),(1669,20,[20])]
    assert C=={x for s,n,_ in runs for x in range(s,s+n)}
    for s,n,blocks in runs:
        assert sum(blocks)==n
        for b in blocks:left+=translate(small_partition(b),s);s+=b
    verify_partition(FL|set(range(m,QL)),left)
    assert len(left)==56
    A,C=colors(FR,m,LR)
    right=extract(A,ER[0],(203,2246,2245))+extract(C,ER[1],(289,1813,1811))
    verify_partition(FR|set(range(m,QR)),right)
    assert len(right)==38
    J=QL-m;K=len(left)+len(right)
    assert (J,K)==(518,94)
    for L in (6,7,11):
        strip=translate([S|set() for S in T],J)
        strip=[{x+B*j for x in S} for j in range(L) for S in strip]
        X=[{J+m-1-x for x in S} for S in left]
        Y=translate(right,J+B*L)
        verify_partition(set(range(J+B*L+QR)),strip+X+Y)
        assert len(strip+X+Y)==26*L+94
    assert J+QR-8*K+2*27==991
    for k in range(252,252+26):
        L=(k-K-2)//26;u=k-K-26*L
        assert L>=6 and 2<=u<=27
        assert J+B*L+QR+10*u<=8*k+991
    print('PASS: period 208, 391 fringe points, 56+38 cap classes, 41 extracted H tiles, R(k)<=8k+991')
if __name__=='__main__':verify()
