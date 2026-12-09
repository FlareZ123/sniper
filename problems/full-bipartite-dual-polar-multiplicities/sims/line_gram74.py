#!/usr/bin/env python3
"""Exact all-layer restriction Gram ranks via digit types and endpoint blocks."""
from itertools import product
from functools import lru_cache
from math import comb,prod
import argparse
from line_rank74 import bounded
from line_layers74 import local_types,type_closure,rank_layers


def params(p,f,fam):
    q=p**(2*f if 'hermitian' in fam else f)
    return q,{'symplectic':(q,),'parabolic':(q,),'elliptic':(q,q),
              'hermitian-even':(p**f,),'hermitian-odd':(p**f,q)}[fam]


def digits(a,p,f):return tuple(a//p**t%p for t in range(f))


def caps(e,p,f,fam):
    a=digits(e[0],p,f)
    if fam=='parabolic':return a
    if fam=='symplectic':return tuple((1 if p==2 else 2)*x for x in a)
    if fam=='elliptic':return tuple(x+y for x,y in zip(a,digits(e[1],p,f)))
    if fam=='hermitian-even':return a+a
    if fam=='hermitian-odd':return tuple(x+y for x,y in zip(a+a,digits(e[1],p,2*f)))
    raise ValueError(fam)


@lru_cache(None)
def types(n,i,p,c):
    seeds=tuple(sorted({tuple(a+s*(p-1) for a in A) for A in local_types(i,p,c) for s in range(n-i+1)}))
    return type_closure(n,p,seeds)


@lru_cache(None)
def interior_types(m,p,g):
    """Coefficients of (prod_t(1+z_t+...+z_t^(p-1))-1-prod z_t^(p-1))^m."""
    out=[]
    for B in product(range(m*(p-1)+1),repeat=g):
        c=0
        for a in range(m+1):
            d=bounded(a,p)
            for k in range(m-a+1):
                b=tuple(x-k*(p-1) for x in B)
                if all(0<=x<len(d) for x in b):
                    c+=(-1)**(m-a)*comb(m,a)*comb(m-a,k)*prod(d[x] for x in b)
        assert c>=0
        if c:out.append((B,c))
    assert sum(c for B,c in out)==(p**g-2)**m
    return tuple(out)


def labels(pattern,sizes,other=False):
    return tuple(product(*( (0,s-1) if e is None else (s-1-e if other else e,) for e,s in zip(pattern,sizes))))


def data_pair(e,e1,sizes):
    return prod(1 if a==b==0 else -1 if a+b==s-1 else 0 for a,b,s in zip(e,e1,sizes))


def rank_residual(D,F,p):
    """Eliminate local columns, returning rank and residual central rows."""
    d=len(D[0]) if D else 0;A=[list(a)+list(b) for a,b in zip(D,F)];r=0
    for j in range(d):
        k=next((k for k in range(r,len(A)) if A[k][j]%p),None)
        if k is None:continue
        A[k],A[r]=A[r],A[k];z=pow(A[r][j]%p,-1,p);A[r]=[x*z%p for x in A[r]]
        for k in range(r+1,len(A)):
            if A[k][j]%p:
                z=A[k][j];A[k]=[(x-z*y)%p for x,y in zip(A[k],A[r])]
        r+=1
    return r,[a[d:] for a in A[r:]]


def rank(A,p):return rank_residual(A,[[] for _ in A],p)[0]


def endpoint_rank(R,C,sizes,n,m,p,check=False):
    r=n-m;kappa=(-1)**(n+1)
    def corr(e,e1):return int(m==0 and not any(e) and not any(e1))
    if r==0:return rank([[kappa*data_pair(e,e1,sizes) for e1 in C[0]] for e in R[0]],p)
    central=[(r,e1) for e1 in C[r]]+[(0,e1) for e1 in C[0]]
    res=[];total=0
    for k in range(r+1):
        F=[]
        for e in R[k]:
            row=[]
            for t,e1 in central:
                J=kappa*data_pair(e,e1,sizes)
                a=J*int(k+t==r)
                if t==r and e not in R[0]:a-=(-1)**k*J
                if t==0:a+=(-1)**k*corr(e,e1)
                row.append(a%p)
            F.append(row)
        if k in (0,r):res.extend(F)
        else:
            D=[[kappa*data_pair(e,e1,sizes) for e1 in C[r-k]] for e in R[k]]
            rk,rest=rank_residual(D,F,p);total+=comb(r,k)*rk;res.extend(rest)
    total+=rank(res,p)
    if check:
        full=(1<<r)-1
        rows=[(S,e) for S in range(full+1) for e in R[S.bit_count()]]
        cols=[(T,e) for T in range(full+1) for e in C[T.bit_count()]]
        A=[[kappa*int(S|T==full)*data_pair(e,e1,sizes)+int(S==T==0)*corr(e,e1) for T,e1 in cols] for S,e in rows]
        assert rank(A,p)==total,(n,m,p,R,C,rank(A,p),total)
    return total


def gram_rank(n,i,j,p,f,fam,check=False):
    q,sizes=params(p,f,fam);g=2*f if 'hermitian' in fam else f
    allpatterns=product(*((None,)+tuple(range(1,s-1)) for s in sizes));total=0
    it=[interior_types(m,p,g) for m in range(n+1)]
    for pat in allpatterns:
        rl=labels(pat,sizes);cl=labels(pat,sizes,True)
        rt={e:types(n,i,p,caps(e,p,f,fam)) for e in rl}
        ct={e:types(n,j,p,caps(e,p,f,fam)) for e in cl}
        for m in range(n+1):
            r=n-m
            for B,count in it[m]:
                B1=tuple(m*(p-1)-a for a in B)
                R=[tuple(e for e in rl if tuple(a+k*(p-1) for a in B) in rt[e]) for k in range(r+1)]
                C=[tuple(e for e in cl if tuple(a+k*(p-1) for a in B1) in ct[e]) for k in range(r+1)]
                # Endpoint levels are initial segments, except missing empty for nonconstant labels.
                if check:
                    for L,es in ((R,rl),(C,cl)):
                        for e in es:
                            S=[k for k,v in enumerate(L) if e in v]
                            if S:assert S==list(range(0 if m or not any(e) else 1,S[-1]+1)),(m,e,S)
                total+=comb(n,m)*count*endpoint_rank(R,C,sizes,n,m,p,check)
    return total


def table(n,p,f,fam,check=False):
    R=[[gram_rank(n,i,j,p,f,fam,check) for j in range(1,n+1)] for i in range(1,n+1)]
    assert R==[list(a) for a in zip(*R)]
    assert R[0]==[rank_layers(n,i,p,f,fam) for i in range(1,n+1)]
    print(n,p,f,fam,R,flush=True)
    return R


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--tests',action='store_true');ap.add_argument('--n',type=int,default=3);ap.add_argument('--p',type=int,default=3);ap.add_argument('--f',type=int,default=1);ap.add_argument('--family',default='symplectic');a=ap.parse_args()
    if a.tests:
        N=0
        for n in (2,3,4):
            for p,f in ((2,1),(3,1),(2,2)):
                for fam in ('symplectic','parabolic','elliptic','hermitian-even','hermitian-odd'):
                    if (f==2 and 'hermitian' in fam) or (n==4 and p==3 and fam=='hermitian-odd'):continue
                    table(n,p,f,fam,True);N+=1
        print('PASS',N,'complete Gram tables and expanded endpoint comparisons')
    else:table(a.n,a.p,a.f,a.family)
