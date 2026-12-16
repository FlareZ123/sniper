#!/usr/bin/env python3
"""Exact D=5 large-block certificate; no numerical LP or graph generator required."""
from fractions import Fraction as F
from math import comb, ceil
from itertools import product
import sympy as sp

K0=F(149,200); K1=F(1,4); beta=F(10,63); M=F(59,105)
rho=F(572127,3070210); lam=F(1884041,9210630)
Dc=1+beta-F(49,48)*K0
s0=(M-beta+(beta-3*K0/4)/5)/5+K1/125
SCALE=10**9
COEFFS=[
 [-151481199,6059259,0,31135033,74899131],
 [-79319981,3172810,5107844,22273651,39867641],
 [-40753771,1630162,4347071,15458182,19300992],
 [-8148285,325942,0,45064,2074781],
 [-8742768,386264,898258,880111,2125948],
]

def scalar():
    z,w=sp.symbols('z w')
    L=F(3,20); H=F(1,4)
    boxes=[(L*z,L*z*w,False,False,True),
           (L+(H-L)*z,L*w,True,False,False),
           (L+(H-L)*z,L+(H-L)*z*w,True,True,False)]
    count=0
    for bi,(x,y,hi_x,hi_y,small) in enumerate(boxes):
        for i,j in product(range(2),repeat=2):
            a=F(3,4)*x if i==0 else F(1,5) if hi_x else F(4,3)*x
            b=F(3,4)*y if j==0 else F(1,5) if hi_y else F(4,3)*y
            R=1-a-b; C=F(1,2)-F(5,18)*R; t=x+y; u=x*y
            expr=(K0*(x*x+y*y)-K1*(x**3+y**3)+beta*(a*y+b*x))*(1-u)**2-C*(t-2*u)**2-(M-beta*R)*u*(2-t)*(1-u)
            expr=sp.expand(expr)
            if small:
                expr=sp.cancel(expr/z**2); assert expr.is_polynomial(z,w)
            p=sp.Poly(expr,z,w); m,n=map(int,p.degree_list())
            terms={ex:F(c) for ex,c in p.terms()}
            vals=[sum(c*F(comb(i,r),comb(m,r))*F(comb(j,s),comb(n,s)) for (r,s),c in terms.items() if r<=i and s<=j)
                  for i in range(m+1) for j in range(n+1)]
            assert min(vals)>0,(bi,i,j,min(vals))
            count+=len(vals)
            print('Bernstein',bi,i,j,len(vals),'min',min(vals))
    assert M-beta+(beta-3*K0/4)/5>0
    assert M-beta+2*(beta-3*K0/4)/5>0
    assert rho+3*lam==F(4,5) and lam>F(43,450) and lam>F(1,9) and lam>F(1,30)
    assert 1-rho+lam-F(1,5)-F(5,18)>0
    print('PASS 12 scalar boxes,',count,'strictly positive Bernstein coefficients')

def cluster(r,ci):
    a,b,l,k,A=(F(v,SCALE) for v in ci); c=F(10,9*r*(r+1))
    assert a<0 and b>0 and min(l,k,A)>=0
    jc=ceil(-a/b); count=0
    assert jc<=25
    for j in range(1,jc):
        v=a+b*j
        if v>=0: continue
        if l>0:
            smax=max(0,ceil(-v/l)-1); sigma=1; C=j-1+smax
        else:
            smax=None; sigma=r-1; C=j-1
        assert c+sigma*v>0,(r,j,'tail')
        mc=max(5,ceil(-v*C/(c+sigma*v)))
        for m in range(1,mc):
            sm=(r-2)*m
            if l>0: sm=min(sm,ceil(-v/l)-1)
            for s in range(sm+1):
                L=2*m+s; v1=v+l*s
                if j==1:
                    p=s+2
                    if p<m: continue
                    z=max(0,5-p); d=max(5,p)
                    val=v1+k*z+A/d+c*m/d; count+=1
                    assert val>=0,(r,j,m,s,z,val)
                else:
                    ds=j*(j-1)+L
                    if ds<2*j: continue
                    z0=max(0,5*j-ds); z1=3*j
                    if k>0: z1=min(z1,ceil(-v1/k)-1)
                    for z in range(z0,z1+1):
                        dx=ds+z; dm=min(max(5,j-1+L-m),dx-5*(j-1))
                        assert dm>=5
                        val=v1+k*z+A*j*j/dx+c*m/dm; count+=1
                        assert val>=0,(r,j,m,s,z,val)
    print('PASS cluster',r,'j cutoff',jc,'profiles',count)
    return count

def aggregate():
    alpha0=F(13,100)
    Q=beta-rho+K1*alpha0**2; C=1-M+2*lam+F(5,72)
    A=-Dc-2*K1*alpha0; k=s0-lam; N={r:F(0) for r in range(2,7)}
    for r,row in enumerate(COEFFS,2):
        a,b,l,z,u=(F(x,SCALE) for x in row); cr=F(10,9*r*(r+1))
        Q+=b; C+=a; A+=u; k+=z; N[r]+=cr+a+2*l*(r-2)
        for i in range(2,r): N[i]-=2*l
    for r,num in [(5,4698198),(6,8299436)]:
        t=F(num,SCALE); A+=25*t; k+=t; C-=9*t
        for i in range(2,r): N[i]-=t
        N[r]-=(9-r)*t
    p=F(9488676,SCALE); Q+=p; C-=F(17,2)*p; k+=5*p; N[4]-=F(11,6)*p
    Q+=max(0,A)/5+3*max(0,k)+sum(max(0,n) for n in N.values())
    assert Q==F(-18774265749853,8059301250000000)
    assert C==F(1041010271963339,2417790375000000)
    assert Q<0 and 185*Q+C<0
    print('PASS aggregate',Q,C,'margin at 185',185*Q+C)

if __name__=='__main__':
    scalar()
    counts=[cluster(r,ci) for r,ci in enumerate(COEFFS,2)]
    assert counts==[379,7654,1915,22970,1452]
    print('PASS',sum(counts),'exact abstract cluster profiles')
    aggregate()
