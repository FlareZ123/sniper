#!/usr/bin/env python3
"""Validated two-corner lower bound. Python 3 + mpmath + sympy.
Analytic approximation and tail bounds are given in accompanying note.
Run without options to rebuild and verify all certificates.
"""
from fractions import Fraction as F
from math import comb
from functools import lru_cache
import json, sys
from mpmath import mp, iv
import sympy as sy
N=280; S=10**26; ST=10**36; J=12
mp.dps=340; iv.dps=340

def V(x):
    if isinstance(x,F): return iv.mpf(x.numerator)/x.denominator
    if isinstance(x,sy.Rational): return iv.mpf(int(x.p))/int(x.q)
    return iv.mpf(x)
def symerr(e):return iv.mpf([-1,1])*V(e)
def roundiv(x):
    # Propose exact rational using midpoint, then verify the error.
    q=int(mp.nint(mp.mpf(x.mid._mpi_[0])*S))
    assert abs(x-V(F(q,S))) < V(F(1,S)), 'rounding enclosure failed'
    return q

def poly_small():
    K=123
    s=[2*sy.bernoulli(n)/sy.factorial(n) for n in range(K+1)];s[1]=sy.Integer(-1)
    for n in range(K+1):
        for i,c in enumerate([sy.Rational(-43,3),7,-2,sy.Rational(1,6)]):
            if n>=i:s[n]+=c*(-1)**(n-i)/sy.factorial(n-i)
        for i,c in enumerate([sy.Rational(37,3),sy.Rational(13,3)]):
            if n>=i:s[n]+=c*(-2)**(n-i)/sy.factorial(n-i)
    v=[sy.Integer(0)]+[s[n]/((n+1)*(n+2)) for n in range(K+1)]
    B=[sy.bernoulli(n)/sy.factorial(n) for n in range(K+2)]
    phi=[sum(v[j]*B[i-j] for j in range(i+1)) for i in range(K+2)]
    f=[phi[i+3]*(i+3)*(i+2)*(i+1) for i in range(120)]
    assert f[0]==0 and f[1]==sy.Rational(1,3)
    return [V(c) for c in f]
def horner(c,x):
    z=V(0)
    for a in reversed(c):z=z*x+a
    return z

def zeta3():
    s=V(0)
    for k in range(180):
        d=sum((F((-1)**j*comb(k,j),(j+1)**3) for j in range(k+1)),F(0))
        assert 0<d<=1
        s+=V(d/F(2**(k+1)))
    return 4*(s+iv.mpf([0,1])*V(F(1,2**180)))/3

def node_values(t,sm,M,M1):
    if t< V(F(11,10)):
        q=F(11,30);f=horner(sm,t)+symerr(F(10**9)*q**120/(1-q))
    else:
        assert t>1
        z=iv.exp(-t);w=1-z;z2=z*z;L2=V(0);L3=V(0);zk=V(1)
        for n in range(1,141):
            zk*=z;L2+=zk/n**2;L3+=zk/n**3
        rem=zk*z/(1-z);L2+=iv.mpf([0,1])*rem;L3+=iv.mpf([0,1])*rem;L1=-iv.ln(w)
        Q=t**3/6-t*t+2*t-V(F(25,3));Qp=t*t/2-2*t+2;Q2=V(F(13,12))*t+V(F(25,6))
        vv=M*t-M1+z*Q+z2*Q2+2*t*L2+4*L3
        vp=M+z*(Qp-Q)+z2*(V(F(13,12))-2*Q2)-2*L2-2*t*L1
        sig=2*t*z/w+z*(t**3/6-2*t*t+7*t-V(F(43,3)))+z2*(13*t/3+V(F(37,3)))
        sigp=2*z/w-2*t*z/w**2+z*(-t**3/6+V(F(5,2))*t*t-11*t+V(F(64,3)))+z2*(-26*t/3-V(F(61,3)))
        f=(w**3*sigp-3*z*w*w*sig+3*z*(1-z2)*vp-z*(1+4*z+z2)*vv)/w**4
    return f,t*iv.exp(-t)

