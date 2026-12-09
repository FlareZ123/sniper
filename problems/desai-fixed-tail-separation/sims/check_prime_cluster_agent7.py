"""Exact scalar checks for prime-localized subset-mass clusters."""
from fractions import Fraction as Q
from math import comb, lcm, gcd
from itertools import product
from check_pure_adjacent_short_offsets_agent7 import T, beta, derivative, sigma, fold


def log_bounds(x, terms=120):
    z=(x-1)/(x+1)
    t=z; lo=Q(0)
    for i in range(terms):
        lo += 2*t/(2*i+1)
        t *= z*z
    return lo,lo+2*t/((2*terms+1)*(1-z*z))


def subadditivity():
    # Every listed r,K requires the strict pair inequalities up to K.
    rows=[(7,2),(9,2),(11,3),(13,3),(15,4),(17,4),(19,4),(21,5),(23,5)]
    count=0
    for r,K in rows:
        f={}
        for q in range(1,K+1):
            lo,hi=log_bounds(Q(r-q,q)); assert lo>0
            f[q]=(1/hi,1/lo)
        for q in range(2,K+1):
            for a in range(1,q//2+1):
                assert f[a][0]+f[q-a][0]>f[q][1],(r,q,a)
                count+=1
    # log 4 > 5/4 makes q log((r-q)/q) increasing on q<=r/5.
    assert log_bounds(Q(4))[0]>Q(5,4)
    return count


def grids():
    count=0
    for M in range(2,81):
        for h in range(M//2+1):
            L=1; A=M-h
            for w in range(M//2-h+1):
                L=lcm(L,max(1,w)); D=comb(A,w)*L
                for j in range(w+1):
                    ratio=Q(comb(M,h),comb(M,h+j))
                    assert ratio==Q(comb(h+j,j),comb(A,j))
                    assert D%comb(A,j)==0
                    assert (D*ratio).denominator==1
                    count+=1
    return count


def clusters():
    count=0
    for r,d,rho in product(range(4,12),range(3,10),[(),(2,),(3,),(2,2),(4,),(2,3,4)]):
        n=r*d; N=n-1; a=(d-1,)+(d,)*(r-1)
        if (N+r+sum(rho)+len(rho))%2!=1: continue
        W=[Q(0)]+T(rho); Wp=derivative(W)
        for q in range(1,r//2+1):
            low=q*d-1
            # The exact half-folded beta contribution from the alpha cluster.
            gl=Q(2,n*comb(N,low))*beta(N,low,W)
            if 2*q<r:
                gu=Q(2,n*comb(N,q*d))*beta(N,q*d,W)
                lhs=sigma(d)**q*(comb(r-1,q)*gu-comb(r-1,q-1)*gl)
                rhs=Q(-4*sigma(d)**q*comb(r,q),n*(n+1)*comb(n,q*d))*beta(n,q*d,Wp)
            else:
                lhs=-sigma(d)**q*comb(r-1,q-1)*gl
                rhs=Q(-2*sigma(d)**q*comb(r,q),n*(n+1)*comb(n,q*d))*beta(n,q*d,Wp)
            assert lhs==rhs,(r,d,rho,q)
            assert (-sigma(d)**q)*lhs>0
            count+=1
    return count


def center():
    count=0
    for r,d,rho in product(range(4,12,2),range(3,10),[(),(3,),(2,2),(4,6)]):
        n=r*d; N=n-1; h=n//2-1
        W=[Q(0)]+T(rho); g=Q(2,n*comb(N,h))*beta(N,h,W)
        assert g>0
        for S in range(h+1):
            g2=Q(2,n*comb(N,h-S))*beta(N,h-S,W)
            assert g2 >= (2*S+1)*g
            count+=1
    return count

if __name__=='__main__':
    print('PASS exact rational-log subadditivity:',subadditivity())
    print('PASS binomial ratio grid:',grids())
    print('PASS weighted pure cluster identities:',clusters())
    print('PASS central comparison:',center())
