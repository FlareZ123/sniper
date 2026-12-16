#!/usr/bin/env python3
"""Exact coefficient certificate for H[U] of maximum degree one.
No solver, floating point, graph-size cutoff or third-party dependency.
See im-results/protected-matching-agent10.md for the graph premises.
"""
from fractions import Fraction as F
from itertools import combinations_with_replacement as cwr, chain

DEN = 10**10
lam = [F(n, DEN) for n in (847179460, 2716220152, 2003465654, 4433162554)]
eta = [F(n, DEN) for n in (15305005, 16178718, 10585518, 29972775,
                           16382154, 14151023, 5535787)]
mu = [F(n, DEN) for n in (-100929698, 98650513, 5374453, 29903223,
                          100901877, 29903223, 19317705, 19317705,
                          -10627249, 111529127, 0, 42781837,
                          85121856, 32196319, 0)]
# Order: S1f,S2f,S3f,Lm,P,Tm,Tf-f,Of,S1m,S2m,S3m,Lf,Tf-m,Om.
kind = [0,1,2,3,4,5,5,-1,0,1,2,3,5,-1]
d = [2,3,4,1,1,3,3,0,2,3,4,1,3,0]
f = [1,2,3,1,1,3,2,0,1,2,3,0,2,0]
m = [1,1,1,0,0,0,1,0,1,1,1,1,1,0]
of = [0,0,0,3,1,1,0,0,0,0,0,2,0,0]
om = [0,0,0,0,0,0,1,0,0,0,0,1,1,0]
tracked = [i for i in range(14) if kind[i] >= 0]
wedges = [(i,j) for i,j in cwr(tracked,2) if i < 8]

def outside(i,j):
    overlap = min(of[i],f[j],1) + min(om[i],f[j]) + min(of[i],m[j] if j < 8 else 0)
    return max(0,of[i]+om[i]-min(overlap,d[j]-1))

def kp(i,j): return tuple(sorted((kind[i],kind[j])))

conf = [(i,j) for i,j in wedges if kp(i,j) != (0,4) and
        ((kind[i]>=3 and outside(i,j)==0) or (kind[j]>=3 and outside(j,i)==0))]
# Multipliers for individual inequalities C_ij <= V_ij.
individual = {k:F(v,DEN) for k,v in {
    (1,4):46913499,(2,4):19387257,(2,5):9247233,(2,6):9247233,
    (2,11):15821752,(2,12):9247233,(4,5):19387257,(4,6):19387257,
    (4,9):46913499,(4,10):19387257,(4,12):19387257,(5,6):5535787,
    (5,10):9247233,(5,12):5535787,(6,6):5535787,(6,10):9247233,
    (6,12):5535787}.items()}
assert set(individual) <= set(conf)
assert all(v>=0 for v in lam+eta+list(individual.values()))
zvals = [F(33,100),F(34,100)]

def g(z,i,j):
    a=1-z
    b=a**(d[i]+d[j]-1)
    if kind[i]>=3: b*=1-a**max(1,outside(i,j))
    if kind[j]>=3: b*=1-a**max(1,outside(j,i))
    return b/(3*(d[i]+d[j])-1)

G = {ij:sum(l*g(z,*ij) for l,z in zip(lam[2:],zvals)) for ij in wedges}

def w(c,i,j): return c[i]*c[j] if i!=j else c[i]*(c[i]-1)//2

def low(z,c):
    if sum(c)==0:return z
    if sum(c)==1:
        return sum(c[i]*(z-(1-(1-z)**d[i])/d[i]) for i in tracked)
    return F(0)

def cfg(c):
    r=sum(G[i,j]*w(c,i,j) for i,j in wedges)
    r+=sum(l*low(z,c) for l,z in zip(lam[2:],zvals))
    for i,j in wedges:
        k=kp(i,j)
        t=individual.get((i,j),0)
        if k==(0,3):t+=eta[3]
        if k==(1,3):t+=2*eta[4]
        if (i,j)==(3,5):t+=eta[6]
        r-=t*w(c,i,j)
    return r-mu[0]-sum(mu[i+1]*c[i] for i in range(14))

# All protected demands: singleton i=1,2,3; pair degrees i<=j, type M or F.
types = [(i,0,'S') for i in (1,2,3)]+[(i,j,t) for i in (1,2,3)
         for j in range(i,4) for t in ('M','F') if (i,j,t)!=(1,1,'F')]

def incidences(i,j,t):
    v=[0]*14
    if t=='S':v[i-1]=i;v[8+i-1]=1
    elif (i,j,t)==(1,1,'M'):v[4]=2
    elif (i,j,t)==(1,3,'M'):v[3]=1;v[5]=3
    elif (i,j,t)==(1,3,'F'):v[6]=2;v[11]=1;v[12]=1
    else:v[7]=i+j-2*(t=='F');v[13]=2*(t=='F')
    return v

def h(z,i,j):
    a=1-z
    return a**(i+1) if j==0 else a**i+a**j-a**(i+j)

def demand(i,j,t):
    x=1 if t=='S' else 2
    e=i+j
    pF=int(t=='F')
    Q2=F(3,7) if t=='S' else 1-F(4,7)*(1-F(1,2)**i-F(1,2)**j)
    r=F(7*x-e,13)-lam[0]-lam[1]*Q2-sum(l*h(z,i,j) for l,z in zip(lam[2:],zvals))
    r+=eta[0]*(e-x-pF)+eta[1]*(int(t=='S')+2*pF)
    if (i,j,t)==(1,1,'M'):r-=2*eta[2]
    if (i,j,t)==(1,3,'F'):r-=eta[5]
    return r+sum(mu[k+1]*a for k,a in enumerate(incidences(i,j,t)))

def conflict(i,j):
    r=-G[i,j]+individual.get((i,j),0)
    k=kp(i,j)
    if k in ((1,4),(2,4)):r+=eta[2]
    if k==(0,5):r+=eta[3]
    if k==(1,5):r+=eta[4]
    if k==(2,3):r+=eta[5]
    if (i,j)==(5,5):r+=eta[6]
    return r

cfgs=[]
for mtag in range(7):
    for seq in chain.from_iterable(cwr(range(8),k) for k in range(4)):
        cfgs.append(tuple([seq.count(i) for i in range(8)]+[int(mtag==i+1) for i in range(6)]))
assert len(cfgs)==len(set(cfgs))==1155
assert len(types)==14 and len(conf)==28
qcoef=sum(lam)-1
ycoef=F(4,13)-lam[1]*F(2,7)-sum(l*z for l,z in zip(lam[2:],zvals))-eta[0]-eta[1]+mu[0]
rs=[qcoef,ycoef]+[demand(*t) for t in types]+[cfg(c) for c in cfgs]+[conflict(*ij) for ij in conf]
assert len(rs)==1199
assert min(rs)>F(1,400000)
print('PASS',len(rs),'exact coefficients; minimum',min(rs),' > 1/400000')
