#!/usr/bin/env python3
"""Exact rational certificate for rho(theta)=1-(13/40)cos(2theta).
Fourier indices (i,j) mean exp(i_complex*(2*i*theta+j*(phi-theta))).
All certification uses exact integer and rational arithmetic.
"""
from fractions import Fraction as F
from math import comb, lcm
from collections import defaultdict

N=56
M=12
QTRIAL=10**14
# Fourier coefficients g_l of trial probability dnu=g dtheta/(2pi),
# positive l only, symmetric negative l, g_0=1.
TRIAL=[15727103912406,810142162526,22035887932,-1403183109,-349437479,-47459864,-5616400,-640633,-73275,-8556,-1027,-127]

def mul(a,b):
    z=defaultdict(int)
    for (i,j),v in a.items():
        for (k,l),w in b.items():
            z[i+k,j+l]+=v*w
    return {k:v for k,v in z.items() if v}

def add_scaled(a,b,k):
    for p,v in b.items():
        a[p]+=k*v

def sympoly(c0, terms):
    d={(0,0):c0} if c0 else {}
    for (i,j),k in terms.items():
        d[i,j]=d[-i,-j]=k
    return d

def oddpoly(terms):
    d={}
    for (i,j),k in terms.items():
        d[i,j]=k; d[-i,-j]=-k
    return d

def build():
    A=sympoly(480,{(1,1):-52,(1,0):-13,(1,2):-13})
    Bi=oddpoly({(1,1):26,(1,0):-13,(1,2):-13})
    C=sympoly(480,{(1,1):-52,(1,2):-26})
    rho=sympoly(80,{(1,0):-13})
    # W=(A*A-Bi*Bi)/480^2 because B=i_complex*Bi/480.
    W=defaultdict(int,mul(A,A));add_scaled(W,mul(Bi,Bi),-1)
    D=576*441
    V=defaultdict(int,{(0,0):D});add_scaled(V,W,-1)
    V={k:v for k,v in V.items() if v}
    print('V terms',len(V),flush=True)
    # v=V/D=1-W/(21/20)^2. Common denominator Q=(4D)^N.
    Q=(4*D)**N
    sa=defaultdict(int);sb=defaultdict(int);power={(0,0):1}
    for n in range(N+1):
        scale=comb(2*n,n)*(4*D)**(N-n)
        add_scaled(sa,power,scale)
        add_scaled(sb,power,scale*(2*n+1))
        if n<N: power=mul(power,V)
        if n%8==0:print('series',n,len(power),flush=True)
    # sa/Q approximates (1-v)^(-1/2), sb/Q approximates (1-v)^(-3/2).
    # S1 numerator for C/sqrt(W), S2 for C^2/(2 W^(3/2)).
    s1=mul(sa,C);s2=mul(sb,mul(C,C))
    k1=F(20,21*480);k2=F(20**3,2*21**3*480**2)
    # P = |sin(v/2)| * ( S1/2 - rho*S2/2 ),
    # where S1=k1*s1/Q, S2=k2*s2/Q.
    p1=k1/2;p2=k2/160
    pd=lcm(p1.denominator,p2.denominator)
    P=defaultdict(int)
    add_scaled(P,s1,int(pd*p1));add_scaled(P,mul(s2,rho),-int(pd*p2))
    P={k:v for k,v in P.items() if v}
    print('P terms',len(P),'max indices',max(abs(i) for i,j in P),max(abs(j) for i,j in P),flush=True)
    # Integral over phi against Haar: |sin(v/2)| Fourier coefficient
    # 2/[pi*(1-4k^2)]. Output density is multiplied by 2*pi.
    jmax=max(abs(j) for i,j in P)+2*M
    L=lcm(*(abs(1-4*k*k) for k in range(jmax+1)))
    weights={k:L//(1-4*k*k) for k in range(-jmax,jmax+1)}
    den=Q*pd*L
    cols={}
    for l in range(-M,M+1):
        col=defaultdict(int)
        for (i,j),p in P.items():col[i+l]+=4*p*weights[j+2*l]
        cols[l]=dict(col)
    return s1,s2,k1,k2,Q,cols,den

def run():
    s1,s2,k1,k2,Q,cols,den=build()
    assert len(TRIAL)==M
    G={0:QTRIAL}
    for l,g in enumerate(TRIAL,1):G[l]=G[-l]=g
    assert 2*sum(abs(g) for g in TRIAL)<QTRIAL # g(theta)>0, Haar mean=1.
    # Exact residual bound: l1 norm of output Fourier coefficient errors.
    out=defaultdict(int)
    for l,col in cols.items():
        for i,p in col.items():out[i]+=p*G[l]
    for i,g in G.items():out[i]-=g*den
    resid=F(sum(abs(x) for x in out.values()),den*QTRIAL)
    q=F(3,5)
    ta=q**(N+1)/(1-q)
    tb=q**(N+1)*(F(2*N+3)/(1-q)+2*q/(1-q)**2)
    residual=resid+8*(ta+tb)
    # Coarse Dobrushin constant: P>= ((1-3delta)/(1+delta))*P0,
    # P0 columns overlap at least pi/12>1/4.
    delta=F(13,40)
    inv=4*(1+delta)/(1-3*delta)
    tv_error=inv*residual
    assert resid<F(1,10**12)
    assert 8*(ta+tb)<F(54,10**11)
    assert residual<F(541,10**12)
    assert tv_error<F(115,10**9)
    print('PASS: residual < 541/10^12; TV error < 115/10^9',flush=True)
    # For m=0.517925, show integral(D a^2 - m D a)dnu > 0.
    # At theta=0 sum i first, then integrate j+2l. Multiply by pi.
    m=F(20717,40000) # 0.517925
    def integ(poly):
        v=defaultdict(int)
        for (i,j),x in poly.items():v[j]+=x
        z=F(0)
        for l,g in G.items():
            # Rational denominator per mode; no transcendental constants.
            z+=g*sum((F(2*x,1-4*(j+2*l)**2) for j,x in v.items()),F(0))
        return z/(Q*QTRIAL)
    lower=k2*integ(s2)-m*k1*integ(s1)
    # pi * error from tails: C<4/3, prefactors <=1, m<1,
    # so |D a^2 - m D a| tail <= ta*4/3+tb*8/9<2(ta+tb).
    # pi<4.  Also D<=pi<4, a<=1/(2r)<1, m<1,
    # gives |D*a*(a-m)|<=4; pi times TV error <=16 tv_error.
    certified=lower-8*(ta+tb)-16*tv_error
    assert lower>F(45,10**7)
    assert certified>F(26,10**7)
    print('PASS: pi times true obstruction > 26/10^7; ratio > 20717/40000',flush=True)

if __name__=='__main__':run()
