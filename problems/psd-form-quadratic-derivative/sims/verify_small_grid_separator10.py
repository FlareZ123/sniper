"""Exact coefficient and rank replay for small-grid-separator-agent10.md."""
from fractions import Fraction as Q
from itertools import combinations
from math import factorial
from collections import defaultdict

N=10
def mono(i):
    p=[0]*N
    p[i]=1
    return {tuple(p):Q(1)}
def add(*ps):
    out=defaultdict(Q)
    for p in ps:
        for k,v in p.items(): out[k]+=v
    return {k:v for k,v in out.items() if v}
def scale(p,c):
    return {k:c*v for k,v in p.items() if c*v}
def mul(p,q):
    out=defaultdict(Q)
    for k,v in p.items():
        for l,w in q.items(): out[tuple(a+b for a,b in zip(k,l))]+=v*w
    return {k:v for k,v in out.items() if v}
def powp(p,n):
    r={(0,)*N:Q(1)}
    for _ in range(n): r=mul(r,p)
    return r
def action(q,p):
    """Energy coordinates: exponent a denotes ordinary exponent 2a."""
    out=defaultdict(Q)
    for a,c in q.items():
        for b,v in p.items():
            if any(x>y for x,y in zip(a,b)): continue
            f=1
            for x,y in zip(a,b): f*=factorial(2*y)//factorial(2*(y-x))
            out[tuple(y-x for x,y in zip(a,b))]+=c*v*f
    return {k:v for k,v in out.items() if v}
def coeff(p,i,k):
    return p.get(tuple(k if j==i else 0 for j in range(N)),Q())
def reps(p):
    assert all(coeff(p,i,1)==coeff(p,1,1) for i in range(1,9))
    return [coeff(p,i,1) for i in [0,1,9]]
def detmod(a,p):
    a=[[x.numerator*pow(x.denominator,-1,p)%p for x in row] for row in a]
    d=1
    for i in range(len(a)):
        k=next((k for k in range(i,len(a)) if a[k][i]),None)
        if k is None: return 0
        if k!=i: a[i],a[k]=a[k],a[i];d=-d
        t=a[i][i];d=d*t%p
        inv=pow(t,-1,p)
        for k in range(i+1,len(a)):
            u=a[k][i]*inv%p
            a[k]=[(x-u*y)%p for x,y in zip(a[k],a[i])]
    return d%p

z,*ys,u=[mono(i) for i in range(N)]
R=add(z,*ys,u);s=add(*ys);p2=add(*(powp(y,2) for y in ys))
d=Q(1,1024);c=alpha=Q(7,8);beta=Q(1,8);C=36;eps=Q(1,20000);K=2000
delta=Q(1,100);eta=Q(1,10**6)
bracket=add(scale(p2,2),scale(powp(s,2),-1),scale(mul(u,s),-2*c),scale(powp(u,2),c*c))
F=add(mul(z,bracket),scale(mul(u,powp(add(z,scale(s,-alpha),scale(u,-beta)),2)),C))
E3=add(*(mul(mul(a,b),cc) for a,b,cc in combinations([*ys,u],3)))
P=add(F,scale(powp(R,3),eps),scale(E3,K))
q=add(scale(powp(z,2),8+d*d),p2,powp(u,2),scale(mul(z,add(s,scale(u,d))),6))
B=add(powp(z,2),scale(powp(R,2),eta))
qplus=add(q,scale(B,delta))
assert Q(81,K*K)<eps/2 and Q(81,50000**2)<Q(1,2*10**7)
assert not action(q,E3)
H=action(q,P);A=action(qplus,P);BP=action(B,P)
assert reps(scale(H,Q(1,24)))==[Q(-186365937,20971520000),Q(-763707801,4194304000),Q(-23176949629,20971520000)]
assert reps(action(powp(z,2),P))==[Q(9,500),Q(9,2500),Q(2160009,2500)]
assert reps(action(powp(R,2),P))==[Q(-14347117,5000),Q(282510751,625),Q(1162978629,2500)]
assert reps(BP)==[Q(75652883,5000000000),Q(284760751,625000000),Q(2161171978629,2500000000)]
assert reps(A)==[Q(-218242645317491,1024000000000000),Q(-4470184876339991,1024000000000000),Q(-18308327422019991,1024000000000000)]
assert all(coeff(A,i,1)<0 and coeff(BP,i,1)>0 for i in range(N))
cor=[-coeff(A,i,1)/(360*coeff(qplus,i,2)) for i in range(N)]
assert [cor[i] for i in [0,1,9]]==[Q(218242645317491,2952806755248900000),Q(4470184876339991,368640003686400000),Q(6102775807339997,122880001228800000)]
assert all(x>0 for x in cor)
Pstar=add(P,*(scale(powp(mono(i),3),cor[i]) for i in range(N)))
assert not action(qplus,Pstar)
rad=action(B,Pstar)
assert all(coeff(rad,i,1)>0 for i in range(N))
assert action(q,Pstar)==scale(rad,-delta)
M=[[coeff(action(mono(j),Pstar),i,2) for j in range(N)] for i in range(N)]
Md=[[x.numerator*pow(x.denominator,-1,101)%101 for x in row] for row in M]
assert Md[0]==[22]+[3]*8+[75] and Md[9]==[97]+[44]*8+[35]
for i in range(1,9):
    assert Md[i]==[5]+[58 if j==i else 3 for j in range(1,9)]+[96]
assert detmod(M,101)==23
for i,j in combinations(range(N),2):
    assert any(a[i] and a[j] and v for a,v in Pstar.items())
print("PASS: strict rational actions, positive corrections, exact q' annihilation, determinant 23 mod 101, 45 nonzero odd sectors")
