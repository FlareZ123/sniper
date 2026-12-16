#!/usr/bin/env python3
"""Exact bounded certificate for q >= 3*m mixed-ideal rank density."""
from fractions import Fraction as F
from itertools import combinations
from math import comb, factorial

def bound(m,q):
    r=m-1; h=q*r; beta=comb(2*m,m)//2
    total=F(0)
    for a in range(r+1):
        z=r-a
        gamma=F(a*z,(q+a+2)*(h+z+2))
        eta=gamma/(1-gamma)
        if a:
            delta=1-F(comb(q+a,a),comb(q+2*a+1,a))
            total+=F(beta,beta-comb(2*z+1,z))*(delta+eta)/factorial(a)
        if z:
            delta=1-F(comb(h+z,z),comb(h+2*z+1,z))
            total+=F(beta,beta-comb(2*a+1,a+1))*(delta+eta)/factorial(a)
    return total

def audit_formulas(m,q):
    r=m-1; h=q*r; beta=comb(2*m,m)//2
    counts=[0]*m; weights=[0]*m; left=[0]*m; right=[0]*m
    left_count=[0]*m; right_count=[0]*m
    defects=[0]*m; defect_weights=[0]*m
    for B in combinations(range(2*m),m):
        a=B[0]; z=0
        while z<m and B[-1-z]==2*m-1-z: z+=1
        positive=[i for i in range(m) if B[i]<=2*i]
        if not positive: continue
        d=r-a-z
        assert d>=0
        w=comb(q+a,a)*comb(h+z,z)
        defects[d]+=1; defect_weights[d]+=w
        for i in positive:
            counts[i]+=1; weights[i]+=w
            if a==i:
                left[i]+=w; left_count[i]+=1
            if z==r-i:
                right[i]+=w; right_count[i]+=1
    for a in range(m):
        z=r-a
        expected=sum(comb(q+2*a+1,a-j)*comb(h+2*z+1,z-j) for j in range(min(a,z)+1))
        assert counts[a]==beta and weights[a]==expected
        assert left_count[a]==comb(2*z+1,z)
        assert right_count[a]==comb(2*a+1,a+1)
        assert left[a]==comb(q+a,a)*comb(h+2*z+1,z)
        assert right[a]==comb(h+z,z)*comb(q+2*a+1,a)
    for d in range(m):
        assert defects[d]==(m-d)*comb(m+d-1,d)
        assert defect_weights[d]==comb(m+d-1,d)*comb(q*m+m-d,m-1-d)

def main():
    finite=[]
    for m in range(2,21):
        b=bound(m,3*m); assert b<1,(m,b)
        finite.append((b,m))
    large=F(11,12)+(F(11,4)*F(21,20)+F(7,4))/63+F(27,2*3**20)+F(27*11,8*4*63**2)
    assert large<1
    maxb,argmax=max(finite)
    for m in range(2,9):
        for q in (0,1,3*m): audit_formulas(m,q)
    print('19 finite rational cover bounds PASS; max at m =',argmax, 'upper ceil(1000000*bound) =',-(-maxb.numerator*1000000//maxb.denominator))
    print('large-r rational bound PASS; upper ceil(1000000*bound) =',-(-large.numerator*1000000//large.denominator))
    print('21 small formula enumerations PASS (m=2..8, q=0,1,3m)')
if __name__=='__main__': main()
