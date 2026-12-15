"""Exact algebraic identity checks and numerical sharp-value diagnostic.
The proof of all-order uniqueness and global dominance is in the manuscript.
The rational checks expand all polynomial coefficients for chosen integer
h,q and rational b; the algebraic identities also follow by expansion.
The final bisection output is illustrative, not a proof or stability test.
"""
from fractions import Fraction as F
from math import acos, atan, atan2, cos, sin, sqrt, pi
from heterogeneous_corners61 import add, scale, mul

def ident(h,q,b):
    T=(q-1)*b
    C=(1+b)*(1-T); D=(1-b)*(1+T)
    E=[C,D]; P=[(1+b)**2,(1-b)**2]; G=[(1-T)**2,(1+T)**2]
    L=add(mul(E,E),[F(0),4*h*h*q*q*b*b])
    assert add(mul(E,E),[F(0),4*q*q*b*b])==mul(P,G)
    a=q*q*(h*h-1)*b
    R=[(1-T)**2*((1-T)**2-a),2*(1-T*T)**2,
       (1+T)**2*((1+T)**2+a)]
    assert add(mul(G,L),scale(mul(mul([C,-D],E),[1,1]),-a))==mul(P,R)
    for c in [F(-1),F(-2,3),F(0),F(3,5),F(1)]:
        D0=1-(q-2)*b*c-(q-1)*b*b
        r=1+2*b*c+b*b
        assert (b+c)*D0-q*b*(1-c*c)==r*(c-(q-1)*b)
    # automorphism magnitude coefficient identity, for x<b
    x=b/3
    bp=(b-x)/(1-b*x)
    cp=(1-x*x)/(1-b*x)
    assert 0<bp<1 and cp>1
    assert (1-b*x)*bp==b-x
    assert cp*(1-b*x)==1-x*x

def maximum(m,q):
    h=m+1;s=q-1;A=q*q*(h*h-1)
    lo=2/(2*s+A+sqrt(A*(A+4*s)));hi=1/s
    for _ in range(90):
        b=(lo+hi)/2
        T=s*b
        if T>=1: hi=b;continue
        vc=acos(T); y=h*q*b/sqrt(1-T*T)
        J=vc-q*atan2(b*sin(vc),1+b*cos(vc))-q*(h*atan(y)-atan(y/h))
        if J>0:lo=b
        else:hi=b
    b=(lo+hi)/2
    K=h*h*q*q-(q-1)**2
    c=sqrt(1+K*b*b)
    return b,c,A*b,A*K*b*b/(c+1)

if __name__=="__main__":
    n=0
    for h in range(2,11):
        for q in range(2,15,2):
            for i in range(1,17):
                ident(h,q,F(i,17));n+=1
    print("PASS exact polynomial coefficient and envelope identities:",n,flush=True)
    for q,g in [(2,1),(2,2),(4,1),(6,3),(20,1),(100,1),(100,5),(1000,1)]:
        m=g*(q-1)
        b,c,ab,ac=maximum(m,q)
        print(f"illustrative e=({m},{g*q}): b*={b:.14g}, c*={c:.14g}, A b*={ab:.12g}, A(c*-1)={ac:.12g}")
    print("limits:",pi/2,pi*pi/8)
