#!/usr/bin/env python3
"""Exact certificates for all integer q,E>=2 (imports the preceding checker)."""
from exceptional_dual82 import (F, polys, val, shift, pivot_expr, sturm_count,
                                gap, disjoint, upper)

# q,E,C, eventual nonreal count m, left depth h, baseline offsets for k=0,1.
# For k>=2, D=k+r,k+r+1 with r=max(2,m+1).
CASES=[
(2,3,F(39,10),4,3,5,5), (2,5,F(7),2,1,3,3),
(2,6,F(9),2,1,3,3), (2,7,F(10),2,1,3,3),
(2,8,F(12),2,1,3,3), (2,9,F(23,2),0,3,2,2),
(2,10,F(13),0,1,2,2), (3,2,F(29,10),4,3,5,5),
(3,4,F(8),2,1,3,3), (3,5,F(8),0,1,2,2),
(4,3,F(7),2,1,3,3), (5,2,F(47,10),2,1,3,3),
(6,2,F(11,2),2,1,3,3), (7,2,F(13,2),2,1,3,3),
(8,2,F(7),2,1,3,3), (9,2,F(8),2,1,3,3),
(5,3,F(6),0,1,3,2), (10,2,F(11,2),0,1,3,3),
(11,2,F(6),0,1,3,2), (12,2,F(13,2),0,1,3,2),
(13,2,F(7),0,1,3,2)]

# q,E, m, first rank with eventual count, uniform cutoff, rational disks.
DISK_CASES=[
(2,3,4,4,19,[((F(4175,10000),F(3623,10000)),F(1,20)),((F(20007,10000),F(6397,10000)),F(1,10))]),
(2,5,2,2,12,[((F(3017,10000),F(1288,10000)),F(1,40))]),
(2,6,2,2,13,[((F(2573,10000),F(8077,100000)),F(1,100))]),
(2,7,2,3,13,[((F(2227,10000),F(4961,100000)),F(1,100))]),
(2,8,2,4,15,[((F(1956,10000),F(2635,100000)),F(1,200))]),
(3,2,4,4,14,[((F(6373,10000),F(7802,10000)),F(1,10)),((F(79232,10000),F(35190,10000)),F(1,2))]),
(3,4,2,2,7,[((F(4840,10000),F(1284,10000)),F(1,40))]),
(4,3,2,2,6,[((F(7391,10000),F(2463,10000)),F(1,20))]),
(5,2,2,2,5,[((F(10035,10000),F(8404,10000)),F(1,10))]),
(6,2,2,2,5,[((F(11771,10000),F(8167,10000)),F(1,10))]),
(7,2,2,2,5,[((F(13485,10000),F(7561,10000)),F(1,10))]),
(8,2,2,2,5,[((F(15184,10000),F(6484,10000)),F(1,10))]),
(9,2,2,2,5,[((F(16875,10000),F(4622,10000)),F(1,10))]),
]

def limit_general(q,E,N):
    Q=F(1,q);a=[F(1),-F(E-1)/(1-Q)]
    for n in range(2,N+1):
        a.append((-(E-1)*Q**(n-1)*a[-1]+E*Q**(2*n-3)*a[-2])/(1-Q**n))
    return a

def B_general(q,E,R,N=16):
    Q=F(1,q);K=E*Q+max(0,1-E*Q)*Q
    B=F(1)
    for i in range(N):B*=1+(E-1)*R*Q**i+K*R**2*Q**(2*i)
    tail=(E-1)*R*Q**N/(1-Q)+K*R**2*Q**(2*N)/(1-Q**2)
    assert tail<1
    return B/(1-tail)

def error_general(q,E,R,D):
    Q=F(1,q);delta=Q**(D-1)
    return B_general(q,E,R)*((E-1)*R*Q**D/(1-Q)+R**2*(abs(1-E*Q)*delta/(1-Q)+(D-1+E*Q/(1-Q**2))*delta**2))

