#!/usr/bin/env python3
"""Exact scalar/series diagnostics for multi-moving-near-r-agent26.md.
Depends only on the adjacent stdlib checker; no numeric root fitting.
The unbounded asymptotic and rational-grid arguments are written proofs.
"""
from fractions import Fraction as Q
from math import comb, factorial
from random import Random
from check_weighted_near_r_agent26 import (
    ORDER, const, add, sub, scale, mul, div, shift, log, weight,
    normalized_taylor, beta_series, ratio, poly_mul,
)


def exp_series(a):
    assert a[0] == 0
    z=const(1);t=const(1)
    for k in range(1,ORDER+1):
        t=scale(mul(t,a),Q(1,k));z=add(z,t)
    return z


def derivs(poly,y):
    t=normalized_taylor(poly,y)
    a=(t+[Q(0)]*(ORDER+1))[:ORDER+1]
    L=log(a)
    return L[1],2*L[2],6*L[3]


def center(p,e,ell):
    b=p+1;s=(-1)**(p+2);kap=1+s*Q(1,p)**b
    jbar=e+Q(s*b,p**b+s)
    K=Q(2*p,b)*ell[0];H=e+p-1+K
    J=-K/b-Q(4*p*(p*p-1),b**4)*ell[1]+Q(4*p*p,b**4)*ell[2]
    g1=-K/p-Q(e*(p+2),p*b)+Q(4*p,b**3)*ell[1]-Q(2*p*p+2*p-1,p*b)+J/H
    q=lambda j:Q(j,p)*(Q(b*(j+1),2)-(e+2*p+1)-K)
    f1=(q(e)+s*Q(1,p)**b*q(e+b))/kap
    return K,H,J,g1,f1,g1-f1,jbar


def moving(p,l,m,H,J,jbar):
    b=p+1
    D=b*m*l
    q1=Q(b*m*l,p)*(l-jbar+Q(2,b))
    q2=-Q(b*m*l*l,p)
    j1=-Q(b*m*l*l*(b*l-p+1),2*p)
    j2=Q(b*m*l*l*(3*b*l-p+1),2*p)
    j3=-Q(b*b*m*l**3,p)
    A=q1+j1/H+D*J/H**2
    V=q2+j2/H+D*j1/H**2+D*D*J/H**3
    U=Q(b*l,p)*(l-jbar+Q(2,b)-Q(l*(b*l-p+1),2)/H+p*J/H**2)
    assert A==m*U
    assert j3-D*q2==Q(b*b*m*(m-1)*l**3,p)
    return D,q1,q2,j1,j2,j3,A,V


def exact_variable(p,e,l,m,base_ell):
    """Independent normalized raw Taylor derivative ratios of F_l(z)."""
    b=p+1;z=shift(const(1));oneplus=add(const(1),z)
    R=[]
    for k in range(1,4):
        falling=0 if k>l else factorial(l)//factorial(l-k)
        num=add(const(Q(b,2*p)**k),scale(z,Q(-b,2)**k))
        R.append(scale(div(num,oneplus),falling))
    l1=R[0];l2=sub(R[1],mul(l1,l1));l3=add(sub(R[2],scale(mul(l1,R[1]),3)),scale(mul(mul(l1,l1),l1),2))
    E=[add(const(old),scale(new,m)) for old,new in zip(base_ell,[l1,l2,l3])]
    K=scale(E[0],Q(2*p,b));H=add(const(e+p-1),K)
    J=add(add(scale(K,Q(-1,b)),scale(E[1],-Q(4*p*(p*p-1),b**4))),scale(E[2],Q(4*p*p,b**4)))
    c0=center(p,e,[a[0] for a in E]);jbar=c0[-1]
    # only differences in c matter: the omitted R_p(e) is independent of z
    C=add(add(scale(K,(jbar-1)/p),scale(E[1],Q(4*p,b**3))),div(J,H))
    D,q1,q2,j1,j2,j3,A,V=moving(p,l,m,H[0],J[0],jbar)
    w=div(z,oneplus);w2=mul(w,w);w3=mul(w2,w)
    C2=add(add(scale(w,q1),scale(w2,q2)),div(add(add(add(const(J[0]),scale(w,j1)),scale(w2,j2)),scale(w3,j3)),sub(const(H[0]),scale(w,D))))
    C2=sub(C2,const(J[0]/H[0]))
    assert sub(C,const(C[0]))==C2
    assert C[1]==A and C[2]==V-A
    return len(C)-1