def build_cheb():
    sm=poly_small();tail=F(10**9,3)*F(1,3)**119/(1-F(1,3))
    for j in range(100):
        t=iv.mpf([V(F(j,100)).a,V(F(j+1,100)).b]);assert horner(sm[1:],t)-V(tail)>0,('small positivity',j)
    M=iv.pi**2/3-V(F(37,12));M1=4*zeta3()-V(F(25,6));assert 0<M and M<V(F(21,100)) and 0<M1 and M1<1
    f=[V(0)]*N;g=[V(0)]*N
    for k in range(N):
        y=iv.cos(iv.pi*V(F(2*k+1,2*N)));t=20*(1+y);fv,gv=node_values(t,sm,M,M1)
        T0=V(1);T1=y;f[0]+=fv;g[0]+=gv
        for j in range(1,N):
            f[j]+=fv*T1;g[j]+=gv*T1;T0,T1=T1,2*y*T1-T0
        if k%70==0:print('interpolation nodes',k,flush=True)
    out=[]
    for a in [f,g]:
        c=[roundiv(v*V(F(1 if j==0 else 2,N))) for j,v in enumerate(a)]
        assert sum(map(abs,c))<S;out.append(c)
    assert 20*10**11*F(4,5)**N+F(N,S)<F(2,10**15)
    # Second derivative of interpolation error: T_k'' in t has norm <= k^4/400.
    # For k>=280, successive k^4*(4/5)^k ratios are <= 5/6.
    assert F(4,5)*F(N+1,N)**4<F(5,6)
    ee=F(10**11,100)*N**4*F(4,5)**N*6+F(sum(k**4 for k in range(N)),400*S)
    assert ee<F(4,10**8)
    # Coarse uniform P'' bound for complex-nu Cauchy.
    assert all(sum(abs(v)*k**4 for k,v in enumerate(c)) < 400*S*100 for c in out)
    return out

def cheb_to_mono(a):
    out=[0]*N; p=[1]; q=[-1,2]
    for j in range(N):
        for i,v in enumerate(p):out[i]+=a[j]*v
        if j==N-1:break
        if j==0:p,q=q,p
        else:
            r=[0]*(len(p)+1)
            for i,v in enumerate(p):r[i]-=2*v;r[i+1]+=4*v
            for i,v in enumerate(q):r[i]-=v
            p,q=r,p
    return out

def mono_to_cheb_beta(monos,center):
    f=[[V(0)]*N for _ in range(J+1)];g=[[V(0)]*N for _ in range(J+1)];b=[V(1)]+[V(0)]*J;cc=V(center)
    for m in range(N):
        if m:
            bb=[]
            for j in range(J+1):bb.append((m*b[j]-(bb[j-1] if j else 0))/(m+cc))
            b=bb
        # x^m = 4^-m [C(2m,m) + 2 sum C(2m,m-k) T_k(2x-1)]
        wf=[V(F(monos[0][m]*comb(2*m,m-k)*(1 if k==0 else 2),S*4**m)) for k in range(m+1)]
        wg=[V(F(monos[1][m]*comb(2*m,m-k)*(1 if k==0 else 2),S*4**m)) for k in range(m+1)]
        for j in range(J+1):
            if b[j]==0:continue
            for k in range(m+1):f[j][k]+=b[j]*wf[k];g[j][k]+=b[j]*wg[k]
        if m%70==0:print('beta transform',center,m,flush=True)
    return [[[roundiv(v) for v in row] for row in h] for h in (f,g)]

def build():
    a=build_cheb();print('cheb sample construction PASS',flush=True);monos=[cheb_to_mono(x) for x in a]
    for x,c in zip(a,monos):assert c[0]==sum((-1)**j*v for j,v in enumerate(x)) and sum(c)==sum(x)
    centers=[F(261,2000),F(1071,2000)];H=[mono_to_cheb_beta(monos,c) for c in centers]
    for c in centers:
        R=c/2;h=F(1,400);q=h/R
        e=F(2,10**15)+F(N,S)/(1-h)+3*q**(J+1)/(1-q)
        de=F(2,10**15)*2/(c-h)+F(N,S)/(1-h)**2+F(3)/R*q**J*((J+1)-J*q)/(1-q)**2
        assert e<F(1,10**12) and de<F(1,10**10)
        dd=F(4,10**8)+F(sum(k**4 for k in range(N)),400*S)/(1-h)+300*q**(J+1)/(1-q)
        assert dd<F(5,10**8)
    print('H and H_nu error bounds PASS',flush=True);return H

