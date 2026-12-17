#!/usr/bin/env python3
"""Exact small-displacement scalar margins and exceptional orbit identities."""
from fractions import Fraction as F
from math import gcd
from argparse import ArgumentParser
from check_drift_chain import gaps, exact_metric

def constants():
    z=F(56,57);e=((F(57,56))**2-1)/2
    margins=[F(108,125)*(F(1,6)-F(10,3*256)),
        -F(1,6)+F(24,25)*(F(1,2)-F(1,150)-F(10,3*256)),
        F(1,3),F(19,30)-F(1,3)-F(17,128),
        F(4,3)-F(9,8)-F(17,128),F(3,4)+F(9,10)-F(4,3)-F(17,128),
        (2*z+F(1,2))/6+z-F(4,3)-e,2*z/6-F(1,4)+(11*z-10)/3-e]
    for i,x in enumerate(margins):
        assert x>F(1,30);print('case',i,'margin',x)

def geometry(limit):
    cnt=0
    for k in range(2,limit+1,2):
        m=2*k;q=k+1
        for v in (k-1,k+1):
            assert gcd(v,m)==1 and (v*v)%m==1
            Q=[]
            for j in range(1,m+1):
                G=gaps(m,v,j)
                Q.append(sum(g*(g-1)//2 for g in G))
                if 2<=j<=k:assert Q[-1]==(k-j+2)**2+2*j-k-4+(j%2==0)
                if k+1<=j:assert Q[-1]==m-j
            S=sum(Q[1:])-(k-2)*(k-1)//2
            assert S==k*(k+1)*(2*k+1)//6-k//2
            A={i*v%m for i in range(q+1)}
            holes=set(range(m))-A
            assert all((ell+1)%m not in holes for ell in holes)
            for shift in range(m):
                assert sum((ell-shift)%m in holes for ell in range(k,m))<=k//2
            cnt+=1
    return cnt

def critical_replay(limit):
    cnt=0
    for k in range(4,limit+1,2):
        q=k+1;m=2*k;R=F(2,3)-F(1,6*q*q)
        for p in (k-1,k+1):
            for z in range(m):
                for e in (F(-1),F(-1,2),F(0),F(1,2),F(1)):
                    h=q+e
                    if h>=m-1:continue
                    U=F(2*(q+1),3)-F(1,2*k)+e*(F(1,2)-F(1,k*q))
                    DB=q+1+e if e>=0 else q+1+e*(F(1,2)+F(1,q))
                    assert U<R*DB
                    for phi in (F(0),F(1,4),F(1,2),F(3,4),F(7,8)):
                        mu,D=exact_metric(q,m,p,z,h,phi)
                        assert mu<=U and D>=DB,(k,p,z,e,phi,mu,U,D,DB)
                        cnt+=1
    return cnt

if __name__=='__main__':
    ap=ArgumentParser();ap.add_argument('--gap-limit',type=int,default=80);ap.add_argument('--route-limit',type=int,default=8);a=ap.parse_args()
    constants()
    print('exceptional orbit identities',geometry(a.gap_limit))
    print('literal phase/shift metric checks',critical_replay(a.route_limit))
    print('PASS small-displacement denominator-two bounds')
