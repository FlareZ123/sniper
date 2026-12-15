#!/usr/bin/env python3
"""Rigorous shape of principal zero on entire existence interval."""
from fractions import Fraction as Q
from functools import lru_cache
from math import lgamma, exp
from certify_upper_transitions_agent18 import Fbox, cbounds, pbounds, K, const, add, neg, mul
from certify_bifurcation_agent18 import A

@lru_cache(None)
def trigamma_bounds(x):
    # Integral-test enclosure for decreasing positive series.
    assert x>2
    n=8
    s=sum((1/(x+j)**2 for j in range(n)),Q(0)); t=x+n
    return s+1/t,s+1/t+1/t**2

def aa_box(a,b,x):
    # F_aa. Interval evaluation of each signed coefficient, psi positive.
    assert 1<a<=b and 0<x[0]<=x[1]<=15
    aa,bb=cbounds(a),cbounds(b); pa,pb=pbounds(a),pbounds(b)
    f=const(0); xp=[(x[0]**k,x[1]**k) for k in range(K+1)]
    for k in range(1,K):
        c=(bb[k][0],aa[k][1]);p=(pa[k][0],pb[k][1]);tp=(trigamma_bounds(b*k+2)[0],trigamma_bounds(a*k+2)[1])
        v=mul(mul(mul(const(k*k),c),add(mul(p,p),neg(tp))),xp[k])
        f=add(f,v if k%2==0 else neg(v))
    # |psi^2-psi'| <= z^2+1; z>=2, psi'<1/z+1/z^2<1.
    # consecutive majorant ratios <= ((k+1)/k)^4 x/(ak+2)
    assert Q(K+1,K)**4*x[1]/(a*K+2)<Q(1,2)
    t=K*K*((b*K+2)**2+1)*aa[K][1]*xp[K][1]
    return add(f,(-2*t,2*t))

def ax_box(a,b,x):
    aa,bb=cbounds(a),cbounds(b); pa,pb=pbounds(a),pbounds(b)
    f=const(0);xp=[(x[0]**k,x[1]**k) for k in range(K+1)]
    for k in range(1,K):
        c=(bb[k][0],aa[k][1]);p=(pa[k][0],pb[k][1])
        v=mul(mul(mul(const(k*k),c),p),xp[k-1]);f=add(f,v if k%2 else neg(v))
    assert Q(K+1,K)**3*x[1]/(a*K+2)<Q(1,2)
    t=K*K*(b*K+2)*aa[K][1]*xp[K-1][1]
    return add(f,(-2*t,2*t))

def absmax(v):return max(abs(v[0]),abs(v[1]))
def point_sign(a,b,x):
    c=(a+b)/2
    f=Fbox(c,c,(x,x));v=Fbox(a,b,(x,x),True)[1];e=(b-a)/2*absmax(v)
    return f[0]-e,f[1]+e

def Fa_mean(a,b,x,y):
    c=(a+b)/2;z=(x+y)/2
    v=Fbox(c,c,(z,z),True)[1]
    da=absmax(aa_box(a,b,(x,y)))*(b-a)/2
    dx=absmax(ax_box(a,b,(x,y)))*(y-x)/2
    return v[0]-da-dx,v[1]+da+dx

# Midpoint floating search merely proposes a rational rectangle; every
# acceptance uses independent directed-rounding/exact-rational inequalities.
def approx_root(a):
    c=[exp(-lgamma(float(a)*k+2)) for k in range(K)]
    def f(x):
        t=0.0
        for k in range(K-1,-1,-1):t=t*(-x)+c[k]
        return t
    l,h=0.,14.
    if f(h)>=0:return None
    for _ in range(38):
        m=(l+h)/2
        if f(m)>0:l=m
        else:h=m
    return Q(round((l+h)*5000000),10000000)

def check(a,b,mode):
    z=approx_root((a+b)/2)
    if z is None:return None
    # Try a few narrow to broad widths; break at first bracket because
    # larger brackets only degrade the natural derivative enclosure.
    for w in [Q('0.0005'),Q('.001'),Q('.002'),Q('.004'),Q('.008'),Q('.016'),Q('.032'),Q('.064'),Q('.128'),Q('.256'),Q('.512')]:
        x,y=max(z-w,Q(1)),min(z+w,Q(14))
        if not (0<x<y<=14):continue
        if point_sign(a,b,x)[0]<=0 or point_sign(a,b,y)[1]>=0:continue
        if mode=='aa':
            v=aa_box(a,b,(x,y));m=v[0]
        else:
            assert mode in ('plus','minus')
            v=Fa_mean(a,b,x,y);m=v[0] if mode=='plus' else -v[1]
        return (m,x,y) if m>0 else None
    return None

def certify(a,b,mode):
    stack=[(a,b,0)];n=0;deep=0;least=None;xl=Q(100);xh=Q(0)
    while stack:
        l,h,d=stack.pop();w=check(l,h,mode)
        if w is not None:
            m,x,y=w;n+=1;deep=max(deep,d);least=m if least is None else min(least,m);xl=min(xl,x);xh=max(xh,y)
        else:
            assert d<24, ('failed',mode,l,h,d)
            c=(l+h)/2;stack.extend([(l,c,d+1),(c,h,d+1)])
    print(mode,a,b,'leaves',n,'depth',deep,'margin floor 1e-6 units',least*10**6//1,'root range',xl,xh,flush=True)

def near_check():
    # F(C,L)>0 and F_a<0 on rectangle imply F(a,L)>0 for a<=C.
    L=Q('13.5');H=Q('14.009');C=Q('1.5992')
    assert Fbox(C,C,(L,L))[0]>0
    stack=[(A,C,L,H,0)];n=0
    while stack:
        a,b,x,y,d=stack.pop()
        if Fbox(a,b,(x,y),True)[1][1]<0:n+=1;continue
        assert d<20
        if (b-a)*100 > y-x:
            c=(a+b)/2;stack.extend([(a,c,x,y,d+1),(c,b,x,y,d+1)])
        else:
            c=(x+y)/2;stack.extend([(a,b,x,c,d+1),(a,b,c,y,d+1)])
    print('near-threshold F_a negative, leaves',n,flush=True)

def min_check():
    a=Q('1.83265003171321');b=Q('1.83265003171322')
    x=Q('9.43439790195982669363');y=Q('9.43439790195982669364')
    assert point_sign(a,b,x)[0]>0 and point_sign(a,b,y)[1]<0
    assert Fbox(a,a,(x,y),True)[1][1]<0
    assert Fbox(b,b,(x,y),True)[1][0]>0
    print('minimum parameter between',a,b,'minimum magnitude between',x,y)

def main():
    near_check()
    certify(Q('1.5992'),Q('1.62'),'minus')
    certify(Q('1.62'),Q('1.82'),'minus')
    certify(Q('1.82'),Q('1.84'),'aa')
    certify(Q('1.84'),Q(2),'plus')
    min_check()
    print('PASS: principal-zero unique minimum and global strict monotonicity intervals',flush=True)
if __name__=='__main__':main()
