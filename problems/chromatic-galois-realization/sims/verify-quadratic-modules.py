"""Exact arithmetic checks for a rational perturbation using a quadratic module."""
from fractions import Fraction as F
def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,v in enumerate(a): c[i]+=v
    for i,v in enumerate(b): c[i]+=v
    return c
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,u in enumerate(a):
        for j,v in enumerate(b): c[i+j]+=u*v
    return c
a=F(1,3);u0=F(2);u=F(8);v=F(1,2);c=F(2);h=F(2)
P=add(add(mul([-a,1],[0,c,0,1]),[u0*c,0,u0]),[0,v,u])
for M in [6,12,30,60,120,600]:
    A,H,C,S,L,n0=map(int,[M*a,M*h,M*M*c,M*M*u,M**3*v,M*M*u0])
    k=2*H+1;num=2*L+S
    D=num//k-(num//k-num*pow(k,-1,4))%4
    nb=(num-k*D)//4;np=(S-2*nb+D)//2;nm=(S-2*nb-D)//2
    assert min(nb,np,nm,n0)>=0
    assert np+nm+2*nb==S and H*np-(H+1)*nm+nb==L
    z1,z2,z12=-H,1+H,-H*H-H-C
    eb=A+1+z12+np+nm+nb;e1=z1-z12-nm;e2=z2-z12-np;e0=A+1+n0
    assert min(eb,e1,e2,e0)>=0
    c0=n0+np+nm+nb;T=c0+A;N=c0+eb+e1+e2+e0
    cw=c0-n0+e0;c1=c0-np-nb+eb+e1;c2=c0-nm-nb+eb+e2;c12=c0-np-nm-nb+eb
    assert cw==T+1 and [c1,c2,c12]==[T+1+z1,T+1+z2,T+1+z12]
    q=add(mul([z1,1],[z2,1]),[-z12,-1])
    assert q==[C,0,1]
    direct=add(add(mul([-A,1],mul([0,1],q)),[n0*t for t in q]),[0,L,S])
    assert direct==[p*M**(4-i) for i,p in enumerate(P)]
    print("M",M,"N",N,"missing",np,nm,nb,"all identities PASS")
