#!/usr/bin/env python3
"""Independent integer-arithmetic replay of Agent5's global cap proof.
NumPy/SciPy propose weights only. Coordinates, distances, potentials,
energies, cover and comparisons are certified by Fraction/Python integers.
"""
from fractions import Fraction as F
from math import factorial,isqrt,ceil,sqrt
import os,time
os.environ.setdefault('OPENBLAS_NUM_THREADS','4')
import numpy as np
import scipy.linalg as la
from scipy.spatial.distance import cdist

# A simple rational pi enclosure, verified by Machin's identity.
def atan(x,n):
    p=sum(((-1)**k*x**(2*k+1)/(2*k+1) for k in range(n)),F(0))
    q=p+(-1)**n*x**(2*n+1)/(2*n+1)
    return min(p,q),max(p,q)
a,b=atan(F(1,5),22);c,d=atan(F(1,239),10)
PL=F('3.141592653589793238');PU=F('3.141592653589793239')
assert PL<16*a-4*d<=16*b-4*c<PU
PM=(PL+PU)/2; PE=(PU-PL)/2
S=1<<34; W=1<<50
# Interval pairs. Each coordinate enclosure is checked after quantization.
def mul(x,y):
    vals=[a*b for a in x for b in y]
    return min(vals),max(vals)
def sub(x,y):return x[0]-y[1],x[1]-y[0]
def neg(x):return -x[1],-x[0]
def radius(e):
    c,_=trig(F(1,6),-e/2)
    assert c[0]>0
    return 1/(2*c[1]),1/(2*c[0])
# Exact interval sin/cos of a*pi+b. Round the reduced angle to dyadic 2^-50.
def trig(a,b):
    a,b=F(a),F(b);k=round((a*PM+b)/(PM/2));q=(a-F(k,2))*PM+b
    t=F(round(q*(1<<50)),1<<50)
    eps=abs(a-F(k,2))*PE+abs(q-t)
    assert abs(t)<F(4,5)
    # Taylor polynomials with alternating next-term absolute error.
    c=sum(((-1)**j*t**(2*j)/factorial(2*j) for j in range(10)),F(0))
    s=sum(((-1)**j*t**(2*j+1)/factorial(2*j+1) for j in range(10)),F(0))
    ce=eps+abs(t)**20/factorial(20);se=eps+abs(t)**21/factorial(21)
    ci=(c-ce,c+ce);si=(s-se,s+se)
    return ((ci,si),(neg(si),ci),(neg(ci),neg(si)),(si,neg(ci)))[k%4]
def fixed(x):
    z=round(S*(x[0]+x[1])/2)
    assert max(abs(F(z,S)-v) for v in x)<=F(1,S)
    return z

def shape(e,lam,n):
    assert 0<=e<=F(9,20) and sum(lam)==1 and min(lam)>=0 and max(lam)<=F(1,2)
    r=radius(e);assert F(1,2)<r[0]<=r[1]<F(578,1000)
    h=(PU/3-e)/n;assert 0<h<1
    betab=(F(0),e*(-2+6*lam[0]),e*(2-6*lam[2]));ell=[6*e*x for x in lam]
    xy=[]
    for j in range(3):
        a=F(2*j,3);b=betab[j];c,s=trig(a,b);cx,cy=mul(r,c),mul(r,s)
        for k in range(n):
            v=F(k,n)-F(1,2);c,s=trig(a+v/3,b-e*v)
            xy.append((fixed(sub(c,cx)),fixed(sub(s,cy))))
        if ell[j]:
            m=ceil(ell[j]/h);assert m>0 and ell[j]/m<=h
            for k in range(m):
                c,s=trig(a+F(1,3),b-e+F(k,m)*ell[j])
                xy.append((fixed(mul(r,c)),fixed(mul(r,s))))
    assert len(xy)>=3*n
    return xy,h

def propose(xy):
    # No operation in this function has a logical role except the final integer
    # nonnegativity and total-mass checks. Failed proposals cannot certify.
    p=np.asarray(xy,dtype=np.float64)/S;D=cdist(p,p);n=len(p);act=np.arange(n)
    for it in range(100):
        m=len(act);A=np.empty((m+1,m+1));A[:m,:m]=D[np.ix_(act,act)];A[m,:m]=1;A[:m,m]=-1;A[m,m]=0
        z=la.solve(A,np.r_[np.zeros(m),1.],check_finite=False)[:-1]
        if z.min()<-1e-12:act=act[z>=-1e-12];continue
        q=np.zeros(n);q[act]=np.maximum(z,0);q/=q.sum();u=D@q;v=int(np.argmax(u))
        if u[v]-q@u<1e-10 or v in act:break
        act=np.sort(np.r_[act,v])
    else:raise RuntimeError('proposal failed')
    ws=[int(x*W) for x in q];ws[int(np.argmax(q))]+=W-sum(ws)
    assert min(ws)>=0 and sum(ws)==W
    return ws

