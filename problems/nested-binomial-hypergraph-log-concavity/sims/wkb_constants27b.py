#!/usr/bin/env python3
"""Exact scalar bounds for corrected-mode transport and lower signed powers."""
from fractions import Fraction as Q
from math import comb,isqrt,ceil,pi,sin,cos
from wkb_exact27 import build
from gap27 import cos_interval,polynomial,positive

def lo_sqrt(q,bits=40):return Q(isqrt(q.numerator*(1<<(2*bits))//q.denominator),1<<bits)
def hi_sqrt(q,bits=40):return lo_sqrt(q,bits)+Q(1,1<<bits)
def lohi_cos(d):
    l,u,b=cos_interval(d);return Q(l,b),Q(u,b)
def lohi_sin(d):
    l,u=lohi_cos(d);return lo_sqrt(1-u*u),hi_sqrt(1-l*l)
def exp_lower(x):return (1+x/1024)**1024

def falling(j,p):
    f=1
    for u in range(p):f*=j-u
    return f

def params(d):
    # Floating only proposes rational node constants; inequalities checked below.
    slope=round(10**6*pi/(d*sin(pi/d)))
    offset=round(10**6*pi*(d-1)/(2*d*d*sin(pi/d)))
    c=round(10**6*cos(pi/d))
    return slope,offset,c

def node(d,j):
    slope,offset,c=params(d)
    v=Q(slope*j+offset,10**6);a=Q(c,10**6)*v-Q(d-1,d)
    return v,a

def stirling(d):
    c=[1]
    for j in range(d):
        c=[(-j*(c[k] if k<len(c) else 0)+(c[k-1] if k else 0)) for k in range(len(c)+1)]
    return c

def transport(d,J,N0=512,order=5,print_result=False,g0=Q(11,5),starttol=Q(1,100)):
    A,R,h=build(d,order);top=max(i for i,j in R);assert top==d-2-order
    assert all(j>=i for i,j in R) and all(j>=i for i,j in A)
    v,a=node(d,J);r0=v/(N0+a);xi=int(v/(1+a/N0));assert xi>1 and r0<Q(1,8)
    # verify seam uniformly and node ordering
    cl,cu=lohi_cos(d);sl,su=lohi_sin(d);c=Q(params(d)[2],10**6)
    assert a>0 and abs(c-cl)*v<Q(1,1000) and abs(c-cu)*v<Q(1,1000)
    assert d*su*v/(1-(Q(d-1,d)+Q(1,1000))/N0)<Q(314159265,10**8)*(J+1+Q(d-1,2*d))
    cs=sum(abs(w)*Q(xi)**(i-top)/(2**d*d**(d-1)) for (i,j),w in R.items())
    delt=sum(abs(w)*Q(xi)**i for (i,j),w in A.items() if i)
    deriv=Q(0);deriv0=Q(0);dom0=Q(0);ratio=((1+r0)/(1-r0))**(d-1)
    for p in range(1,d):
        z=sum(abs(w*falling(j,p))*Q(xi)**i for (i,j),w in A.items() if i)
        term=d*comb(d-1,p)*(2/(d*Q(xi)*(1-Q(2,N0))))**p*z
        deriv+=term
        deriv0+=ratio*term*((1+r0)/2)**p
        dom0+=ratio*term*Q(2,d)/2**p
    eta=delt+deriv;eta0=delt+deriv0
    assert eta<1 and eta0<1
    # corrected inverse bound with weights rho_j=|1-r*omega_j|^(d-1)
    # integrate near zero exactly, then a certified upper chord Riemann sum
    power=order+1
    near=(Q(9,8)**(d-1)*Q(8,7)**(h+1))/(power*xi**power)
    far=Q(0);m=128
    for j in range(m//8,m):
        x,y=Q(j,m),Q(j+1,m)
        if y<=cl:lo=1+y*y-2*cu*y
        elif x>=cu:lo=1+x*x-2*cu*x
        else:lo=1-cu*cu
        assert lo>0
        f=(1+y)**(d-1)/lo_sqrt(lo)**(h+1)
        far+=f*(x**(-power)-y**(-power))/power
    integ=cs*(near+far/N0**power)/((1-Q(d-1,N0))*(1-eta))
    assert integ<1
    z0=(Q(3,2)*starttol+dom0)/(1-eta0) # projected amplitude comparison; only two derivative columns matter
    err=2*delt+d*(1+delt)*((1+z0)/(1-integ)-1)
    # nearest gap 1.5; rest use .4 increments, k=3 has extra .02 loss
    cfs=stirling(d)
    x=Q(44,7)*xi
    pref=hi_sqrt(Q(d))*x**((d-1)//2)*(hi_sqrt(x) if d%2==0 else 1)/sl**(d-1)
    lower=Q(0)
    for k in range(1,d):
        if k<=2:g=Q(2*d,5);fac=1
        elif k==3:g=g0-Q(2,100)+Q(2,5)*(d-1-k);fac=10
        else:g=g0+Q(2,5)*(d-1-k);fac=1
        assert g*xi>ceil(Q(d-1,2))
        lower+=abs(cfs[k])*fac/exp_lower(g*xi)
    lower*=pref
    if print_result:print('d',d,'J',J,'xi',xi,'r0',float(r0),'order',order,'eta',float(eta),'eta0',float(eta0),'dom0',float(dom0),'integ',float(integ),'error',float(err),'lower',float(lower),flush=True)
    return {'d':d,'J':J,'xi':xi,'r0':r0,'V':v,'a':a,'delt':delt,'eta':eta,'eta0':eta0,'dom0':dom0,'integ':integ,'err':err,'lower':lower,'A':A,'R':R,'h':h}

def root_hi(x,p,q,bits=40):
    # upper rational enclosure x^(p/q), 0<x<1
    lo,hi=0,1<<bits;target=x**p
    while hi-lo>1:
        m=(lo+hi)//2
        if Q(m,1<<bits)**q>=target:hi=m
        else:lo=m
    return Q(hi,1<<bits)

def small_gaps(d,starts,N0=512,g0=Q(11,5)):
    cl,_=lohi_cos(d)
    assert cl>Q(9,10)
    for k in range(4,d):
        _,cu=lohi_cos(k);s=Q(starts[k],N0)
        r=root_hi(s,k,d);ratio=root_hi(s,d-k,d)
        g=d*(cl+r*min(0,(2*cl-r)**2/4-Q(1,2)))-k*ratio*(cu+s/(2*(1-s)))
        target=g0+Q(2,5)*(d-1-k)
        assert g>target,(d,k,float(g),float(target))
    # S3 torus small radius; s=r^(d/3)<1/32
    s=Q(1,32);r=root_hi(s,3,d);ratio=root_hi(s,d-3,d)
    g=d*(cl+r*min(0,(2*cl-r)**2/4-Q(1,2)))-Q(3,2)*ratio/(1-s)
    assert g>g0-Q(2,100)+Q(2,5)*(d-4)
    # above 1/32, r >= s^(3/d) >= 1/5 for d>=7
    assert Q(1,5)**d < s**3
    return True

if __name__=='__main__':
 import sys
 starts={4:34,5:44,6:60}
 for d in map(int,sys.argv[1:]):
    for J in range(20,75):
        try:res=transport(d,J,order=5)
        except AssertionError:continue
        if res['err']<Q(16,10) and res['lower']<Q(1,20):
            transport(d,J,order=5,print_result=True); starts[d]=ceil(res['V']);
            print('small gap',small_gaps(d,starts),flush=True);break
    else:print('no parameter',d);break
