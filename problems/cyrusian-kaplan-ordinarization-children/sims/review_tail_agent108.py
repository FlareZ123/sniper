"""Independent exact regression of A129/A85/A105 deterministic identities.

Finite padded arrays, not probabilistic proof. Enumerate the original child
predicate directly and compare its four-way decomposition and moving-window
coefficients. Separately certify a tighter restricted-rate bracket using
a priori convexity and exact rational interval arithmetic.
"""
from itertools import product
from random import Random
from fractions import Fraction as Q
from math import exp, log, sqrt, factorial
from pathlib import Path
import subprocess

ROOT=Path(__file__).resolve().parents[3]
P="problems/cyrusian-kaplan-ordinarization-children/"
PINS={
    "results/limiting-degree-law-agent129.md":"a3a36007ee406dbe49cdca5445590f6c36bc0b6d",
    "im-results/negative-run-exact-rate-critic.md":"6c99379a1fc1a3fe6ec1a5dd0d374a4fabb71f63",
    "im-results/marked-mixture-positive-tail-agent85.md":"6b3c89203d3bdc98faeab1703ae2e6688a7f708e",
    "im-results/full-exact-tail-agent85.md":"31a1005e305529f18a2af98aeb1b667379086401",
    "im-results/constant-factor-tail-agent85.md":"2dbcd29dd88b6455d6302975718f2c488ef88900",
    "im-results/exact-tail-prefactor-agent85.md":"4aeb3272b37bdb9841d6f39b0faec273e3dcafee",
    "im-results/local-mass-gaussian-boundary-agent105.md":"e776ec04fc0dd34be3ff83be79e439353d6e74ef",
    "sims/OrdinarizationTail105.lean.gz":"a3dec3dfc6f979bdafbf076eeaa8d1d88cf90197",
    "sims/restricted_rate_certificate_agent103.py":"185bd9ae0cb1c66ee4339b071e74c94bfeb20a9d",
}
for path,sha in PINS.items():
    assert subprocess.check_output(["git","hash-object",P+path],cwd=ROOT,text=True).strip()==sha

def direct(l,xb,vb):
    n=max(len(xb),len(vb))
    X=lambda i: 1 if i==0 or i>len(xb) else xb[i-1]
    V=lambda j: 1 if j==0 or j>len(vb) else vb[j-1]
    def Y(j):
        if j>=-l: return 1
        return 1-V(-l-1-j)
    pairs=set()
    for d in range(1,l+n+2):
        if not Y(-2*d) or any(X(i) and not Y(i-d) for i in range(d+1)): continue
        for e in range(-l,n+1):
            if e>=0 and any(X(i) and X(e-i) for i in range(e+1)):continue
            if e==-2*d or (e+d>=0 and X(e+d)):continue
            pairs.add((d,e))
    return pairs

def pieces(l,xb,vb,H=None):
    n=max(len(xb),len(vb))
    X=lambda i: 1 if i==0 or i>len(xb) else xb[i-1]
    V=lambda j: 1 if j==0 or j>len(vb) else vb[j-1]
    Qb=lambda i: 1-X(i)
    B=lambda d: 1 if 2*d<=l else (0 if 2*d==l+1 else 1-V(2*d-l-1))
    J=lambda h: 1-V(l+1+2*h)
    cut=n if H is None else min(n,H)
    M=[e for e in range(1,cut+1) if not any(X(i)*X(e-i) for i in range(e+1))]
    N=[h for h in range(1,cut+1) if not any(X(i)*V(h-i) for i in range(h+1))]
    T=sum(B(d)*(l-d-int(2*d<=l)+sum(Qb(i) for i in range(1,d))) for d in range(1,l+1))
    pos=sum(B(d)*Qb(e+d) for e in M for d in range(1,l+1))
    esc=sum(J(h)*Qb(i) for h in N for i in range(h+1,h+l+1))
    mix=sum(J(h)*Qb(e+l+1+h) for e in M for h in N)
    return (T,pos,esc,mix),M,N,B,J

