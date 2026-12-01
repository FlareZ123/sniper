#!/usr/bin/env python3
"""Exact rational constants for the well-covered-tree exponent proof."""
from fractions import Fraction as F

def box_log_unit(q,N=36):
    assert 1 <= q <= 2
    t=(q-1)/(q+1)
    lo=2*sum((t**(2*j+1)/F(2*j+1) for j in range(N)),F(0))
    hi=lo+2*t**(2*N+1)/(F(2*N+1)*(1-t*t))
    return lo,hi

LOG2=box_log_unit(F(2))
def box_log(q):
    assert q>0
    k=0
    while q>2:q/=2;k+=1
    while q<1:q*=2;k-=1
    a,b=box_log_unit(q)
    c,d=LOG2
    return a+min(k*c,k*d),b+max(k*c,k*d)

def add(a,b):return a[0]+b[0],a[1]+b[1]
def sub(a,b):return a[0]-b[1],a[1]-b[0]
def mul(a,b):
    z=[x*y for x in a for y in b];return min(z),max(z)
def div(a,b):
    assert b[0]>0 or b[1]<0
    return mul(a,(1/b[1],1/b[0]))
def const(x):return F(x),F(x)
def inside(a,lo,hi):assert F(lo)<a[0]<=a[1]<F(hi),(a,lo,hi)

def run():
    r0=F('0.0428841057239');r1=F('0.0428841057240')
    assert r0*(1+r0)**75<1<r1*(1+r1)**75
    L=(-box_log(r1)[1],-box_log(r0)[0])
    p=(r0/(1+r0),r1/(1+r1))
    beta=div(box_log(F(75)),(box_log(1/p[1])[0],box_log(1/p[0])[1]))
    mu=mul(const(75),p)
    eta=sub(div(mul(beta,sub(const(1),p)),add(const(1),mu)),div(const(1),L))
    alpha=sub(const(1),div(const(1),beta))
    inside(L,'3.14925','3.14926')
    inside(p,'0.04112','0.04113')
    inside(beta,'1.352','1.353')
    inside(eta,'0.000110','0.000111')
    inside(mu,'3.084','3.085')
    inside(alpha,'0.26085631568','0.26085631570')
    for dx,plo,phi in [('0.5','0.025','0.067'),('0.1','0.037','0.046'),('0.01',None,'0.0416')]:
        d=F(dx);l,u=L[0]-d,L[1]+d
        if plo is not None:
            a=F(plo);assert u<box_log((1-a)/a)[0]
        b=F(phi);assert l>box_log((1-b)/b)[1]
    assert box_log(F(7))[1]<2
    lo,hi=F('1.352'),F('1.353');e=F('0.000111');A=F('0.000344');k=F('0.01')
    assert F('3.085')*e<A and F('4.085')*e<F('0.000455')
    assert F(1,2)*(1-lo/2)<F(1,4) and lo*F(7,8)>1
    assert 1/F('3.25')**2+F('0.037')*(lo*(1-F('0.046'))-1)>F('0.104')
    assert 1/F('3.65')**2+F('0.025')*(lo*(1-F('0.067'))-1)>F('0.08')
    assert e**2/(4*k)<F('0.00000032')
    assert e*F('0.1')+k*F('0.1')**2<F('0.000112')
    assert A**2/(4*F('0.042'))<F('0.00000071')
    assert A*F('0.01')-F('0.042')*F('0.01')**2<-F('0.00000032')
    assert 2*F('0.042')*F('0.01')>A
    assert F('0.000455')*F('0.1')-F('0.052')*F('0.1')**2+F('0.000112')<-F('0.00000032')
    assert F('0.02')* (k*F('0.02')-e)>F('0.00000071')
    assert 2*k*F('0.02')>e
    assert 76*(F('0.04198')-F('0.0416')*F('0.01'))-F('3.14926')>0
    assert 74*F('0.0416')<F('3.08')
    assert F('0.04198')-F('3.08')*F('0.01')>e/k
    assert F('0.042')*F('0.0084')>A
    u=F('0.04198')-F('3.08')*F('0.0084')
    assert u*(k*u-e)>F('0.00000071')
    assert (1-F('0.00000032'))*(1-F('3.25')*F('0.002112'))>F('0.993')
    gap=F('0.04')*F('0.5')**2-F('0.000455')*F('0.5')-F('0.000112')
    assert gap>0 and 1/(1+gap)+F('0.001')<F('0.992')
    assert F('0.1')*(k*F('0.1')-e)>0
    assert F('3.14925')/75>F('0.04198')
    assert F('0.039')<F('0.08')*F('0.5')-F('0.000455')
    assert hi*(hi-1-lo*F('0.025'))*F('3.65')<2*lo-1
    assert hi*(hi-1-lo*F('0.037'))*F('3.25')-(2*lo-1)*(1-F('0.046'))*F('0.993')+2*F('0.002112')+F('3.25')*(2*k+F('0.002112')**2)<0
    print('All exact rational bounds pass.')
    print('r=',float(r0),float(r1),'L=',float(L[0]),float(L[1]))
    print('beta=',float(beta[0]),float(beta[1]),'eta=',float(eta[0]),float(eta[1]))
    print('alpha=',float(alpha[0]),float(alpha[1]))
if __name__=='__main__':run()
