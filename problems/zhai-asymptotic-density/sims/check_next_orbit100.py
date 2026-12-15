#!/usr/bin/env python3
"""Independent exact event-envelope checks for finite phase order m=q+2.
All conclusions in the accompanying manuscript are analytic; these are finite
regressions. Anchor costs and locations are integer-scaled rational numbers.
"""
from fractions import Fraction as F
from math import gcd,lcm,ceil
from random import Random

def envelope(period, anchors):
    # For every anchor, compute exact forward minimum with both ordinary and
    # cyclic predecessor costs. Between successive anchors the slope is one.
    best={}
    for x,c in anchors:
        x%=period
        best[x]=min(c,best.get(x,c))
    xs=sorted(best)
    vs=[best[x]-x for x in xs]
    pre=[]
    for v in vs: pre.append(min(pre[-1],v) if pre else v)
    suf=[10**100]*(len(xs)+1)
    for i in range(len(xs)-1,-1,-1): suf[i]=min(vs[i],suf[i+1])
    area2=0; D=0
    for i,x in enumerate(xs):
        val=x+min(pre[i],period+suf[i+1])
        g=(xs[i+1] if i+1<len(xs) else xs[0]+period)-x
        area2+=g*(2*val+g); D=max(D,val+g)
    return F(area2,2*period),D

def metric(q,m,p,h,phi,shift,ideal=False):
    a=h/q; L=lcm(a.denominator,phi.denominator)
    H=int(h*L); A=int(a*L); U=shift*L+int(phi*L)
    period=m*L
    means=[]; diam=[]
    # k cycles cost kH extra; once kH>=period the n-jump
    # word followed by forward travel is always at least as good.
    for n in range(q):
        anchors=[]
        for k in range(ceil(F(period,H))):
            cnt=m if ideal and k>=1 else min(m,n+k*q+1)
            anchors.extend((k*U+j*p*L,n*A+k*H) for j in range(cnt))
        M,D=envelope(period,anchors)
        means.append(M/L);diam.append(F(D,L))
    return sum(means)/q,max(diam)

def onejump(h,phi):
    L=lcm(h.denominator,phi.denominator)
    H=int(h*L); P=int(phi*L)
    M,D=envelope(L,[(k*P,k*H) for k in range(ceil(F(L,H)))])
    return M/L,F(D,L)

def gaps(m,p,j):
    xs=sorted(i*p%m for i in range(j))
    return [b-a for a,b in zip(xs,xs[1:]+[xs[0]+m])]

def check(q,p,h,phi,shift):
    m=q+2;a=h/q
    M,D=metric(q,m,p,h,phi,shift)
    M0,D0=metric(q,m,p,h,phi,shift,ideal=True)
    defect=(M-M0)*q*m
    assert 0<=defect<=h and D>=D0,(q,p,h,phi,shift,defect)
    if h>=m: # supercritical
        assert M/D<=F(2,3)-F(1,6*q*q)
        return
    if phi>h:
        Mf,Hf=onejump(h,phi)
        assert (2-Mf/Hf)**2>=2 and Mf/Hf<=1
        assert M0==Mf+(q-F(1,m))*a
        assert D0==Hf+(2*q-1)*a
        assert M<=Mf+q*a
    else:
        t=h-phi
        fc=lambda j:(1-phi)*min(j,t)+phi*min(j,t+1)
        kc=lambda j:max(1+min(j,t),phi+min(j,t+1))
        ig=[gaps(m,pow(p,-1,m),j) for j in range(1,m+1)]
        H=[max(g) for g in ig]
        Q=[sum(g*(g-1)//2 for g in gs) for gs in ig]
        T=[sum(g**3 for g in gs) for gs in ig]
        delta=[Q[j]-Q[j+1] for j in range(m-1)]
        e=[1+fc(j)-kc(j) for j in range(1,m)]
        assert all(0<=v<=F(1,4) for v in e)
        C=sum(fc(j)*delta[j-1] for j in range(1,m))
        E=sum(v*d for v,d in zip(e,delta))
        assert defect<=fc(1)
        assert M0==F(1,2)+(q-1)*a/2+(C-fc(1))/(q*m)
        assert D0==max([1+(q-1)*a]+[min(q-1,H[j-1]-2)*a+kc(j) for j in range(1,m)])
        assert C<=(D-1+2*a)*Q[0]-a*F(T[0]-T[-1],3)+E+a*delta[0]
        assert 6*(M-D/2)<=3*(D-1)/q+(q-5)*a+6*(E+a*delta[0])/(q*m)
        if q>=3:
            if t<1:
                assert D>=1+h
                margin=F(5,8)-F(3,4*q)+(F(1,2)-F(3,q))*a
                assert margin>0
            elif q>=5:
                assert D>=2+(q-1)*a
                assert F(13,8)-F(15,4*q)-a/2>0
            elif q==4:
                assert F(13,8)-F(15,4*q)-a/2+F(3*(2*m-1),8*q*m)>0
            elif a<F(3,2):
                assert E<=1 and delta[0]<=6
                assert F(2,5)*a+F(2,5)<1
            else:
                assert t>F(7,2) and E<=F(1,4)
                assert F(2,5)*a+F(1,10)<1
        else:
            assert p in (1,3) and delta==[3,2,1]
            assert M<=F(1,2)+a/2+(3*fc(1)+2*fc(2)+fc(3))/8
    assert 3*M<2*D,(q,p,h,phi,shift,M,D)

def main():
    rng=Random(1006154); cases=0
    for q in range(2,9):
        m=q+2
        for p in range(1,m):
            if gcd(p,m)!=1: continue
            for phi in [F(0),F(1,4),F(1,2),F(3,4),F(9,10)]:
                hs={F(1,10),F(1,2),F(1),phi,F(1)+phi,F(2)+phi,F(m-1)+phi,F(m),F(m+1),F(m,2)}
                for h in hs:
                    if h<=0:continue
                    for shift in range(m):
                        check(q,p,h,phi,shift);cases+=1
    for _ in range(2500):
        q=rng.randrange(2,35);m=q+2
        p=rng.choice([p for p in range(1,m) if gcd(p,m)==1])
        den=rng.randrange(2,60);phi=F(rng.randrange(den),den)
        h=F(rng.randrange(1,(m+1)*den+1),den)
        check(q,p,h,phi,rng.randrange(m));cases+=1
    print('PASS',cases,'exact complete rational event envelopes, including all boundary phases and shifts')
if __name__=='__main__':main()