def beta_check(p,e,poly):
    b=p+1;s=(-1)**(p+2);a=e+2*p;kap=1+s*Q(1,p)**b;y=Q(p-1,b)
    t=normalized_taylor(poly,y);P0=beta_series(p,a,0,t)
    R={j:ratio(p,a,j,t,P0) for j in {1,2,e,e+b}}
    B=sub(const(1),add(scale(R[1],Q(p-1,p)),scale(R[2],Q(1,p))))
    g1=B[2]/B[1];f1=(R[e][1]+s*Q(1,p)**b*R[e+b][1])/kap
    K,H,J,G,F,C,jbar=center(p,e,derivs(poly,y))
    assert B[1]==Q(b,p*p)*H and G==g1 and F==f1 and C==g1-f1


def geometry(p,e,l,m,k):
    b=p+1;sig=(-1)**(l+1);s0=(-1)**(p+2);kap=1+s0*Q(1,p)**b
    beta=Q(b*b,p*p)/kap;z=sig*Q(p)**(-l);w=z/(1+z)
    P=(k+1)*l-e;delta=e-k*l
    lead=-beta*m*l*sum(((-1)**(j-1)*sig**j*Q(p)**(e-j*l) for j in range(1,k+1)),Q(0))
    rem=beta*(-1 if P%2 else 1)*m*l*Q(p)**(-P)/(1+z)
    assert -beta*m*l*p**e*w==lead+rem
    assert rem==beta*(-1)**(k+1)*sig**k*m*l*Q(p)**delta*w


def poly_add(a,b):
    n=max(len(a),len(b));z=[0]*n
    for i,x in enumerate(a):z[i]+=x
    for i,x in enumerate(b):z[i]+=x
    while len(z)>1 and z[-1]==0:z.pop()
    return z


def poly_scale(a,c):return [c*x for x in a]


def poly_eval(a,x):
    z=0
    for c in reversed(a):z=z*x+c
    return z


def polynomial_certificate():
    E=[33,-4,13,2];F=poly_mul(poly_mul([-3,1],[1,1]),[5,3]);b=[1,1]
    P=[1341,-4935,3489,273,-361,83,171,3]
    left=poly_add(poly_add(poly_mul(poly_mul([-3,1],[-3,1]),poly_mul(F,F)),poly_scale(poly_mul(poly_mul(b,b),poly_mul(F,E)),-2)),poly_scale(poly_mul(b,poly_mul(E,E)),-4))
    assert left==poly_scale(poly_mul(b,P),-1)
    for pol,target in [(E,[93,72,25,2]),(P,[15819,41561,46159,29745,11569,2387,213,3])]:
        shifted=[sum(c*comb(i,j)*2**(i-j) for i,c in enumerate(pol) if i>=j) for j in range(len(pol))]
        assert shifted==target and all(x>0 for x in shifted)


def limit_equations(p,u):
    b=p+1;d=Q(p-3,2*p);v=Q(2*(p-1),p);c0=Q(p-1,2);D=-d*u-Q(b,2)
    z=shift(const(1));xi=div(scale(z,u),add(const(1),scale(z,D)))
    A=exp_series(scale(xi,d));B=exp_series(scale(xi,v))
    P=sub(add(mul(add(const(1),scale(z,D)),add(A,mul(z,B))),scale(mul(z,A),c0)),const(1))
    Q2=d*d*u*u/2+(v+(c0-1)*d)*u-(c0+1)
    Q3=Q(2,3)*d**3*u*u+((4*c0+1)*d*d+v*v)*u/2+c0*(c0+1)*d
    assert P[:2]==[0,0] and P[2]==Q2 and P[3]==u*Q3
    E=Q(2*p**3+13*p*p-4*p+33,24*p*p);F=Q((p-3)*b*(3*p+5),24*p)
    assert Q3-Q(4,3)*d*Q2==E*u+F
    assert E>0
    poly=3*p**7+171*p**6+83*p**5-361*p**4+273*p**3+3489*p*p-4935*p+1341
    assert d*d*F*F/2-(v+(c0-1)*d)*F*E-(c0+1)*E*E==-Q(b*poly,4608*p**4)


