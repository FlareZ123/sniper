#!/usr/bin/env python3
"""Exact witnesses for the two-row FKM theorem, plus independent review checks.
No external dependencies. All binomials and polynomial coefficients are integers.
Run: python fkm_two_row2.py [--certs path/to/fkm_small_certificates.txt]
      python fkm_two_row2.py --scan 9 15
"""
from math import comb, factorial
from functools import lru_cache
from itertools import product
import argparse
from pathlib import Path


def mul(p,q):
    z=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q): z[i+j]+=a*b
    return z


def product_poly(shifts):
    p=[1]
    for a in shifts: p=mul(p,[a,1])
    return p


def evaluate(p,t):
    v=0
    for a in reversed(p): v=v*t+a
    return v


def binom(a,b):
    if b<0:return 0
    if a>=0:return comb(a,b) if b<=a else 0
    return (-1)**b*comb(b-a-1,b)


def det(M):
    M=[list(r) for r in M]; n=len(M); sign=1; prev=1
    for k in range(n-1):
        if not M[k][k]:
            j=next((i for i in range(k+1,n) if M[i][k]),None)
            if j is None:return 0
            M[k],M[j]=M[j],M[k]; sign=-sign
        pivot=M[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                v=M[i][j]*pivot-M[i][k]*M[k][j]
                assert v%prev==0
                M[i][j]=v//prev
            M[i][k]=0
        prev=pivot
    return sign*M[-1][-1]


def order(lam,mu,t):
    return det([[binom(t-1+x-y,x-y-i+j) for j,y in enumerate(mu)] for i,x in enumerate(lam)])


def linear_terms(u,k,A,prefix):
    assert 0<=k<=A*u
    if not u:return []
    q,r=divmod(k,u)
    return [(v,tuple(prefix)+(a,)) for v,a in ((u-r,q),(r,q+1)) if v]


def witness(m,M,r):
    """List of (positive integer multiplicity, full shift word)."""
    assert 1<=r<=m<=M
    N=m+M;s=m-r;a=M+s
    A=a if r==m==M else a-1
    G=tuple(range(M))+tuple(range(1,r))
    xs=tuple(range(m-1,r-1,-1));ys=tuple(range(M,a))
    assert len(xs)==len(ys)==s
    B=comb(N,m);C=comb(N,r-1)
    U=[2*comb(N-1,m-1-i) for i in range(s+1)]
    out=[]
    if B>U[0]:out.append((B-U[0],G+(0,)+xs))
    assert B>=U[0]
    for i,(x,y) in enumerate(zip(xs,ys)):
        assert U[i]*x==U[i+1]*(y+1)
        out+=linear_terms(U[i]-U[i+1],U[i+1],A,G+ys[:i]+(0,)+xs[i+1:])
    out+=linear_terms(U[s]-C,C,A,G+ys)
    assert all(v>0 and len(w)==N and 0<=min(w)<=max(w)<=A for v,w in out)
    return A,out


def normalized_det_poly(m,M,r):
    N=m+M;a=N-r
    p=product_poly(tuple(range(m))+tuple(range(M)))
    q=product_poly((-1,)+tuple(range(a))+tuple(range(1,r)))
    return [comb(N,m)*x-comb(N,r-1)*y for x,y in zip(p,q)]


def verify_terms(terms,N,A):
    p=[0]*(N+1)
    for v,w in terms:
        assert v>0 and len(w)==N and all(0<=a<=A for a in w)
        for i,c in enumerate(product_poly(w)):p[i]+=v*c
    return p


def compositions(n,h):
    if h==1:
        if n>=1:yield (n,)
        return
    for k in range(1,n-h+2):
        for tail in compositions(n-k,h-1):yield (k,)+tail


def shapes(n):
    for h in range(1,n+1):
        for w in compositions(n,h):
            for d in product(*(range(max(0,b-a),b) for a,b in zip(w,w[1:]))):
                mu=[0]*h
                for i in reversed(range(h-1)):mu[i]=mu[i+1]+d[i]
                lam=tuple(x+y for x,y in zip(mu,w))
                if lam[0]>=h:yield lam,tuple(mu)


def verify_certs(path):
    lines=iter(Path(path).read_text().splitlines());seen=set();counts=[]
    for n in range(1,9):
        c=u=0
        for l,m in shapes(n):
            c+=1;vals=tuple(factorial(n)*order(l,m,t) for t in range(n+1))
            key=(l[0],vals)
            if key in seen:continue
            seen.add(key);u+=1
            terms=[]
            for item in next(lines).split():
                v,w=item.split(':');terms.append((int(v),tuple(map(int,w))))
            p=verify_terms(terms,n,l[0])
            assert all(evaluate(p,t)==v for t,v in enumerate(vals))
        counts.append((c,u))
    assert next(lines,None) is None
    assert counts==[(1,1),(1,1),(3,2),(5,4),(13,7),(26,15),(65,31),(137,69)]
    print('Independent Kreweras determinant certificate replay:',counts,'PASS',flush=True)


@lru_cache(None)
def basis(N,A):
    # N! binom(t,k) under t=A*z/(1-z), multiplied by (1-z)^N.
    out=[]; p=[1]; fact=factorial(N)
    for k in range(N+1):
        q=mul(p,[(-1)**j*comb(N-k,j) for j in range(N-k+1)])
        out.append([x*(fact//factorial(k)) for x in q])
        p=mul(p,[-k,A+k])
    return out


def cone_coeff(lam,mu,A):
    N=sum(lam)-sum(mu);d=[order(lam,mu,t) for t in range(N+1)]
    out=[0]*(N+1)
    for q in basis(N,A):
        for i,b in enumerate(q):out[i]+=d[0]*b
        d=[y-x for x,y in zip(d,d[1:])]
    return out


def height(lam,mu):
    D={}
    for i,(l,m) in enumerate(zip(lam,mu)):
        for j in range(m+1,l+1):D[i,j]=1+max(D.get((i-1,j),0),D.get((i,j-1),0))
    return max(D.values())


def scan(lo,hi):
    for n in range(lo,hi+1):
        c=0
        for l,m in shapes(n):
            c+=1;A=max(l[0],height(l,m)-1)
            H=cone_coeff(l,m,A)
            assert min(H)>=0,(l,m,A,H)
        print('Repaired REAL cone scan',n,c,'PASS',flush=True)


def main():
    p=argparse.ArgumentParser();p.add_argument('--certs');p.add_argument('--scan',nargs=2,type=int)
    args=p.parse_args()
    if args.certs:verify_certs(args.certs)
    count=0
    for M in range(1,16):
        for m in range(1,M+1):
            for r in range(1,m+1):
                A,W=witness(m,M,r);N=m+M
                f=verify_terms(W,N,A)
                assert f==normalized_det_poly(m,M,r)
                l=(N-r,M);mu=(M-r,0)
                assert all(evaluate(f,t)==factorial(N)*order(l,mu,t) for t in range(N+1))
                count+=1
    print('Two-row exact polynomial and determinant witnesses:',count,'PASS',flush=True)
    # Original counterexample and stronger six-cell height-only obstruction.
    assert cone_coeff((3,3,3),(0,0,0),3)==[0,36288,190512,340200,233604,44226,-13608,-4536,0,0]
    l,m=(5,3),(2,0)
    assert height(l,m)==3
    assert cone_coeff(l,m,2)==[0,48,184,584,424,-24,0]
    R=[(1,(0,0,0)),(1,(0,0,2)),(6,(0,0,3)),(1,(0,1,1)),(9,(1,1,1)),(1,(1,1,3))]
    assert mul(product_poly((0,1,2)),verify_terms(R,3,3))==normalized_det_poly(3,3,1)
    print('Six-cell minimal shift 3, not height-1=2: exact cone separator and integer witness PASS')
    if args.scan:scan(*args.scan)

if __name__=='__main__':main()
