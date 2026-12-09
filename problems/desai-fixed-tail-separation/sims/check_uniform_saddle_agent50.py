#!/usr/bin/env python3
"""Exact beta-moment check of the first two adjacent-ratio coefficients."""
from fractions import Fraction as F
from math import comb
from functools import lru_cache


def mul(a,b):
    return tuple(sum(a[i]*b[k-i] for i in range(k+1)) for k in range(3))

def div(a,b):
    q=[]
    for k in range(3): q.append((a[k]-sum(q[i]*b[k-i] for i in range(k)))/b[0])
    return tuple(q)

def poly_mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return tuple(c)

def partitions(n,lo=2):
    if n==0: yield ()
    for k in range(lo,n+1):
        for r in partitions(n-k,k): yield (k,)+r

def weight(rho):
    w=(0,1)
    for l in rho:
        w=poly_mul(w,tuple(comb(l,k)*(1+(-1)**(l+1+k)) for k in range(l)))
    return w

def jets(w):
    ds=[sum(F(c)*F(1,3)**(k-r)*comb(k,r)*[1,1,2,6][r] for k,c in enumerate(w) if k>=r) for r in range(4)]
    u,v,z=[x/ds[0] for x in ds[1:]]
    return u,v-u*u,z-3*u*v+2*u**3

@lru_cache(None)
def moments(e,j,d):
    ans=[(F(1),F(0),F(0))]
    for i in range(d):
        ans.append(mul(ans[-1],div((F(1),F(j+1+i),F(0)),(F(3),F(e+6+i),F(0)))))
    return tuple(tuple(sum(F(comb(k,i)*(-2)**i)*ans[i][r] for i in range(k+1)) for r in range(3)) for k in range(d+1))

def p(w,e,j):
    mm=moments(e,j,len(w)-1)
    return tuple(sum(c*mm[k][r] for k,c in enumerate(w)) for r in range(3))

def coeff(e,j,l,m,n):
    k=2*l/3
    alpha=(3*j-e-2-2*k)/4
    D=2*((-3*l/4+m/2)*(16*l/81+F(4*(e-3*j),27)+F(20,27))+(27*l/8-9*m/2+3*n/4)*F(16,243))
    beta=-F(e+4-j,8)*(3*j-e-2-2*k)-D/2
    return F(1,2),alpha,beta

def main():
    checks=tails=0
    for C in range(13):
        for rho in partitions(C):
            tails+=1; w=weight(rho); l,m,n=jets(w)
            for e in range(2,13,2):
                ps=[p(w,e,j) for j in range(e+4)]
                for j in range(e+3):
                    a=mul(div((F(1),F(j+1),F(0)),(F(2),F(e+4-j),F(0))),div(ps[j+1],ps[j]))
                    assert a==coeff(e,j,l,m,n),(rho,e,j,a,coeff(e,j,l,m,n))
                    checks+=1
    print(f'PASS: {tails} common tails; {checks} exact adjacent-ratio jets through order two')
if __name__=='__main__': main()