def energy(xy,h,ws):
    # The true scaled point lies within one unit per coordinate, so true
    # pairwise distance is within 2*sqrt(2)<3 units of integer-point distance.
    # Floor sqrt and add/subtract integers; no binary64 certificate operations.
    n=len(xy);assert len(ws)==n and min(ws)>=0 and sum(ws)==W
    u=[0]*n;elow=0
    for i,(xi,yi) in enumerate(xy):
        wi=ws[i];ui=0
        for j in range(i):
            wj=ws[j]
            if not (wi or wj):continue
            xj,yj=xy[j];d=isqrt((xi-xj)**2+(yi-yj)**2)
            hi=d+4;lo=max(0,d-3)
            ui+=hi*wj;u[j]+=hi*wi;elow+=lo*wi*wj
        u[i]+=ui
    M=F(max(u),S*W);L=F(2*elow,S*W*W)
    return 2*M/(1-h*h/32)-L,L

LOW=F('0.66752770');START=F(1,4000);END=F(9,20);K=F(4,3)
def margin(e):return e*(F(1,250)+e/40)
def cover():
    nodes=[START];scale=10**7
    while nodes[-1]<END:
        a=nodes[-1];s=margin(a)/5;step=F(isqrt(s.numerator*scale*scale//s.denominator),scale)
        b=min(END,a+step);assert b>a and F(5,2)*(b-a)**2<=margin(a)/2
        nodes.append(b)
    assert nodes[-1]==END and margin(START)>10*START**2
    return nodes

def main():
    x,h=shape(F(0),[F(1,3)]*3,500);_,L=energy(x,h,propose(x));assert L>LOW
    print('PASS triangle exact integer lower',str(L),float(L),flush=True)
    r=radius(END);assert 4*r[1]/PL<LOW
    assert F(1,4)+F(2,3)+4*F(578,1000)+F(25,4)<10
    assert F(1,4)+1+9*F(578,1000)<10 and F(9,4)*F(578,1000)<K
    ns=cover();total=0;worst=F(1);t0=time.monotonic();gaps={}
    for index,e in enumerate(ns):
        m=1
        while K*e*e/m**2>margin(e)/3:m+=1
        # Independent generation: all ordered lattice triples reduced to sorted.
        triples=sorted(set(tuple(sorted((i,j,m-i-j))) for i in range(m+1) for j in range(m-i+1)))
        assert len(triples)>0
        lim=LOW-margin(e)-K*e*e/m**2
        n0=max(12,ceil(float(PU/3-e)/sqrt(2.5*float(margin(e)))))
        sl=F(1)
        for tr in triples:
            lam=[F(1,2)-F(t,2*m) for t in tr]
            n=n0
            for attempt in range(4):
                x,h=shape(e,lam,n);U,_=energy(x,h,propose(x))
                if U<lim:break
                n*=2
            else:raise AssertionError((e,tr,U,lim))
            sl=min(sl,lim-U);total+=1
        worst=min(worst,sl);gaps[e]=margin(e)+sl
        print('PASS node',index+1,'/',len(ns),'eps',float(e),'m',m,'vertices',len(triples),'slack',float(sl),'sec',round(time.monotonic()-t0,2),flush=True)
    assert len(ns)==39 and total==365 and worst>F(5,10**7)
    # Independently certify the optional uniform deficit e/1500.
    assert all(b<=3*a for a,b in zip(ns,ns[1:]))
    assert margin(START)/START-10*START>F(1,1500)
    assert LOW-4*r[1]/PL>PU/4500
    print('PASS ALL',total,'vertices',len(ns),'epsilon nodes; min slack',float(worst),'; exact integer potentials; optional uniform deficit PASS',flush=True)
    # Sharpen the global deficit using actual exact upper margins at both
    # endpoints, not just half the smaller prescribed target. The minimum
    # on each interval is attained at a rational clipped critical point.
    c=F(3,1000);mins=F(1)
    assert gaps[START]/START-10*START>c
    for a,b in zip(ns,ns[1:]):
        d=(gaps[b]-gaps[a])/(b-a)-10*(b-a)-c
        t=min(b-a,max(F(0),-d/20))
        v=gaps[a]-c*a+d*t+10*t*t
        assert v>0;mins=min(mins,v)
    # R(e) is convex and decreasing, so LOW-4R(e)/pi-c*e is concave.
    # It suffices to check both disk-tail endpoints e=END and e=pi/3.
    assert LOW-4*r[1]/PL>c*END and LOW-2/PL>c*PU/3
    print('PASS uniform deficit >= 0.003*epsilon; min mesh slack',float(mins),'; local slope',float(gaps[START]/START-10*START),flush=True)
if __name__=='__main__':main()
