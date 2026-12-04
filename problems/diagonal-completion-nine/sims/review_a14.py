#!/usr/bin/env python3
"""Independent 27-variable certificate; all 9 diagonal coordinates are unknown.
Numerical preparation only uses mpmath; the check uses Gaussian integers.
Run from sims/: python3 review_a14.py witness.txt
"""
from pathlib import Path
from itertools import combinations
from fractions import Fraction
from math import factorial, prod
import sys
import mpmath as mp

D, S, H, P = 10**5, 10**22, 10**8, 10**14
N = 27
# H^-1 is the root-box radius; P^-1 is the entrywise real-data radius.
# Store each exact Gaussian integer as a pair, not a floating-point complex.
def gp(a,b):
    return (a[0]*b[0]-a[1]*b[1], a[0]*b[1]+a[1]*b[0])

def gs(xs):
    a=b=0
    for u,v in xs: a+=u; b+=v
    return a,b

def gnorm(z): return abs(z[0])+abs(z[1])

def matvec(M,v): return [gs(gp(x,y) for x,y in zip(row,v)) for row in M]

def matnorm(M): return max(sum(map(gnorm,row)) for row in M)

def getdata(path):
    data=Path(path).read_text().splitlines()
    rows=[s.split() for s in data if s.strip() and not s.startswith('#')]
    assert len(rows)==30
    A=[list(map(int,r)) for r in rows[:9]]
    assert all(len(r)==9 and r[i]==0 for i,r in enumerate(A))
    for r in rows[9:]:
        assert len(r)==20
        I,J=map(lambda s:tuple(map(int,s)),r[:2])
        assert len(set(I))==len(set(J))==6 and set(I+J)<=set(range(9))
    return A,rows[9:]

def numeric(A,I,J,d):
    # Use a full 9 x 3 M W system, including the three author-eliminated rows.
    a=mp.matrix([[mp.mpf(v)/D for v in row] for row in A]); M=a+mp.diag(d)
    T=sorted(set(range(9))-set(J))
    X=-mp.inverse(mp.matrix([[M[i,j] for j in J] for i in I]))*mp.matrix([[M[i,t] for t in T] for i in I])
    # Variable order: d_0,...,d_8, then W rows in J in column-major order.
    y=mp.matrix(list(d)+[X[h,j] for j in range(3) for h in range(6)])
    def evaluate(y):
        W=mp.matrix(9,3)
        for j,t in enumerate(T): W[t,j]=1
        for j in range(3):
            for h,i in enumerate(J): W[i,j]=y[9+6*j+h]
        M=a+mp.diag(y[:9]); f=M*W
        Jac=mp.matrix(N,N)
        for j in range(3):
            for i in range(9):
                k=9*j+i; Jac[k,i]=W[i,j]
                for h,t in enumerate(J): Jac[k,9+6*j+h]=M[i,t]
        return mp.matrix([f[i,j] for j in range(3) for i in range(9)]),Jac
    for _ in range(5):
        f,Jc=evaluate(y); y-=mp.lu_solve(Jc,f)
    def rnd(z): return int(mp.nint(mp.re(z)*S)),int(mp.nint(mp.im(z)*S))
    center=[rnd(z) for z in y]
    _,Jc=evaluate(mp.matrix([mp.mpc(a,b)/S for a,b in center])); B=mp.inverse(Jc)
    return center,[[rnd(B[i,j]) for j in range(N)] for i in range(N)]

def exact(A,J,x,B):
    T=sorted(set(range(9))-set(J))
    M=[[(v*(S//D),0) for v in r] for r in A]
    for i in range(9): M[i][i]=x[i]
    W=[[(0,0) for j in range(3)] for i in range(9)]
    for j,t in enumerate(T): W[t][j]=(S,0)
    for j in range(3):
        for h,i in enumerate(J): W[i][j]=x[9+6*j+h]
    # F = M W / S^2, Jac = exact Jacobian / S.
    F=[]; jac=[]
    for j in range(3):
        col=[w[j] for w in W]
        F.extend(matvec(M,col))
        for i in range(9):
            r=[(0,0)]*N; r[i]=W[i][j]
            for h,t in enumerate(J): r[9+6*j+h]=M[i][t]
            jac.append(r)
    # Explicit integer residual and Jacobian products.
    e=[]
    for i,b in enumerate(B):
        r=[]
        for j,c in enumerate(zip(*jac)):
            u,v=gs(gp(p,q) for p,q in zip(b,c))
            r.append((int(i==j)*S*S-u,-v))
        e.append(r)
    E=Fraction(matnorm(e),S*S); bnorm=Fraction(matnorm(B),S)
    eta0=Fraction(max(map(gnorm,matvec(B,F))),S**3)
    Wnorm=Fraction(max(sum(gnorm(W[i][j]) for i in range(9)) for j in range(3)),S)
    # Uniformly for |delta A_ij| <= 1/P and ||y-x|| <= 1/H:
    # ||delta Jac|| <= 6/P + 2/H, ||delta F(center)|| <= Wnorm/P.
    q=E+bnorm*(Fraction(6,P)+Fraction(2,H))
    eta=eta0+bnorm*Wnorm/P
    assert q<1 and eta < (1-q)/H
    assert max(abs(v) for u,v in x[:9])*H>S
    # Root simplicity implies all W rows nonzero, since d_i columns equal W_i.
    return tuple(x[:9]),q,eta

def main(path):
    mp.mp.dps=65
    A,seeds=getdata(path); boxes=[]; qs=[]; es=[]
    for idx,r in enumerate(seeds,1):
        I,J=map(lambda s:tuple(map(int,s)),r[:2]); vals=list(map(int,r[2:])); d=[mp.mpc(a,b)/D for a,b in zip(vals[::2],vals[1::2])]
        x,B=numeric(A,I,J,d); diag,q,eta=exact(A,J,x,B)
        boxes += [diag,tuple((a,-b) for a,b in diag)]; qs.append(q); es.append(eta)
        print(idx, 'uniform contraction PASS',flush=True)
    assert len(boxes)==42
    for a,b in combinations(boxes,2):
        assert any(max(abs(u-x),abs(v-y))*H>2*S for (u,v),(x,y) in zip(a,b))
    # Independent hook-length formula for rectangular tableaux, k=3.
    degree=lambda k: factorial(k*k)//prod(2*k-i-j-1 for i in range(k) for j in range(k))
    assert degree(3)==42
    def ceil_scaled(x,s): return (x.numerator*s+x.denominator-1)//x.denominator
    print('PASS 42 nonreal simple distinct roots; 861 separation tests; data radius',Fraction(1,P))
    print('q <=',ceil_scaled(max(qs),10**6),'/10^6; eta <=',ceil_scaled(max(es),10**10),'/10^10')
    print('square degrees k=2,3,4,5:',[degree(k) for k in range(2,6)])

if __name__=='__main__': main(Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('witness.txt'))
