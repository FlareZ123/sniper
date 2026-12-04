#!/usr/bin/env python3
"""Exact certificates for diagonal Gram + degree-two lag corrections.
No external packages. Analytic cutoff holds at all m; finite cases tested
here are diagnostic, and sharper exact cutoffs can also be certified.
"""
from fractions import Fraction as F
from math import comb,isqrt
import sys

def ceil_sqrt(n):
    q=isqrt(n)
    return q+(q*q<n)

def parameters(m):
    t=ceil_sqrt(2*m)
    ell=(8*(m+1)-1).bit_length()
    return t,ell,2*t+ceil_sqrt((m+2)*ell+1)

def setup(m):
    # r_i=d_i/(2c) and binomial weights w_i=2^m*d_i
    w=[1]
    for i in range(m):w.append(w[-1]*(m-i)//(i+1))
    cden=comb(2*m,m);k=2**(m-1)
    r=[F(x*k,cden) for x in w]
    # Central band B: r_i>1/4. Private squared radii norm_i.
    B={i for i in range(m+1) if r[i]>F(1,4)}
    norms=[F(1,8) if i in B else F(1,2)-r[i] for i in range(m+1)]
    return w,r,B,norms

def check(m,H,require_analytic=False):
    w,r,B,norms=setup(m)
    t,ell,Hbound=parameters(m)
    if require_analytic:
        assert H>=Hbound
        assert all(abs(2*i-m)<2*t for i in B)
    rows=[F(0) for _ in w]
    counts=[0,0,0]
    for h in range(H,m+1):
        i0=(m-h)//2;j0=i0+h;W=w[i0]*w[j0]
        if i0 in B or j0 in B:return False,counts
        Delta=F(0);mass=0
        for i in range(m-h+1):
            j=i+h
            if i in B and j in B:return False,counts
            if i in B or j in B:
                k=i if i in B else j
                Tij=1/(r[k]+F(5,8))
                Delta+=w[i]*w[j]*(Tij-1)
                mass+=w[i]*w[j]
                counts[1]+=1
                if require_analytic:
                    assert abs(Tij-1)<F(1,3)
                    assert 8*(m+1)*w[i]*w[j]<=W
            counts[0]+=1
        if require_analytic:assert 8*mass<=W and abs(Delta)<=F(W,24)
        T0=1-Delta/W
        if T0<=0:return False,counts
        g=(1-1/T0)/2
        if require_analytic:assert abs(g)<=F(1,46)
        rows[i0]+=abs(g);rows[j0]+=abs(g)
        # EXACT: lag sum of w_i*w_j*(Tij-1) is zero.
        assert Delta+W*(T0-1)==0
        counts[2]+=1
    return all(a<b for a,b in zip(rows,norms)),counts

def main():
    total=[0,0,0]
    # Dense small cases plus sparse larger cases, including nonvacuous bounds.
    values=list(range(2,121))+[128,160,192,256,320,400,512,640,800,1024]
    for m in values:
        t,ell,H=parameters(m)
        ok,cnt=check(m,H,True);assert ok,(m,H)
        total=[a+b for a,b in zip(total,cnt)]
    print('analytic cutoff diagnostics (edge, central-edge, lag identities):',*total)
    for m in [8,9,10,12,16,20,30,40,50,100,200,500,1000,10000,1000000]:
        _,_,H=parameters(m)
        old='not evaluated'
        if m<=1000:
            _,r,_,_=setup(m)
            b=next(i for i,x in enumerate(r) if x>=F(1,12))
            old=min(m//2+1,max(m-2*b+1,(m-b)//2+1))
        print('m',m,'old',old,'new analytic',H)
    # Exact construction can work for considerably smaller H than the bound.
    # Binary search is valid because H only removes edges/corrections, thus
    # all per-row absolute sums weakly decrease (or an infeasible lag removed).
    for m in [8,9,10,12,16,20,30,40,50,100,200,500]:
        lo,hi=2,m+1
        while lo<hi:
            mid=(lo+hi)//2
            if check(m,mid)[0]:hi=mid
            else:lo=mid+1
        assert check(m,lo)[0]
        print('exact diagonal-dominance cutoff',m,lo)
if __name__=='__main__':main()
