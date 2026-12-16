#!/usr/bin/env python3
"""Independent nine-variable Schur-complement certificate for Agent12's data.
Requires mpmath (approximation only) and SymPy's exact QQ_I field.
"""
from pathlib import Path
from itertools import combinations
from math import factorial, prod
from collections import Counter
import sys
import mpmath as mp
from sympy.polys.domains import QQ, QQ_I
from sympy.polys.matrices import DomainMatrix

D=10**5
S=10**30
RHO=QQ(1,10**10)

def mag(z):return abs(z.x)+abs(z.y)
def norm(a):return max(sum(map(mag,r)) for r in a)
def prodm(a,b):
    return [[sum((x*y for x,y in zip(r,c)),QQ_I.zero) for c in zip(*b)] for r in a]
def sub(a,b):return [[x-y for x,y in zip(r,s)] for r,s in zip(a,b)]
def inv(a):return DomainMatrix(a,(len(a),len(a[0])),QQ_I).inv().to_list()
def mv(a,b):return [sum((x*y for x,y in zip(r,b)),QQ_I.zero) for r in a]
def block(a,r,c):return [[a[i][j] for j in c] for i in r]
def flatten(a):return [z for r in a for z in r]
def adddiag(a,d):return [[z+(d[i] if i==j else 0) for j,z in enumerate(r)] for i,r in enumerate(a)]

def load(p):
    a=[l.split() for l in Path(p).read_text().splitlines() if l.strip() and not l.startswith('#')]
    assert len(a)==30
    A=[list(map(int,l)) for l in a[:9]]
    assert all(len(r)==9 for r in A) and all(A[i][i]==0 for i in range(9))
    seeds=[]
    for r,c,*d in a[9:]:
        r,c=list(map(int,r)),list(map(int,c));d=list(map(int,d))
        assert len(r)==len(c)==6 and len(set(r))==len(set(c))==6 and len(d)==18
        seeds.append((r,c,list(zip(d[::2],d[1::2]))))
    return A,seeds

def complements(r,c):return sorted(set(range(9))-set(r)),sorted(set(range(9))-set(c))

def approximate(A,r,c,seed):
    mp.mp.dps=75
    A=mp.matrix([[mp.mpf(z)/D for z in row] for row in A]);d=mp.matrix([mp.mpc(x,y)/D for x,y in seed])
    rr,cc=complements(r,c)
    def b(m,r,c):return mp.matrix([[m[i,j] for j in c] for i in r])
    # The Schur residual derivative is the outer product of one column of
    # [-R P^{-1}, I] and one row of [-P^{-1} Q; I], in original index order.
    for _ in range(8):
        M=A.copy()
        for i in range(9):M[i,i]=d[i]
        P=b(M,r,c);Q=b(M,r,cc);R=b(M,rr,c);W=b(M,rr,cc)
        V=mp.inverse(P)*Q;U=R*mp.inverse(P);F=W-R*V
        L=mp.matrix(3,9);K=mp.matrix(9,3)
        for a,i in enumerate(rr):L[a,i]=1
        for a,i in enumerate(r):
            for k in range(3):L[k,i]=-U[k,a]
        for a,i in enumerate(cc):K[i,a]=1
        for a,i in enumerate(c):
            for k in range(3):K[i,k]=-V[a,k]
        J=mp.matrix([[L[i,k]*K[k,j] for k in range(9)] for i in range(3) for j in range(3)])
        d-=mp.lu_solve(J,mp.matrix([F[i,j] for i in range(3) for j in range(3)]))
    return [(int(mp.nint(mp.re(z)*S)),int(mp.nint(mp.im(z)*S))) for z in d]

