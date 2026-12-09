#!/usr/bin/env python3
"""Independent 9-variable Schur-complement certificate for Q3.15.
Only the Newton preparation uses mpmath. All inverse computations, norm
bounds, residuals, and distinct/nonreal predicates use exact Q(i) arithmetic.
Usage: python schur_review_agent63.py [witness.txt]
"""
from fractions import Fraction as F
from itertools import combinations
from pathlib import Path
import sys
import mpmath as mp

class C:
    __slots__ = ('r', 'i')
    def __init__(self, r=0, i=0):
        self.r, self.i = F(r), F(i)
    def __add__(a,b): return C(a.r+b.r,a.i+b.i)
    def __sub__(a,b): return C(a.r-b.r,a.i-b.i)
    def __neg__(a): return C(-a.r,-a.i)
    def __mul__(a,b): return C(a.r*b.r-a.i*b.i,a.r*b.i+a.i*b.r)
    def __truediv__(a,b):
        n=b.r*b.r+b.i*b.i
        return C((a.r*b.r+a.i*b.i)/n,(a.i*b.r-a.r*b.i)/n)
    def __bool__(a): return bool(a.r or a.i)
    def __abs__(a): return abs(a.r)+abs(a.i)
    def conjugate(a): return C(a.r,-a.i)

def eye(n): return [[C(int(i==j)) for j in range(n)] for i in range(n)]
def mm(a,b):
    cols=list(zip(*b)); out=[]
    for row in a:
        out.append([sum_c(x*y for x,y in zip(row,col)) for col in cols])
    return out

def sum_c(xs):
    v=C()
    for x in xs: v=v+x
    return v

def sub(a,b): return [[x-y for x,y in zip(u,v)] for u,v in zip(a,b)]
def norm(a): return max(sum(map(abs,row),F(0)) for row in a)
def flat(a): return [v for row in a for v in row]
def take(a,r,c): return [[a[i][j] for j in c] for i in r]
def exact_inv(a):
    n=len(a); e=eye(n); u=[row[:]+e[i] for i,row in enumerate(a)]
    for j in range(n):
        k=max(range(j,n),key=lambda k:abs(u[k][j])); assert u[k][j]
        u[k],u[j]=u[j],u[k]
        p=u[j][j]; u[j]=[x/p for x in u[j]]
        for k in range(n):
            if k!=j:
                p=u[k][j]
                if p: u[k]=[x-p*y for x,y in zip(u[k],u[j])]
    return [row[n:] for row in u]

def complement(s): return [i for i in range(9) if i not in s]

def mp_fj(A,d,r,c):
    t,u=complement(r),complement(c)
    M=mp.matrix(A)
    for i in range(9): M[i,i]+=d[i]
    get=lambda rr,cc: mp.matrix(take(M,rr,cc)) if isinstance(M,list) else mp.matrix([[M[i,j] for j in cc] for i in rr])
    P,Q,R,S=get(r,c),get(r,u),get(t,c),get(t,u)
    K=P**-1; V=K*Q; U=R*K
    sc=S-R*V
    L=mp.matrix(3,9); W=mp.matrix(9,3)
    for i,h in enumerate(r):
        for j in range(3): L[j,h]=-U[j,i]
    for i,h in enumerate(t): L[i,h]=1
    for i,h in enumerate(c):
        for j in range(3): W[h,j]=-V[i,j]
    for i,h in enumerate(u): W[h,i]=1
    jac=mp.matrix([[L[i,k]*W[k,j] for k in range(9)] for i in range(3) for j in range(3)])
    return mp.matrix([sc[i,j] for i in range(3) for j in range(3)]),jac