def psi_identities(c0,c1,c2,h20,h21,h30,theta,lam):
    z=shift(const(1));b0=c0-theta*lam;x=div(z,add(const(lam),scale(z,b0)))
    c=add(add(const(c0),scale(z,c1)),scale(mul(z,z),c2));h2=add(const(h20),scale(z,h21))
    F=add(add(add(const(1),mul(c,x)),mul(h2,mul(x,x))),scale(mul(mul(x,x),x),h30))
    psi=sub(add(const(1),scale(z,b0/lam)),mul(sub(const(1),scale(div(z,add(const(1),z)),theta)),F))
    D2=h20-c0*c0;D3=h30-c0**3
    assert psi[:2]==[0,0]
    assert -lam**2*psi[2]==D2+c1*lam+theta*lam**2
    assert -lam**3*psi[3]==(-2*D2*c0+D2*lam*theta+D3-c0*c1*lam+c0*lam**2*theta+c2*lam**2+h21*lam-lam**3*theta)
    if D2==-c1*lam-theta*lam**2:
        assert -lam**3*psi[3]==D3+c0*c1*lam+3*c0*theta*lam**2-c1*theta*lam**2+c2*lam**2+h21*lam-theta**2*lam**3-theta*lam**3


def main():
    rng=Random(26120702);nb=ns=ng=nl=np=0
    for p in range(2,13):
        y=Q(p-1,p+1)
        for _ in range(20):
            e=2*rng.randint(1,16);tail=[rng.randint(2,13) for _ in range(rng.randint(0,4))];l=rng.randint(2,17);m=rng.randint(1,4)
            base=weight(tail);shadow=poly_mul(base,[comb(m*l,k) for k in range(m*l+1)])
            physical=weight(tail+[l]*m)
            beta_check(p,e,shadow);beta_check(p,e,physical);nb+=2
            S=center(p,e,derivs(shadow,y));T=center(p,e,derivs(physical,y));D,q1,q2,j1,j2,j3,A,V=moving(p,l,m,S[1],S[2],S[-1])
            z=(-1)**(l+1)*Q(p)**(-l);w=z/(1+z)
            assert T[0]-S[0]==-D*w
            assert T[2]-S[2]==j1*w+j2*w*w+j3*w**3
            assert T[-2]-S[-2]==q1*w+q2*w*w+(S[2]+j1*w+j2*w*w+j3*w**3)/(S[1]-D*w)-S[2]/S[1]
            ns+=exact_variable(p,e,l,m,derivs(base,y))
            for k in {0,e//l,max(1,e//l+1),rng.randint(0,8)}:geometry(p,e,l,m,k);ng+=1
    polynomial_certificate()
    for p in range(2,150):
        for u in [Q(-11,7),Q(-1,5),Q(1,3),Q(4,7),Q(3),Q(20,3)]:limit_equations(p,u);nl+=1
    for _ in range(400):
        vals=[Q(rng.randint(-20,20),rng.randint(1,10)) for _ in range(7)];c0,c1,c2,h20,h21,h30,theta=vals
        lam=Q(rng.choice([x for x in range(-20,21) if x]),rng.randint(1,10))
        psi_identities(c0,c1,c2,h20,h21,h30,theta,lam)
        psi_identities(c0,c1,c2,c0*c0-c1*lam-theta*lam*lam,h21,h30,theta,lam);np+=2
    print(f'PASS {nb} compact-center beta comparisons; {ns} variable-shadow coefficient identities; {ng} exact geometric remainders; {nl} limiting equations; {np} Psi coefficient identities; exact polynomial positivity certificate')
if __name__=='__main__':main()
