#!/usr/bin/env python3
"""Exact scalar localization and uniqueness for finite-k Lee--Noel thresholds.
The normalized outer margins are verified separately against the frozen flag data.
All interval assertions use rational arithmetic; printed decimals are diagnostics.
"""
from fractions import Fraction as Q
from math import isqrt
from threshold_offset_agent44 import I, caps, red, log, R0, R1, pow_enclosure

K=10**10
ETA=Q(1,K)
QMIN=Q('.43255'); QMAX=Q('.4336')
QL=Q('.4335911'); QH=Q('.4335964')
AC=Q('.433767141997'); HA=Q('.000040'); WC=Q('.234482811501'); HW=Q('.000010')
AL=AC-HA; AH=AC+HA
RMIN=R0-100*ETA
RMAX=R1

def show(s,x):
    if isinstance(x,I): x=x.show()
    else: x=float(x)
    print(s,x)

def sqrt_interval(x,scale=10**40):
    a=isqrt(x.numerator*scale*scale//x.denominator)
    return I(Q(a,scale),Q(a+1,scale))

def S(x,r):
    return 1/pow_enclosure(x,r,1)+1/pow_enclosure(x,r,-1)

def rho(x):
    y=1-3*x
    return Q(4,9)*(1+9*x-y*sqrt_interval(y))

def G(q): return 1-3*q+3*q*q

def w(q,a):return (1-q-2*a*(1-a))/((1-a)**2)

def check_localization():
    assert RMIN>Q('1.9651934')
    x0=Q('.12'); x1=1-2*QMAX; x2=1-2*QMIN
    assert S(x0,Q('1.97')).h<2+6*x0*x0
    assert RMAX*K/(K-1)<Q('1.97')
    # Fisher/Razborov bound excludes x>=x2 by monotonicity on [0,.2].
    hi=(rho(x2)*pow_enclosure(x2,RMIN,1)).l-(1+ETA)
    assert hi>0; show('upper x exclusion margin',hi)
    # Goodman requires (1+1/k) S_r(x)>=2+6x^2. For x in [.12,x1],
    # use a uniform strict quadratic deficit at x1, and bound S by 3.
    sx1=S(x1,RMAX).h
    c=(2+6*x1*x1-sx1)/(x1*x1)
    assert c>0 and sx1<3 and c*x0*x0>3*ETA
    show('lower x exclusion margin',c*x0*x0-3*ETA)
    # (1+1/k)U(q,r) <= U(q,R0)+2/k follows from U<=1/8,
    # log(2(1-q))<.13, and exp(13/k)<=1+14/k.
    assert log(2*(1-QMIN)).h<Q('.13')
    assert ETA< Q(1,1000)
    assert 13/(1-13*ETA)<14 and 1+14+14*ETA<16
    _,cb=caps(QMIN,R1); assert cb.h<Q('.17')
    # A<=U(q,R0)+2/k and A>=G(q)-C(q,R1)-.17/k. Match A at
    # unique a in (AL,AH), A0 decreasing in a.
    ua,_=caps(QH,R0)
    up=red(AL,QH)-ua.h-2*ETA
    assert up>0; show('red upper match margin',up)
    assert 6*QL-3+3*AH>0
    _,ca=caps(QL,R1)
    low=G(QL)-ca.h-Q('.17')*ETA-red(AH,QL)
    assert low>0; show('red lower match margin',low)
    assert AL>QH and AL>Q(1,3)
    assert 3*(1-QL-4*AH+6*AH*AH)<0
    assert WC-HW<w(QH,AL)<w(QL,AH)<WC+HW
    show('w margin',min(w(QH,AL)-(WC-HW),(WC+HW)-w(QL,AH)))

def geometry(q,a,r):
    b=1-a; e=a-q
    A=3*a*(1-q-2*a*b)
    Aq=-3*a; Aa=3*(1-q-4*a+6*a.square()); Aqq=I(0); Aqa=I(-3); Aaa=3*(-4+12*a)
    V=a*e.square()/b
    Vq=-2*a*e/b; Va=e.square()/b.square()+2*a*e/b
    Vqq=2*a/b; Vqa=-2*e/b.square()-2*a/b
    Vaa=2*e.square()/(b.square()*b)+4*e/b.square()+2*a/b
    B=1-3*q+3*q.square()+3*V-A
    Bq=6*q-3+3*Vq-Aq; Ba=3*Va-Aa
    Bqq=6+3*Vqq-Aqq; Bqa=3*Vqa-Aqa; Baa=3*Vaa-Aaa
    # Coordinates are q,a,r.
    df=[Aq/A-r/(1-q), Aa/A, log(2*(1-q))]
    dg=[Bq/B+r/q, Ba/B, log(2*q)]
    hf=[[Aqq/A-(Aq/A).square()-r/(1-q).square(),Aqa/A-Aq*Aa/A.square(),-1/(1-q)],
        [Aqa/A-Aq*Aa/A.square(),Aaa/A-(Aa/A).square(),I(0)],
        [-1/(1-q),I(0),I(0)]]
    hg=[[Bqq/B-(Bq/B).square()-r/q.square(),Bqa/B-Bq*Ba/B.square(),1/q],
        [Bqa/B-Bq*Ba/B.square(),Baa/B-(Ba/B).square(),I(0)],
        [1/q,I(0),I(0)]]
    alpha=-df[1]; beta=dg[1]
    t=beta/(alpha+beta)
    da=[-x for x in hf[1]]; db=hg[1]
    dt=[(alpha*db[j]-beta*da[j])/(alpha+beta).square() for j in range(3)]
    return A,B,df,dg,hf,hg,alpha,beta,t,da,db,dt

def jac(q,a,r,eta):
    A,B,df,dg,hf,hg,alpha,beta,t,da,db,dt=geometry(q,a,r)
    assert A.l>0 and B.l>0 and alpha.l>0 and beta.l>0 and 0<t.l<=t.h<Q(1,2)
    J=[[df[j]-eta*dt[j]/t for j in range(3)],
       [dg[j]+eta*dt[j]/(1-t) for j in range(3)],
       [db[j]*df[0]+beta*hf[0][j]+da[j]*dg[0]+alpha*hg[0][j] for j in range(3)]]
    return [[x.round() for x in row] for row in J]

def inverse(M):
    n=len(M); T=[list(r)+[Q(i==j) for j in range(n)] for i,r in enumerate(M)]
    for i in range(n):
        k=next(k for k in range(i,n) if T[k][i]); T[i],T[k]=T[k],T[i]
        v=T[i][i]; T[i]=[x/v for x in T[i]]
        for k in range(n):
            if k!=i:
                v=T[k][i]; T[k]=[x-v*y for x,y in zip(T[k],T[i])]
    return [r[n:] for r in T]

def norm(x):return max(abs(x.l),abs(x.h))

def check_uniqueness():
    box=[I(QL,QH),I(AL,AH),I(RMIN,RMAX)]
    center=[I((b.l+b.h)/2) for b in box]
    J0=jac(*center,I(0)); M=inverse([[(x.l+x.h)/2 for x in row] for row in J0])
    J=jac(*box,I(0,ETA))
    MJ=[[sum(M[i][k]*J[k][j] for k in range(3))-int(i==j) for j in range(3)] for i in range(3)]
    bound=max(sum(norm(x) for x in row) for row in MJ)
    show('preconditioned Jacobian norm bound',bound)
    assert bound<Q('.480')
    return M,bound

if __name__=='__main__':
    check_localization()
    check_uniqueness()
    print('EXACT SCALAR LOCALIZATION AND UNIQUENESS PASS')
