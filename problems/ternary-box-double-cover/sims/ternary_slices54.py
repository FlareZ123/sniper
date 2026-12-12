"""Exact scalar/profile certificates for f(4)=21, f(5)>=39, f(6)>=72,
f(7)>=134, f(8)>=249. No plane search or numerical LP dependency.
"""
from fractions import Fraction as F
from math import comb
from itertools import product


def C(n,r):
    return comb(n,r) if 0<=r<=n else 0


def row(d,r,v):
    return [sum((F(v[j])*C(k,j)*C(d-k,r-j)*2**(k-j)
                for j in range(min(k+1,len(v)))),F(0))/(C(d,r)*3**(d-r))
            for k in range(d+1)]


# Positivity of every coefficient makes each check finite. The underlying
# low-excess lower bounds are proved in mod8-coordinate-degree-agent54.md;
# for s=4,a=2 use the stronger basic degree bound r-1 from that proof.
HULL={4: [(7,6,4,46)], 6: [(33,22,12,198),(33,26,12,210)],
      7: [(39,22,12,210)], 8: [(45,34,12,282)]}


def cmin(r,a,b):
    s=3*a+b-3
    assert s>=0 and s%2==0
    if s==0: c=2*r-2+2*a
    elif s==2: c=2*r-4
    elif s==4: c=r-1 if a==2 else r-2
    else: c=0
    # 2c+a+b=3^r mod4; a+b is odd.
    if (2*c+a+b-3**r)%4: c+=1
    return c


def verify_hull(r,h):
    u,v,w,bound=h
    assert min(u,v,w)>0
    tested=0
    for a in range((bound-1)//(2*u)+1):
        for b in range((bound-1-2*u*a)//v+1):
            if (a+b)%2!=1 or 3*a+b<3:continue
            c=cmin(r,a,b)
            assert 2*u*a+v*b+w*c>=bound,(r,h,a,b,c)
            tested+=1
    return tested


def inequality(d,kind,r,h=None):
    if kind=='odd': v,b=[F(1,2),F(1,3)],1
    elif kind=='strict3': assert r==3; v,b=[7,6,6],42
    elif kind=='E': v,b=[3*(r-1),2*(r-1),6],18*(r-1)
    elif kind=='slice': v,b=[1]*(r+1),{4:21,5:39,6:72,7:134}[r]
    elif kind=='hull': assert h in HULL[r]; v,b=h[:3],h[3]
    else: raise ValueError(kind)
    return row(d,r,v),F(b)


# Each entry gives the constant from the normalized volume equality and
# nonnegative multipliers on proven slice inequalities. Their sum has every
# coefficient <= 1, hence is a lower bound for the box count.
DUAL={
4:(F(0),[('odd',0,F(81,8)),('odd',4,F(1,6)),('strict3',3,F(1,6)),
         ('hull',4,F(1,16),HULL[4][0])]),
5:(F(-243,64),[('slice',4,F(15,8)),('odd',5,F(1,4)),('E',5,F(1,96)),
                ('hull',4,F(5,128),HULL[4][0])]),
6:(F(-729,160),[('slice',5,F(9,5)),('odd',6,F(19,144)),('E',5,F(1,40)),
                 ('hull',4,F(9,128),HULL[4][0]),('hull',6,F(83,17280),HULL[6][0])]),
7:(F(-729,128),[('slice',6,F(7,4)),('odd',7,F(1121,10368)),('E',5,F(7,128)),
                 ('hull',4,F(63,512),HULL[4][0]),('hull',6,F(889,69120),HULL[6][0]),
                 ('hull',7,F(419,155520),HULL[7][0])]),
8:(F(-6561,896),[('slice',7,F(12,7)),('odd',8,F(323,10080)),('E',5,F(9,80)),
                  ('hull',4,F(27,128),HULL[4][0]),('hull',6,F(1,32),HULL[6][1]),
                  ('hull',7,F(11,1680),HULL[7][0]),('hull',8,F(533,241920),HULL[8][0])])}


def verify_dual(d):
    constant,terms=DUAL[d]
    a=[constant*2**k/(2*3**d) for k in range(d+1)]
    lower=constant
    for kind,r,lam,*h in terms:
        assert lam>=0
        A,B=inequality(d,kind,r,*h)
        a=[u+lam*v for u,v in zip(a,A)]
        lower+=lam*B
    assert all(v<=1 for v in a),(d,a)
    return lower,-(-lower.numerator//lower.denominator)


def check_upper4():
    # White's Theorem 7.1 specialized to the three-pair cover in r=1.
    # Side 0,1,2 denotes a singleton; side 3,4,5 a pair missing 0,1,2.
    groups={5:((4,4),(3,3)),4:((5,3),(4,5)),3:((5,4),(3,5))}
    boxes=[(a,b,m,z) for z,group in groups.items() for a,b in group for m in (5,2)]
    heads=((1,0),(0,1),(2,2))
    boxes.extend((a,b,m,z) for z,(a,b) in enumerate(heads) for m in (3,4,5))
    assert len(boxes)==21
    for point in product(range(3),repeat=4):
        assert sum(all((s==p if s<3 else s-3!=p) for s,p in zip(box,point))
                   for box in boxes)==2,point
    return boxes


if __name__=='__main__':
    tested=sum(verify_hull(r,h) for r,hs in HULL.items() for h in hs)
    print('Exact hull checks:',tested)
    expected={4:21,5:39,6:72,7:134,8:249}
    for d in expected:
        lower,ceil=verify_dual(d)
        assert ceil==expected[d],(d,lower,ceil)
        print('d',d,'rational lower',lower,'integer lower',ceil)
    check_upper4()
    print('21-box construction checked at all 81 points; f(4)=21')
