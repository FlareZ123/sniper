#!/usr/bin/env python3
"""Exact contraction certificates for 42 distinct nonreal rank-six completions.

mpmath generates approximate centers/preconditioners only. Every predicate
establishing the proof below is checked with Python integer arithmetic.
Run: python3 verify.py [witness.txt]
"""
from pathlib import Path
from itertools import combinations
from collections import Counter
import sys
import mpmath as mp

D = 10**5                  # data/seed denominator
S = 10**24                 # exact fixed-point denominator
H = 10**8                  # radius rho=1/H
N = 24
Z = (0, 0)

def add(a,b): return (a[0]+b[0], a[1]+b[1])
def sub(a,b): return (a[0]-b[0], a[1]-b[1])
def mul(a,b): return (a[0]*b[0]-a[1]*b[1], a[0]*b[1]+a[1]*b[0])
def conj(a): return (a[0], -a[1])
def neg(a): return (-a[0], -a[1])
def mag(a): return abs(a[0])+abs(a[1])
def dot(a,b):
    z=Z
    for u,v in zip(a,b): z=add(z,mul(u,v))
    return z

def require(p, message):
    if not p: raise ValueError(message)

def load(path):
    ls=[l.split() for l in Path(path).read_text().splitlines() if l.strip() and not l.startswith('#')]
    require(len(ls)==30,'expected 9 data rows and 21 seeds')
    a=[list(map(int,l)) for l in ls[:9]]
    require(all(len(l)==9 for l in a) and all(a[i][i]==0 for i in range(9)),'bad matrix')
    out=[]
    for l in ls[9:]:
        require(len(l)==20,'bad seed length')
        r,c=map(lambda s:list(map(int,s)),l[:2]); d=list(map(int,l[2:]))
        require(len(r)==len(c)==6 and r==sorted(set(r)) and c==sorted(set(c)) and max(r+c)<9,'bad chart')
        out.append((r,c,list(zip(d[::2],d[1::2]))))
    return a,out

def layout(c):
    t=sorted(set(range(9))-set(c))
    rows=[(i,j) for i in range(9) for j in range(3) if t[j]!=i]
    require(len(rows)==N,'bad chart equations')
    return t,rows

def approximate(a,r,c,seed):
    """Numerical preparation, whose output is never accepted on trust."""
    mp.mp.dps=65
    a=[[mp.mpf(v)/D for v in l] for l in a]
    d=[mp.mpc(u,v)/D for u,v in seed]
    t,rows=layout(c)
    m=mp.matrix(a)
    for i in range(9):m[i,i]+=d[i]
    w=-(mp.matrix([[m[i,j] for j in c] for i in r])**-1)*mp.matrix([[m[i,j] for j in t] for i in r])
    x=mp.matrix([w[k,j] for k in range(6) for j in range(3)]+[d[i] for i in c])
    def fj(x):
        W=[[mp.mpc(0) for _ in range(3)] for i in range(9)]
        for k,i in enumerate(t):W[i][k]=mp.mpc(1)
        for k,i in enumerate(c):
            for j in range(3):W[i][j]=x[3*k+j]
        f=mp.matrix(N,1);jmat=mp.matrix(N,N)
        for l,(i,j) in enumerate(rows):
            f[l]=sum(a[i][k]*W[k][j] for k in range(9))
            for k,h in enumerate(c):jmat[l,3*k+j]=a[i][h]
            if i in c:
                k=c.index(i);f[l]+=x[18+k]*W[i][j]
                jmat[l,3*k+j]+=x[18+k];jmat[l,18+k]=W[i][j]
        return f,jmat
    for _ in range(8):
        f,jmat=fj(x); x-=mp.lu_solve(jmat,f)
    rnd=lambda z:(int(mp.nint(mp.re(z)*S)),int(mp.nint(mp.im(z)*S)))
    xint=[rnd(z) for z in x]
    # Inverse of the Jacobian at the rounded center, numerically estimated.
    _,jmat=fj(mp.matrix([mp.mpc(u,v)/S for u,v in xint])); b=mp.inverse(jmat)
    return xint,[[rnd(b[i,j]) for j in range(N)] for i in range(N)]