@lru_cache(maxsize=16384)
def basis(t):
    y=t/20-1;assert -1<=y<=1;n,d=y.numerator,y.denominator;T=[ST,n*ST//d]
    for k in range(1,N-1):T.append((2*n*T[-1])//d-T[-2])
    return T

def diff_cheb(c):
    n=len(c)-1;b=[0]*(n+2)
    for j in range(n,0,-1):b[j-1]=b[j+1]+2*j*c[j]
    assert b[0]%2==0;b[0]//=2;return b[:len(c)]
class Poly:
    def __init__(self,c):
        self.c=c;self.dc=diff_cheb(c)
        self.e=F(sum(abs(a)*k*(k+1) for k,a in enumerate(c)),2*ST*S)
        self.de=F(sum(abs(a)*k*(k+1) for k,a in enumerate(self.dc)),40*ST*S)
        self.m2=F(sum(abs(a)*k**4 for k,a in enumerate(c)),400*S)
    def bounds(self,l,r):
        mid=(l+r)/2;h=(r-l)/2;b=basis(mid)
        v=F(sum(a*w for a,w in zip(self.c,b)),S*ST);d=F(sum(a*w for a,w in zip(self.dc,b)),20*S*ST)
        e=self.e+h*(abs(d)+self.de)+self.m2*h*h/2;return v-e,v+e

def mkpoly(f,g,a,c=None,curvature=False):
    if curvature:
        return [Poly([int(F(x+a*y,400)) for x,y in zip(diff_cheb(diff_cheb(ff)),diff_cheb(diff_cheb(gg)))]) for ff,gg in zip(f,g)]
    if c is None:return [Poly([int(x+a*y) for x,y in zip(ff,gg)]) for ff,gg in zip(f,g)]
    return [Poly([int((j+1)*(x+a*y)-c*z) for x,y,z in zip(f[j+1],g[j+1],g[j])]) for j in range(J)]+[Poly([int(-c*z) for z in g[J]])]

def shift_poly(p,delta):
    if delta==0:return p
    return [Poly([int(sum((F(comb(k,j))*delta**(k-j)*p[k].c[i] for k in range(j,len(p))),F(0))) for i in range(N)]) for j in range(len(p))]
MARGIN=F(1,10**9);checks=0;max_depth=0

def enclose(p,l,r,h):
    lo,hi=p[0].bounds(l,r)
    if h:
        for j,P in enumerate(p[1:],1):
            a,b=P.bounds(l,r);e=max(abs(a),abs(b))*h**j;lo-=e;hi+=e
    return lo,hi

def certify(p,l,r,h,sign,depth=0):
    global checks,max_depth
    lo,hi=enclose(p,l,r,h);checks+=1;max_depth=max(max_depth,depth)
    if (lo>MARGIN if sign>0 else hi< -MARGIN):return
    if depth>=24 or l==r:raise AssertionError(('unproved',float(l),float(r),float(lo),float(hi),float(h),sign))
    m=(l+r)/2;certify(p,l,m,h,sign,depth+1);certify(p,m,r,h,sign,depth+1)

def rect(p,l,r,slab,sign,parts=4):
    a,b=slab
    for i in range(parts):
        x=a+(b-a)*i/parts;y=a+(b-a)*(i+1)/parts;P=shift_poly(p,(x+y)/2);certify(P,l,r,(y-x)/2,sign)

def point_nu(p,l,r,delta,sign):certify(shift_poly(p,delta),l,r,F(0),sign)

def suite(H):
    global MARGIN
    assert F(27,10)**20>10**8 and F(27,10)**39>10**16
    for eps,nu,threshold in [(F(872,1000),F(128,1000),F(88,1000)),(F(467,1000),F(533,1000),F(164,10000))]:
        tail=(4*eps*F(21,100)/40+F(40,10**8)*(20**3+3*20**2+6*20+6)+F(80,10**16)/nu*39**3)/F(999,1000);assert tail<threshold
    data=[(F(261,2000),[(F(28,10),F(38,10)),(F(76,10),F(93,10))],F(88,1000),F(92,1000),[(F(903,10000),0,F(84,10)),(F(88,1000),1,F(328,100))],F(45,100),[-1,1]),(F(1071,2000),[(F(34,10),F(45,10)),(F(82,10),F(102,10))],F(164,10000),F(172,10000),[(F(1691,100000),1,F(4015,1000)),(F(1651,100000),0,F(9165,1000))],F(72,1000),[1,-1])]
    h=F(1,400)
    for i,(center,windows,low,high,ends,c,signs) in enumerate(data):
        f,g=H[i];p=mkpoly(f,g,low);win=ends[1][2]
        point_nu(p,win,win,h,-1);point_nu(mkpoly(f,g,high),F(1),F(40),-h,1)
        (l1,r1),(l2,r2)=windows
        for l,r in [(F(1),l1),(r1,l2),(r2,F(40))]:rect(p,l,r,(-h,h),1)
        print('slab',i,'global exclusion PASS, checks',checks,flush=True)
        for j,(a,lose,twin) in enumerate(ends):
            d=-h if j==0 else h;Q=mkpoly(f,g,a);point_nu(Q,*windows[lose],d,1);point_nu(Q,twin,twin,d,-1)
        print('slab',i,'endpoint dominance PASS, checks',checks,flush=True)
        for a in [low,high]:
            Q=mkpoly(f,g,a,c)
            for (l,r),sign in zip(windows,signs):rect(Q,l,r,(-h,h),sign)
        print('slab',i,'strict separated slope PASS, checks',checks,'depth',max_depth,flush=True)
        # Uniform strict convexity of boundary density in each window.
        MARGIN=F(1,10**6)
        for a in [low,high]:
            Q=mkpoly(f,g,a,curvature=True)
            for l,r in windows:rect(Q,l,r,(-h,h),1)
        MARGIN=F(1,10**9)
        print('slab',i,'strict convexity PASS, checks',checks,'depth',max_depth,flush=True)
    print('ALL TWO-CORNER CERTIFICATE CHECKS PASS',checks,max_depth,flush=True)
if __name__=='__main__':
    if '--reuse' in sys.argv:
        with open('/tmp/mouaden_h146.json') as f:H=json.load(f)
    else:
        H=build()
        with open('/tmp/mouaden_h146.json','w') as f:json.dump(H,f,separators=(',',':'))
    suite(H)