def check(l,xb,vb):
    pairs=direct(l,xb,vb)
    vals,M,N,B,J=pieces(l,xb,vb)
    classes=[0,0,0,0]
    for d,e in pairs:
        classes[2*int(d>l)+int(e>0)]+=1
    assert tuple(classes)==vals,(l,xb,vb,classes,vals)
    k=len(M)+len(N)
    q=lambda i: 1-xb[i-1] if 1<=i<=len(xb) else 0
    w=max((sum(q(i) for i in range(r+1,r+l+1)) for r in M+N),default=0)
    D=sum(vals)
    assert 4*D<=(2*l+k)**2
    assert 4*D<=4*vals[0]+4*k*w+k*k
    return tuple(classes)

total=[0,0,0,0]
count=0
for l in range(6):
    for bits in product((0,1),repeat=10):
        vals=check(l,bits[:5],bits[5:])
        total=[a+b for a,b in zip(total,vals)]
        count+=1
rng=Random(1085648)
for _ in range(512):
    l=rng.randrange(0,20)
    n=rng.randrange(8,28)
    xb=tuple(rng.randrange(2) for _ in range(n))
    vb=tuple(rng.randrange(2) for _ in range(n))
    vals=check(l,xb,vb)
    total=[a+b for a,b in zip(total,vals)]
    count+=1
assert all(total),total
print("FOUR-WAY PASS",count,"patterns; totals",total)

