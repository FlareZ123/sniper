#!/usr/bin/env python3
"""Independent 27-variable root certificate for Agent12's rational Q3.15 data.

Uses all nine diagonals as variables, rather than eliminating three as in
Agent12's 24-variable checker. Numerical preparation is untrusted; the
fixed-point and pair-separation assertions are exact Gaussian integer tests.
Run from problem directory: python3 sims/review_agent42.py
Requires mpmath only for numerical preparation.
"""
from pathlib import Path
from itertools import combinations
from hashlib import sha1
from math import factorial, prod
import sys
import mpmath as mp

DATA_BLOB = '94c81a0b4dbd747b43a7ed1ff8cb2d8f2bf819f9'
D, S, H = 10**5, 10**23, 10**8
N = 27

def need(ok, msg):
    if not ok:
        raise ValueError(msg)

def load(path):
    raw = Path(path).read_bytes()
    need(sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()==DATA_BLOB,
         'wrong witness blob')
    ls=[s.split() for s in raw.decode().splitlines() if s and not s.startswith('#')]
    need(len(ls)==30, 'unexpected witness length')
    a=[list(map(int,l)) for l in ls[:9]]
    need(all(len(row)==9 for row in a) and all(a[i][i]==0 for i in range(9)), 'bad data')
    seeds=[]
    for row in ls[9:]:
        r,c=tuple(map(int,row[0])),tuple(map(int,row[1]))
        need(len(row)==20 and len(r)==len(c)==6 and tuple(sorted(set(r)))==r and tuple(sorted(set(c)))==c and set(r+c)<=set(range(9)), 'bad chart')
        seeds.append((r,c,tuple(zip(map(int,row[2::2]),map(int,row[3::2])))))
    return a,seeds

# A monomial is (coefficient numerator at scale D, variable indices).
# Each W entry is either a variable or a literal 0/1. All 27 entries of MW
# are included; unlike the original checker, this uses nine free d_i.
def system(a,c):
    t=sorted(set(range(9))-set(c))
    w={(i,j): ((3*c.index(i)+j,) if i in c else (None,) if i==t[j] else ())
       for i in range(9) for j in range(3)}
    eqs=[]
    for i in range(9):
        for j in range(3):
            eq=[]
            for k in range(9):
                v=w[k,j]
                if a[i][k] and v:
                    eq.append((a[i][k], () if v==(None,) else v))
            v=w[i,j]
            if v:
                eq.append((D, (18+i,) if v==(None,) else (18+i,)+v))
            eqs.append(eq)
    return t,eqs

def approximate(a,r,c,seed,t,eqs):
    mp.mp.dps=58
    d=[mp.mpc(u,v)/D for u,v in seed]
    m=mp.matrix([[mp.mpf(a[i][j])/D+(d[i] if i==j else 0) for j in range(9)] for i in range(9)])
    w=-(mp.matrix([[m[i,j] for j in c] for i in r])**-1)*mp.matrix([[m[i,j] for j in t] for i in r])
    x=mp.matrix([w[i,j] for i in range(6) for j in range(3)]+d)
    def evaluate(x):
        f=mp.matrix(N,1); jac=mp.matrix(N,N)
        for i,eq in enumerate(eqs):
            for coef,v in eq:
                h=mp.mpf(coef)/D
                f[i]+=h*prod(x[k] for k in v)
                for j,k in enumerate(v):
                    jac[i,k]+=h*prod(x[l] for q,l in enumerate(v) if q!=j)
        return f,jac
    for _ in range(7):
        f,j=evaluate(x)
        x-=mp.lu_solve(j,f)
    def rnd(z):return (int(mp.nint(mp.re(z)*S)),int(mp.nint(mp.im(z)*S)))
    y=[rnd(z) for z in x]
    _,j=evaluate(mp.matrix([mp.mpc(u,v)/S for u,v in y]))
    b=j**-1
    return y,[[rnd(b[i,j]) for j in range(N)] for i in range(N)]

# Exact algebra in Z[i]; never use Python complex for proof predicates.
def add(x,y):return x[0]+y[0],x[1]+y[1]
def mul(x,y):return x[0]*y[0]-x[1]*y[1],x[0]*y[1]+x[1]*y[0]
def scale(x,k):return x[0]*k,x[1]*k
def norm(x):return abs(x[0])+abs(x[1])
def dot(x,y):
    z=(0,0)
    for u,v in zip(x,y):z=add(z,mul(u,v))
    return z

def exact(eqs,x,b):
    f=[(0,0) for _ in range(N)];j=[[(0,0) for _ in range(N)] for _ in range(N)]
    def monomial(indices):
        z=(1,0)
        for i in indices:z=mul(z,x[i])
        return z
    for i,eq in enumerate(eqs):
        for coef,v in eq:
            # common scaling D*S^2 for F and D*S for J
            f[i]=add(f[i],scale(monomial(v),coef*S**(2-len(v))))
            for p,k in enumerate(v):
                j[i][k]=add(j[i][k],scale(monomial(v[:p]+v[p+1:]),coef*S**(2-len(v))))
        need(sum(len(v)==2 for _,v in eq)<=1 and all(coef==D for coef,v in eq if len(v)==2), 'bad bilinear Lipschitz assumption')
    bj=[[dot(row,col) for col in zip(*j)] for row in b]
    # J has scale D*S, B scale S. Bound E=||I-BJ||, P=||B||.
    err=max(sum(norm(add((D*S*S if i==k else 0,0),scale(bj[i][k],-1))) for k in range(N)) for i in range(N))
    p=max(sum(map(norm,row)) for row in b)
    residual=max(norm(dot(row,f)) for row in b)
    qden=D*S*S*H
    qnum=err*H+2*p*D*S
    # eta = residual/(D*S^3); radius=1/H.
    need(qnum<qden and residual*H*H<S*(qden-qnum), 'fixed point fails')
    d=x[18:]
    need(any(abs(v)*H>S for u,v in d), 'nonreality not certified')
    return d,qnum,qden,residual

def hook_degree(k):
    return factorial(k*k)//prod(2*k-i-j-1 for i in range(k) for j in range(k))

def main(path):
    a,seeds=load(path); boxes=[]; qbound=0; etabound=0
    for ix,(r,c,seed) in enumerate(seeds,1):
        t,eqs=system(a,c)
        x,b=approximate(a,r,c,seed,t,eqs)
        d,q,den,res=exact(eqs,x,b)
        boxes.extend((d,[(u,-v) for u,v in d]))
        qbound=max(qbound,(q*10**6+den-1)//den)
        rd=D*S**3
        etabound=max(etabound,(res*10**16+rd-1)//rd)
        print('certified',ix,flush=True)
    for x,y in combinations(boxes,2):
        need(any(max(abs(u-a),abs(v-b))*H>2*S for (u,v),(a,b) in zip(x,y)), 'overlapping diagonal boxes')
    need(len(boxes)==42==hook_degree(3),'wrong count')
    print('PASS 42 nonreal simple distinct roots, 861 separations; 27-variable system')
    print('q <=',qbound,'/ 10^6; eta <=',etabound,'/ 10^16')
    print('hook degrees k=2,3,4,5:',[hook_degree(k) for k in range(2,6)])

if __name__=='__main__':main(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('witness.txt'))