def prepare(A,d,r,c):
    mp.mp.dps=65
    A=mp.matrix([[mp.mpf(v)/100000 for v in row] for row in A]); d=mp.matrix([mp.mpc(x,y)/100000 for x,y in d])
    for _ in range(9):
        f,j=mp_fj(A,d,r,c); d-=mp.lu_solve(j,f)
    den=10**30
    def rnd(z): return C(F(int(mp.nint(mp.re(z)*den)),den),F(int(mp.nint(mp.im(z)*den)),den))
    center=[rnd(z) for z in d]
    def val(x): return mp.mpc(mp.mpf(x.r.numerator)/x.r.denominator,mp.mpf(x.i.numerator)/x.i.denominator)
    _,j=mp_fj(A,mp.matrix([val(z) for z in center]),r,c)
    b=mp.inverse(j)
    return center,[[rnd(b[i,j]) for j in range(9)] for i in range(9)]

RHO=F(1,10**12)
def certify(A,d,b,r,c):
    t,u=complement(r),complement(c)
    M=[[C(F(v,100000)) for v in row] for row in A]
    for i in range(9): M[i][i]=M[i][i]+d[i]
    P,Q,R,S=take(M,r,c),take(M,r,u),take(M,t,c),take(M,t,u)
    K=exact_inv(P); assert not any(flat(sub(mm(P,K),eye(6))))
    U,V=mm(R,K),mm(K,Q)
    s=sub(S,mm(R,V)); f=[[z] for z in flat(s)]
    L=[[C() for _ in range(9)] for _ in range(3)]; W=[[C() for _ in range(3)] for _ in range(9)]
    for i,h in enumerate(r):
        for j in range(3): L[j][h]=-U[j][i]
    for i,h in enumerate(t): L[i][h]=C(1)
    for i,h in enumerate(c):
        for j in range(3): W[h][j]=-V[i][j]
    for i,h in enumerate(u): W[h][i]=C(1)
    J=[[L[i][k]*W[k][j] for k in range(9)] for i in range(3) for j in range(3)]
    # Every perturbed block of diag(d-d0) has row-sum norm <= RHO.
    a=norm(K); assert a*RHO<1
    p=a/(1-a*RHO)
    dw=p*RHO*(1+norm(V)); dl=p*RHO*(1+norm(U))
    delta=dl*norm(W)+(norm(L)+dl)*dw
    q=norm(sub(eye(9),mm(b,J)))+norm(b)*delta
    eta=norm(mm(b,f))
    assert q<1 and eta<RHO*(1-q)
    assert max(abs(z.i) for z in d)>RHO
    return q,eta,a*RHO

def read(path):
    rows=[line.split() for line in Path(path).read_text().splitlines() if line.strip() and not line.startswith('#')]
    assert len(rows)==30
    A=[list(map(int,row)) for row in rows[:9]]
    assert all(len(row)==9 and row[i]==0 for i,row in enumerate(A))
    data=[]
    for line in rows[9:]:
        r,c=map(lambda s:list(map(int,s)),line[:2]); assert len(r)==len(c)==6 and r==sorted(set(r)) and c==sorted(set(c)) and max(r+c)<9
        d=list(map(int,line[2:])); assert len(d)==18
        data.append((r,c,list(zip(d[::2],d[1::2]))))
    return A,data

def ceiling(q,scale):
    q*=scale;return (q.numerator+q.denominator-1)//q.denominator

def main(path):
    A,data=read(path); centers=[]; qmax=F(0); etamax=F(0); pivotmax=F(0)
    for i,(r,c,seed) in enumerate(data,1):
        d,b=prepare(A,seed,r,c); q,eta,p=certify(A,d,b,r,c)
        qmax=max(qmax,q); etamax=max(etamax,eta); pivotmax=max(pivotmax,p)
        centers.extend([d,[z.conjugate() for z in d]])
        print(f'{i:2d}: q <= {ceiling(q,10**12)}/10^12; eta <= {ceiling(eta,10**24)}/10^24',flush=True)
    for a,b in combinations(centers,2):
        assert max(max(abs(x.r-y.r),abs(x.i-y.i)) for x,y in zip(a,b))>2*RHO
    print('PASS 42 nonreal simple rank-six completions; 861 separated diagonal boxes')
    print('q <=',ceiling(qmax,10**12),'/10^12; eta <=',ceiling(etamax,10**24),'/10^24; pivot norm*radius <=',ceiling(pivotmax,10**12),'/10^12')

if __name__=='__main__':
    main(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('witness.txt'))
