#!/usr/bin/env python3
"""Independent exact Schur-complement contraction, 9 diagonal variables.
Only seed refinement/preconditioner estimation uses mpmath. All predicates
use Gaussian rationals over sympy QQ_I (integer numerator/denominator).
"""
from pathlib import Path
from itertools import combinations
from math import factorial,prod
import sys
import mpmath as mp
from sympy import QQ, QQ_I
Q=QQ; Z=QQ_I
SCALE=10**36
RHO=Q(1,10**12)

def matmul(a,b):
    return [[sum(x*y for x,y in zip(row,col)) for col in zip(*b)] for row in a]
def sub(a,b):return [[x-y for x,y in zip(r,s)] for r,s in zip(a,b)]
def neg(a):return [[-x for x in r] for r in a]
def block(a,rows,cols):return [[a[i][j] for j in cols] for i in rows]
def flat(a):return [z for r in a for z in r]
def mag(z):return abs(z.x)+abs(z.y)
def norm(a):return max(sum(mag(z) for z in r) for r in a)
def identity(n):return [[Z(int(i==j),0) for j in range(n)] for i in range(n)]
def inv_exact(a):
    n=len(a);M=[r[:]+s for r,s in zip(a,identity(n))]
    for i in range(n):
        k=next(k for k in range(i,n) if M[k][i]!=0)
        M[i],M[k]=M[k],M[i]
        v=M[i][i];M[i]=[x/v for x in M[i]]
        for k in range(n):
            if k!=i:
                v=M[k][i];M[k]=[x-v*y for x,y in zip(M[k],M[i])]
    assert [r[:n] for r in M]==identity(n)
    return [r[n:] for r in M]
def inv_mp(a):
    m=mp.inverse(mp.matrix(a));return [[m[i,j] for j in range(m.cols)] for i in range(m.rows)]
def fj(a,d,r,c,inv,one,zero):
    t=[i for i in range(9) if i not in c];u=[i for i in range(9) if i not in r]
    M=[[a[i][j]+(d[i] if i==j else zero) for j in range(9)] for i in range(9)]
    B=block(M,r,c);C=block(M,r,t);D=block(M,u,c);E=block(M,u,t)
    b=inv(B);X=matmul(b,C);Y=matmul(D,b)
    F=sub(E,matmul(D,X))
    # Jacobian columns: L[:,i] R[i,:], L M R = Schur complement.
    L=[[(-Y[j][r.index(i)] if i in r else one if u[j]==i else zero) for i in range(9)] for j in range(3)]
    R=[[(-X[c.index(i)][j] if i in c else one if t[j]==i else zero) for j in range(3)] for i in range(9)]
    J=[[L[j][i]*R[i][k] for i in range(9)] for j in range(3) for k in range(3)]
    return flat(F),J,b,X,Y

def read(path):
    rows=[line.split() for line in Path(path).read_text().splitlines() if line.strip() and not line.startswith('#')]
    assert len(rows)==30
    A=[list(map(int,r)) for r in rows[:9]];assert all(len(r)==9 for r in A) and all(A[i][i]==0 for i in range(9))
    seeds=[]
    for line in rows[9:]:
        r,c=map(lambda x:list(map(int,x)),line[:2]);assert len(r)==len(c)==6 and r==sorted(set(r)) and c==sorted(set(c)) and max(r+c)<9
        nums=list(map(int,line[2:]));assert len(nums)==18
        seeds.append((r,c,list(zip(nums[::2],nums[1::2]))))
    return A,seeds

def make_center(A,r,c,seed):
    mp.mp.dps=85
    a=[[mp.mpf(v)/10**5 for v in row] for row in A]
    d=mp.matrix([mp.mpc(x,y)/10**5 for x,y in seed])
    for _ in range(8):
        f,j,*_=fj(a,list(d),r,c,inv_mp,mp.mpf(1),mp.mpf(0))
        d-=mp.lu_solve(mp.matrix(j),mp.matrix(f))
    def rnd(z):return Z(Q(int(mp.nint(mp.re(z)*SCALE)),SCALE),Q(int(mp.nint(mp.im(z)*SCALE)),SCALE))
    center=[rnd(z) for z in d]
    _,j,*_=fj(a,list(d),r,c,inv_mp,mp.mpf(1),mp.mpf(0))
    K=[[rnd(z) for z in row] for row in inv_mp(j)]
    return center,K

def certify(A,r,c,d,K):
    a=[[Z(Q(v,10**5),0) for v in row] for row in A]
    f,J,b,X,Y=fj(a,d,r,c,inv_exact,Z(1,0),Z(0,0))
    # Pivot block remains invertible on whole diagonal sup-ball, by Neumann.
    beta=norm(b);x=norm(X);y=norm(Y)
    assert beta*RHO<1
    betaBall=beta/(1-beta*RHO)
    dx=betaBall*RHO*(1+x);dy=betaBall*RHO*(1+y)
    # Operator Lipschitz bound on Jacobian difference, using block derivative:
    # dS=dE-dD*X-Y*dC+Y*dB*X. Each diagonal perturbation block has norm <=1.
    jacDiff=dx*(1+y)+dy*(1+x+dx)
    q=norm(sub(identity(9),matmul(K,J)))+norm(K)*jacDiff
    eta=max(mag(z) for z in flat(matmul(K,[[z] for z in f])))
    assert q<1 and eta<RHO*(1-q)
    assert any(abs(z.y)>RHO for z in d)
    return q,eta,beta

def main(path):
    A,seeds=read(path);boxes=[];qmax=etamax=bmax=Q(0)
    for j,(r,c,seed) in enumerate(seeds,1):
        d,K=make_center(A,r,c,seed);q,e,b=certify(A,r,c,d,K)
        boxes.extend([d,[Z(z.x,-z.y) for z in d]])
        qmax=max(qmax,q);etamax=max(etamax,e);bmax=max(bmax,b)
        print('certified nine-variable pair',j,flush=True)
    assert len(boxes)==42
    for a,b in combinations(boxes,2):
        assert any(max(abs(x.x-y.x),abs(x.y-y.y))>2*RHO for x,y in zip(a,b))
    def ceilq(x,scale):return (x.numerator*scale+x.denominator-1)//x.denominator
    print('PASS 42 nonreal simple distinct diagonal roots, 861 separations')
    print('q <=',ceilq(qmax,10**9),'/10^9; eta <=',ceilq(etamax,10**30),'/10^30; pivot inv norm <=',ceilq(bmax,1))
    for k in range(1,9):
        hooks=prod(2*k-i-j-1 for i in range(k) for j in range(k))
        assert factorial(k*k)%hooks==0
        print('k',k,'degree',factorial(k*k)//hooks)
if __name__=='__main__':main(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('witness.txt'))