def tail_general(q,E,R,N):
    Q=F(1,q);first=4*(E*R)**(N+1)*Q**(N*(N+1)//2);rat=E*R*Q**(N+1)
    assert rat<1
    return first/(1-rat)

def gap_condition(q,E):return (E-1)**2*(q-1)**2>4*q*(E+1)

def sign_checks():
    # Gap failure list is exhaustive by monotonicity and these two corners.
    assert gap_condition(14,2) and gap_condition(2,11)
    expected={(q,E) for q in range(2,14) for E in range(2,11) if not gap_condition(q,E)}
    assert expected=={(q,E) for q,E,*_ in CASES}|{(2,2),(2,4),(3,3),(4,2)}
    n=0
    for q,E,C,m,h,r0,r1 in CASES:
        r=max(2,m+1)
        assert E-1<C<q*(E-1) and h in (1,3)
        assert r0>=r and r1>=r
        for d in (r,r+1):
            p,w=pivot_expr(q,E,C,1,d,h)
            for z in (shift(p,q*q),shift(w,q*q)):
                assert z[0]>0 and min(z)>=0
            n+=1
        for k,rk in enumerate((r0,r1)):
            P=polys(q,E,k+rk+1)
            for d in (k+rk,k+rk+1):
                assert val(P[d],-C*q**k)*(-1)**(k+1)>0
                n+=1
    return n

def expected_count(q,E,d,m,first):
    if d>=first:return m
    return 2 if (q,E) in ((2,3),(3,2)) and d in (2,3) else 0

def complex_checks():
    n=0;f=0
    assert {(q,E,m) for q,E,m,*_ in DISK_CASES}=={(q,E,m) for q,E,_,m,*_ in CASES if m}
    for q,E,m,first,cut,disks in DISK_CASES:
        assert 2*len(disks)==m
        disjoint(disks);a=limit_general(q,E,20)
        for c,r in disks:
            R=upper(c)+r
            assert gap(a,c,r)>tail_general(q,E,R,20)+error_general(q,E,R,cut)
            n+=1
        P=polys(q,E,cut-1)
        for d in range(1,cut):
            assert d-sturm_count(P[d])==expected_count(q,E,d,m,first)
            f+=1
    return n,f

def real_boundary_checks():
    # For m=0, a finite sign propagation delay requires some small ranks.
    n=0
    for q,E,C,m,h,r0,r1 in CASES:
        if m:continue
        start=max(2,r0,1+r1) if r1>2 else max(2,r0)
        # If r1=2 the k=1 test is needed only for d>=3, so no delay.
        for d in range(1,start):
            p=polys(q,E,d)[d]
            if (q,E,d) in ((5,3,2),(13,2,2)):
                # exact repeated real root R_2=(x+a)^2
                a=F((E-1)*(q+1),2)
                assert p==[a*a,2*a,F(1)]
            else:
                count=2 if (q,E,d) in ((10,2,2),(10,2,3),(11,2,2),(12,2,2)) else 0
                assert d-sturm_count(p)==count
            n+=1
    return n

def earlier_limit_checks():
    n=0
    for q,E,c,r,cut in [
        (2,4,(F(3575,10000),F(2103,10000)),F(1,40),12),
        (3,3,(F(5880,10000),F(3404,10000)),F(1,20),6),
        (4,2,(F(8253,10000),F(8295,10000)),F(1,10),5)]:
        R=upper(c)+r; a=limit_general(q,E,20)
        assert c[1]>r
        assert gap(a,c,r)>tail_general(q,E,R,20)+error_general(q,E,R,cut)
        n+=1
    return n

if __name__=='__main__':
    print('PASS',sign_checks(),'uniform/boundary signs,',complex_checks(),
          'uniform Rouche/finite Sturm counts,',real_boundary_checks(),'real-frontier small ranks,',earlier_limit_checks(),'earlier classical limit disks')