def certify(A,r,c,center):
    A=[[QQ_I(QQ(z,D),0) for z in row] for row in A]
    d=[QQ_I(QQ(x,S),QQ(y,S)) for x,y in center]
    M=adddiag(A,d);rr,cc=complements(r,c)
    P,Q,R,W=block(M,r,c),block(M,r,cc),block(M,rr,c),block(M,rr,cc)
    Pinv=inv(P);V=prodm(Pinv,Q);U=prodm(R,Pinv);F=sub(W,prodm(R,V))
    L=[[QQ_I.zero]*9 for _ in range(3)];K=[[QQ_I.zero]*3 for _ in range(9)]
    for a,i in enumerate(rr):L[a][i]=QQ_I.one
    for a,i in enumerate(r):
        for k in range(3):L[k][i]=-U[k][a]
    for a,i in enumerate(cc):K[i][a]=QQ_I.one
    for a,i in enumerate(c):
        for k in range(3):K[i][k]=-V[a][k]
    J=[[L[i][k]*K[k][j] for k in range(9)] for i in range(3) for j in range(3)]
    B=inv(J)
    # Inverse perturbation via Neumann: uniform bound on P(d)^(-1).
    p0=norm(Pinv);u0=norm(U);v0=norm(V)
    assert RHO*p0<1
    p=p0/(1-RHO*p0);dv=p*RHO*(1+v0);du=p*RHO*(1+u0)
    # ||D F(d)-D F(d0)|| <= (1+u0)*dv+(1+v0+dv)*du.
    q=norm(B)*((1+u0)*dv+(1+v0+dv)*du)
    eta=max(map(mag,mv(B,flatten(F))))
    assert q<1 and eta<RHO*(1-q)
    # At every point in the ball, F'(d) invertible since B*F'(d) within q of I.
    assert any(abs(z.y)>RHO for z in d)
    return d,q,eta

def count_square(k):
    n=k*k
    c=Counter({(0,)*k:1})
    for _ in range(n):
        new=Counter()
        for lam,v in c.items():
            for i in range(k):
                if lam[i]<k and (i==0 or lam[i]<lam[i-1]):
                    mu=lam[:i]+(lam[i]+1,)+lam[i+1:]
                    new[mu]+=v
        c=new
    assert list(c)==[(k,)*k]
    result=c[(k,)*k]
    hook=prod(2*k-i-j-1 for i in range(k) for j in range(k))
    assert result*hook==factorial(n)
    assert (result&-result).bit_length()-1==k-n.bit_count()
    return result

def odd_shape(k):
    n=2**(k+1)-3
    beta=[k-1-j+(1 if j==0 else 2**(j+1)) for j in range(k)]
    assert beta==sorted(set(beta)) and min(beta)>=k
    mu=tuple(b-(k-1-j) for j,b in enumerate(reversed(beta)))
    assert sum(mu)==n and min(mu)>=k and list(mu)==sorted(mu,reverse=True)
    # Vandermonde factorial formula, evaluated only at the 2-adic valuation.
    v2=lambda x:(x&-x).bit_length()-1
    val=sum(b.bit_count() for b in beta)-n.bit_count()-k*(k-1)//2
    val+=sum(v2(b-a) for a,b in combinations(beta,2))
    assert val==0
    return mu

def main(path):
    A,seeds=load(path);boxes=[];qmax=QQ.zero;etamax=QQ.zero
    for k in range(2,9):print('square degree',k,count_square(k),flush=True)
    for k in range(2,41):
        mu=odd_shape(k)
        if k<=8:print('odd-slice threshold',k,sum(mu),mu,flush=True)
    for i,(r,c,seed) in enumerate(seeds,1):
        center=approximate(A,r,c,seed)
        d,q,eta=certify(A,r,c,center)
        boxes.extend([d,[QQ_I(z.x,-z.y) for z in d]])
        qmax=max(qmax,q);etamax=max(etamax,eta)
        print('certified pair',i,'q approx',float(q),'eta approx',float(eta),flush=True)
    assert len(boxes)==42
    for d,e in combinations(boxes,2):
        assert any(mag(x-y)>2*RHO for x,y in zip(d,e))
    assert qmax<QQ(3,10**6) and etamax<QQ(1,10**30)
    print('PASS 42 nonreal simple distinct diagonal vectors; 861 disjoint L1 boxes; q<3*10^-6, eta<10^-30')
if __name__=='__main__':main(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('witness.txt'))
