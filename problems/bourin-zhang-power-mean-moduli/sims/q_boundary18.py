#!/usr/bin/env python3
"""Independent q=4 review and exact upper-tail pencil, Agent18."""
from fractions import Fraction as Q

def data(u,w,q):
    p=Q(3,2);r=q/p;a,b=r.numerator,r.denominator
    R=w**b;rho=u**3;assert 0<rho<R<1
    s=(1-u*u)/(1+u*u);c=(1-R)*(1+rho)/((1+R)*(1-rho));D=1-c*c
    weight=(1/(1+w**a),w**a/(1+w**a))
    L=[]
    for z in (1,-1):
        A=(1+z*c)/2;B=(1-z*c)/2
        m=A+B*rho
        ms=p*(A/(1+s)-B*rho/(1-s))
        mc=z*(1-rho)/2
        mss=p*(p-1)*(A/(1+s)**2+B*rho/(1-s)**2)
        msc=z*p*(1/(1+s)+rho/(1-s))/2
        L.append((m,ms,mc,mss,msc))
    S=sum(w*ms/m for w,(m,ms,mc,mss,msc) in zip(weight,L))/p
    C=sum(w*mc/m for w,(m,ms,mc,mss,msc) in zip(weight,L))/p
    H=sum(w*(mss/m+(r-1)*(ms/m)**2) for w,(m,ms,mc,mss,msc) in zip(weight,L))/p+(1-q)*S*S
    I=sum(w*(msc/m+(r-1)*ms*mc/m**2) for w,(m,ms,mc,mss,msc) in zip(weight,L))/p+(1-q)*S*C
    K=sum(w*(r-1)*(mc/m)**2 for w,(m,ms,mc,mss,msc) in zip(weight,L))/p+(1-q)*C*C
    A0=1-s*S-c*C;E1=A0+D*(K-I*I/H)
    return dict(u=u,w=w,q=q,R=R,s=s,c=c,D=D,L=L,weight=weight,S=S,C=C,H=H,I=I,K=K,A0=A0,E1=E1)

def pencil(d,k):
    # j=-k*sqrt(D), with k rational. m'(0)/sqrt(D)=mc-k*ms.
    p=Q(3,2); s,c,D=d['s'],d['c'],d['D']; out=[]
    for m,ms,mc,mss,msc in d['L']:
        l=(mc-k*ms)/m
        # g=h*m(s,c)^(1/p); h'=0, h''=1, s''=-s,c''=-c
        mu=1+(-s*ms-c*mc+D*(k*k*mss-2*k*msc))/(p*m)+(1/p)*(1/p-1)*D*l*l
        lam=l/p
        out.append((mu,lam))
    (muP,lamP),(muM,lamM)=out
    gap=D*(lamP-lamM)**2;z=d['weight'][1]/d['weight'][0];q=d['q']
    fpp=(muP+z*muM)/(1+z)+(q-1)*z*gap/(1+z)**2
    return dict(muP=muP,muM=muM,gap=gap,z=z,fpp=fpp,k=k)

def main():
    d=data(Q(1,3),Q(1,2),Q(4))
    expected=dict(s=Q(4,5),c=Q(98,117),S=Q(49685,93548),C=Q(1209,3598),
                  H=Q(4888210625,52507369824),I=Q(18007635,51782416),
                  K=Q(1002339,25891208),A0=Q(20603,70161),D=Q(4085,13689),
                  E1=-Q(4750213663583,57617573270985))
    for key,value in expected.items():assert d[key]==value,(key,d[key],value)
    assert d['L'][0][0]==Q(224,243) and d['L'][1][0]==Q(28,243)
    assert pencil(d,d['I']/d['H'])['fpp']==d['E1']
    print('PASS independent q=4 derivative table, normalized m values and pencil')
    d=data(Q(11,40),Q(1199,1200),Q(7043,2000));e=pencil(d,Q(99,25))
    assert d['R']<Q(1,8) and e['z']<Q(1,300)
    assert e['muP']<-Q(1,10) and e['muM']>0 and 0<=e['gap']<3
    assert e['fpp']<-Q(1,200000)
    print('PASS exact q0=7043/2000 exclusion and monotone-tail inequalities')
    print('approximate diagnostic only:',{k:float(v) for k,v in e.items()})
if __name__=='__main__':main()
