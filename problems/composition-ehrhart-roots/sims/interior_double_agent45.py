"""Exact scalar/finite certificates for one interior double composition.
All arithmetic Fraction/integer; analytic bounds are proved in the manuscript.
"""
from fractions import Fraction as Q
from math import prod, factorial
PIHI=Q(22,7); PILO=Q(25,8)
Q0=14; P0=20; M=1000; D=Q(1,M)

def r(x):
    assert x>0
    a=1+1/x
    return min(a,1/(1-1/(6*x))) if x>Q(1,6) else a

def pref(p,q):
    N=p+q+1
    return Q(8,1)/PILO*Q(N,p*q)/(1-Q(1,6*N))

def common(p,q,l,h):
    assert 0<l<h<1
    uv=Q(1,4) if l<=Q(1,2)<=h else max(l*(1-l),h*(1-h))
    return pref(p,q)*uv*r(p*l)*r(p*(1-h))*r(q*l)*r(q*(1-h))

def endpoint_factor(p,q):
    return pref(p,q)*(1+1/(p*(1-D)))*(1+1/(q*(1-D)))*(D+Q(1,p))*(D+Q(1,q))

def pstrip(p):
    q=Q0; worst=Q(0);count=0
    K=endpoint_factor(p,q)
    low=K*D**3*(PIHI*p/(1-p*D))**2
    high=K*D*(1+Q(p-1,q+1))**2*(PIHI*p/(p*(1-D)-1))**2
    assert low<1 and high<1,(p,'endpoints',low,high)
    worst=max(low,high);count+=2
    for i in range(1,M-1):
        l=Q(i,M);h=Q(i+1,M)
        H=h+max(p*h-1,Q(0))/(q+1)
        d=Q(0) if p*l<=1<=p*h else min(abs(p*l-1),abs(p*h-1))
        t=PIHI**2
        if d:t=min(t,1/d**2,(PIHI*p*min(h,1-l)/d)**2)
        A=common(p,q,l,h)*H**2*t
        assert isinstance(A,Q)
        assert A<1,(p,i,A)
        worst=max(worst,A);count+=1
    return worst,count

def qstrip(q):
    p=P0; K=endpoint_factor(p,q);A=Q(1,q+1)+Q(2,p); B=(1+Q(2*(q+1),p))/(q+1)
    low=K*D*(PIHI*q)**2*max(B**2,PIHI**2*A**2)
    high=K*D*(PIHI*q)**2*B**2
    assert low<1 and high<1,(q,'endpoints',low,high)
    worst=max(low,high);count=2
    for i in range(1,M-1):
        l=Q(i,M);h=Q(i+1,M);T=common(p,q,l,h)*min(1,(PIHI*q*min(h,1-l))**2)
        C=T*B**2
        assert C<1,(q,i,'large pv',C)
        worst=max(worst,C);count+=1
        if l<Q(2,p):
            C=T*(Q(1,q+1)+min(h,Q(2,p)))**2*PIHI**2
            assert C<1,(q,i,'small pv',C)
            worst=max(worst,C);count+=1
    return worst,count

def F(j,u):
    return u*prod((j+1)*u-i for i in range(1,j))/factorial(j) if j else Q(1)

def finite():
    samples=pairs=0
    for p in range(2,P0):
        for q in range(2,Q0):
            pairs+=1;N=p+q+1;n=N-1
            for k in range(N-1):
                u=Q(2*k+1,2*N)
                base=F(n,u)
                correction=F(p-1,u)*u*(u-1)*prod(q*u-i for i in range(1,q))/((q+1)*factorial(q-1))
                assert base*(base+correction)>0,(p,q,k)
                samples+=1
    return pairs,samples

if __name__=='__main__':
    assert 17**2*29**3<196**3
    assert Q(15,4)*PIHI*Q(73,864)<1
    assert Q(75,768)*PIHI**2<1
    a=b=Q(0);n=0
    for p in range(3,Q0):
        w,c=pstrip(p);a=max(a,w);n+=c
    print('p-strip',n,'squared upper <=',Q((a*1000).__ceil__(),1000),flush=True)
    n=0
    for q in range(2,Q0):
        w,c=qstrip(q);b=max(b,w);n+=c
    print('q-strip',n,'squared upper <=',Q((b*1000).__ceil__(),1000),flush=True)
    print('finite',finite(),'PASS')