# Compare the actual discrete coefficient by toggling a free Q_i beyond h.
# No missing set up to j<=h is changed by this toggle.
coefs=0
for l in (8,9,16,17,31,32,63,64):
    h=l//8
    for _ in range(24):
        n=l+1+2*h
        xb=[rng.randrange(2) for _ in range(n)]
        vb=[rng.randrange(2) for _ in range(n)]
        for j in (0,h//2,h):
            vals,M,N,B,J=pieces(l,xb,vb,j)
            k=len(M)+len(N)
            block=[]
            for i in range(h+1,n+1):
                def C(i):
                    return sum(B(d) for d in range(i+1,l+1))
                coef=C(i)+sum(B(i-e) for e in M if 1<=i-e<=l)+sum(J(r) for r in N if r<i<=r+l)+sum(J(r) for e in M for r in N if i==e+l+1+r)
                assert 0<=coef<=l+k+min(len(M),len(N))<=4*l
                x0=xb.copy();x0[i-1]=1
                x1=xb.copy();x1[i-1]=0
                assert sum(pieces(l,x1,vb,j)[0])-sum(pieces(l,x0,vb,j)[0])==coef
                if i<=l//2:
                    assert coef==C(i)+len(M)+sum(J(r) for r in N)
                    block.append(coef)
                coefs+=1
            assert len(block)>=3*l/8-1 and all(a-b==1 for a,b in zip(block,block[1:]))
print("MOVING-CUTOFF COEFFICIENT PASS",coefs)

# Independent exact numerical slack in the full-tail proof.
p0,p1=Q(618,1000),Q(6181,10000)
a0,a1,lam=Q(480,1000),Q(482,1000),Q(410,1000)
assert p0*p0+p0<1<p1*p1+p1
w=(1-p1)/(1+p1)
assert 2*(w+w**3/3)>a0
assert p0*sum(a1**j/Q(factorial(j)) for j in range(5))>1
assert a1/(2*((1+6*p0)/8))<lam
E=sum(lam**j/Q(factorial(j)) for j in range(5))+lam**5/Q(factorial(5))/(1-lam/6)
assert E<Q(151,100)
u,v=Q(483,1000),Q(710,1000)
assert p1*E/(1+p1*E)<u and E/(p0+E)<v
F0=Q(1,2)-(1-u)/8+v*(Q(1,2)-3*(1-u)/8)
assert F0==Q(522179,800000)
c0,g0=Q(251,1000),Q(229,1000)
assert Q(619,1000)**2*F0/4<c0*c0 and a0-c0==g0
for uu,vv,z,theta in ((1-p0,p1,Q(3,2),Q(2,5)),(u,v,Q(11,8),Q(315,1000))):
    assert uu<=vv and vv*z<1 and uu*z*(1-uu+uu*z)*(1-vv+vv*z)<1
    assert 2*(z-1)/(z+1)>=theta
assert lam*(u-Q(1,4))-g0<0
assert c0+lam/4+(lam*(u-Q(1,4))-g0)/3==Q(30901,100000)
assert Q(315,1000)-Q(30901,100000)==Q(599,100000)
assert Q(3,128)*lam**2<Q(4,1000)
print("RATIONAL SLACK PASS")

# Sharper rigorous bracket, independent trial profiles generated by a numerical
# fixed-point heuristic. The heuristic is not trusted: all final comparisons
# use rational residual bounds and certified logarithm enclosures.
N=256
p=(sqrt(5)-1)/2
q=1-p
lf=0.39245438
U=[q]*N
V=[p]*(N//2)
for _ in range(25):
    B=[1.]*(N//2)+V
    A=[0.]*(N+1)
    for i in reversed(range(N)):A[i]=A[i+1]+B[i]/N
    W=[1.]
    for u0 in U:W.append(W[-1]+(u0-1)/N)
    U=[1/(1+exp(-log(q/p)-lf*(A[i]+A[i+1])/2)) for i in range(N)]
    V=[1/(1+exp(-log(p/q)-lf*(W[i]+W[i+1])/2)) for i in range(N//2,N)]
U=[Q(round(x*10**10),10**10) for x in U]
V=[Q(round(x*10**10),10**10) for x in V]
B=[Q(1)]*(N//2)+V
h=Q(1,N)
lam=Q(39245438,10**8)
plo=Q(6180339887498948482045868343656381177203,10**40)
phi=plo+Q(1,10**40)
assert plo*plo+plo<1<phi*phi+phi
qlo,qhi=1-phi,1-plo
# Round each certified interval outward to a fixed denominator to avoid a
# common denominator growing across the 384 independent entropy terms.
D=10**22
def down(x):return Q((x*D).__floor__(),D)
def up(x):return Q((x*D).__ceil__(),D)
def lg(x):
    z=(x-1)/(x+1);n=24
    s=2*sum((z**(2*k+1)/Q(2*k+1) for k in range(n)),Q(0))
    e=2*abs(z)**(2*n+1)/(Q(2*n+1)*(1-z*z))
    return down(s-e),up(s+e)
def entropy(u,r0,r1):
    a,b=lg(u/r1)[0],lg(u/r0)[1]
    c,d=lg((1-u)/(1-r0))[0],lg((1-u)/(1-r1))[1]
    return down(u*a+(1-u)*c),up(u*b+(1-u)*d)
def grad(u,r0,r1):
    return lg(u*(1-r1)/((1-u)*r1))[0],lg(u*(1-r0)/((1-u)*r0))[1]
W=[Q(1)]
for u0 in U:W.append(W[-1]+h*(u0-1))
A=[Q(0)]*(N+1)
for i in reversed(range(N)):A[i]=A[i+1]+h*B[i]
F=h*sum(B[i]*(W[i]+W[i+1])/2 for i in range(N))
ent=[entropy(u0,qlo,qhi) for u0 in U]+[entropy(v0,plo,phi) for v0 in V]
Jlo=h*sum(x[0] for x in ent);Jhi=h*sum(x[1] for x in ent)
alo,ahi=-lg(phi)[1],-lg(plo)[0]
def residual(S0,S1,g0,g1):
    def f(g):
        x,y=lam*S0-g,lam*S1-g
        return h*(x*x+x*y+y*y)/3
    return up(max(f(g0),f(g1)))
r2=sum(residual(A[i],A[i+1],*grad(u0,qlo,qhi)) for i,u0 in enumerate(U))
r2+=sum(residual(W[i],W[i+1],*grad(v0,plo,phi)) for i,v0 in enumerate(V,N//2))
clo=alo+Jlo-lam*F-r2/(4*(2-lam/2))
assert clo>0
L2=4*lam*clo
U2=(ahi+Jhi)**2/F
lo,hi=Q(6188000,10**7),Q(6188003,10**7)
assert lo*lo<L2<=U2<hi*hi,(sqrt(float(L2)),sqrt(float(U2)))
print("SHARPER RATE PASS",float(lo),float(hi),"inner diagnostics",sqrt(float(L2)),sqrt(float(U2)))