def certify(a,c,x,b):
    """All computations here and in the separation check are exact integers."""
    t,rows=layout(c)
    aa=[[(v*(S//D),0) for v in l] for l in a]
    w=[[Z]*3 for _ in range(9)]
    for k,i in enumerate(t):w[i][k]=(S,0)
    for k,i in enumerate(c):w[i]=x[3*k:3*k+3]
    f=[];jmat=[[Z]*N for _ in range(N)]
    for l,(i,j) in enumerate(rows):
        f.append(dot(aa[i],[w[k][j] for k in range(9)]))
        for k,h in enumerate(c):jmat[l][3*k+j]=aa[i][h]
        if i in c:
            k=c.index(i);f[l]=add(f[l],mul(x[18+k],w[i][j]))
            jmat[l][3*k+j]=add(jmat[l][3*k+j],x[18+k]);jmat[l][18+k]=w[i][j]
    # f/S^2, jmat/S, b/S are exact residual, Jacobian and preconditioner.
    err=max(sum(mag(sub((S*S if i==j else 0,0),dot(b[i],col))) for j,col in enumerate(zip(*jmat))) for i in range(N))
    bn=max(sum(map(mag,l)) for l in b)
    rf=max(mag(dot(l,f)) for l in b)
    # q = err/S^2 + 2*bn/(S*H).  eta = rf/S^3.
    # q < 1 and eta < rho*(1-q), where rho = 1/H.
    qnum=err*H+2*bn*S; qden=S*S*H
    require(qnum<qden,'not a contraction')
    require(rf*H*H < S*(qden-qnum),'no self-map')
    # Diagonal centers have denominator S^2. Enclosure radii have common
    # denominator D*H: free d_i varies by rho; derived d_i by rho*sum |A_ik|.
    diag=[Z]*9;rad=[0]*9
    for k,i in enumerate(c):diag[i]=(x[18+k][0]*S,x[18+k][1]*S);rad[i]=D
    for k,i in enumerate(t):
        diag[i]=neg(dot(aa[i],[w[h][k] for h in range(9)]))
        rad[i]=sum(abs(a[i][h]) for h in c)
    require(any(abs(z[1])*D*H>v*S*S for z,v in zip(diag,rad)),'not proved nonreal')
    return diag,rad,qnum,qden,rf

def pieri():
    counts=Counter({(0,0,0):1})
    for _ in range(9):
        new=Counter()
        for lam,v in counts.items():
            for p in combinations(range(3),2):
                mu=tuple(x+(i in p) for i,x in enumerate(lam))
                if 6>=mu[0]>=mu[1]>=mu[2]:new[mu]+=v
        counts=new
    require(counts=={(6,6,6):42},'bad Pieri count')

def main(path):
    a,seeds=load(path);pieri();boxes=[];qmax=0;etamax=0
    for k,(r,c,d) in enumerate(seeds,1):
        x,b=approximate(a,r,c,d)
        diag,rad,qnum,qden,rf=certify(a,c,x,b)
        boxes.extend([(diag,rad),([conj(z) for z in diag],rad)])
        qmax=max(qmax,(qnum*10**6+qden-1)//qden)
        etamax=max(etamax,(rf*10**16+S**3-1)//(S**3))
        print('certified conjugate pair',k,flush=True)
    require(len(boxes)==42,'wrong box count')
    for (a,ra),(b,rb) in combinations(boxes,2):
        require(any(max(abs(u[0]-v[0]),abs(u[1]-v[1]))*D*H>(x+y)*S*S for u,v,x,y in zip(a,b,ra,rb)), 'overlapping diagonal enclosures')
    print('PASS: 42 nonreal simple distinct roots; 861 disjoint-box checks')
    print('q <=',qmax,'/ 10^6; eta <=',etamax,'/ 10^16')

if __name__=='__main__':main(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('witness.txt'))
