#!/usr/bin/env python3
"""Exact coefficient envelope for balanced recursively split tournaments."""
from collections import Counter, defaultdict
from itertools import combinations
from math import comb, factorial, exp, prod
import argparse

S=10**24
RES=(0,1,3)

def quotient_polynomials(qmax):
    out=defaultdict(set)
    for q in range(2,qmax+1):
        edges=list(combinations(range(q),2))
        for mask in range(1<<len(edges)):
            incoming=[0]*q
            for k,(i,j) in enumerate(edges):
                if mask>>k&1: i,j=j,i
                incoming[j] |= 1<<i
            for p in (0,1):
                for par in (0,1):
                    terms=Counter()
                    for e in range(1<<q):
                        k=e.bit_count()
                        if k%2!=par: continue
                        b=sum(1 for i in range(q) if e>>i&1 and (p+(incoming[i]&e).bit_count())%2==0)
                        terms[q-k,b,k-b]+=1
                    assert sum(terms.values())==2**(q-1)
                    out[q,p,par].add(tuple(sorted(terms.items())))
    return out

def envelope(qmax,M):
    polys=quotient_polynomials(qmax)
    mons=[(a,b,k-a-b) for k in range(1,qmax+1) for a in range(k+1) for b in range(k-a+1)]
    C={(0,0,0):[1]+[0]*M}
    for a,b,d in mons:C[a,b,d]=[(S**a if b==d==0 else 0)]+[0]*M
    B=[S]+[0]*M
    for m in range(1,M+1):
        choose=[comb(m,j) for j in range(m+1)]
        for v in mons:
            i=next(i for i,k in enumerate(v) if k)
            w=list(v);w[i]-=1;w=tuple(w)
            C[v][m]=sum(choose[j]*B[j]*C[w][m-j] for j in range(RES[i],m,4))
        if m==1:B[m]=2*S
        elif m%4!=2:
            b=0
            for (q,p,par),ps in polys.items():
                if par!=m%2 or (par and p!=(m-1)//2%2):continue
                den=(q**m-q)*S**(q-1)
                for terms in ps:
                    num=sum(c*C[v][m] for v,c in terms)
                    b=max(b,(num+den-1)//den)
            B[m]=b
        for a,b,d in mons:
            k=a+b+d
            mul=(a if m%4==0 and b==d==0 else 1 if m%4==1 and b==1 and d==0 else 1 if m%4==3 and b==0 and d==1 else 0)
            C[a,b,d][m]+=mul*B[m]*S**(k-1)
    return B,polys

def direct_prefix(qmax, M):
    """Independent occupancy enumeration; no parity-vector polynomial."""
    def compositions(m, q):
        if q == 1:
            yield (m,)
        else:
            for i in range(m+1):
                for tail in compositions(m-i,q-1): yield (i,)+tail
    quotients = {}
    for q in range(2,qmax+1):
        pairs = list(combinations(range(q),2))
        quotients[q] = []
        for mask in range(1<<len(pairs)):
            inc = [[] for _ in range(q)]
            for bit,(i,j) in enumerate(pairs):
                if mask>>bit&1: i,j=j,i
                inc[j].append(i)
            quotients[q].append(inc)
    B = [S,2*S]+[0]*(M-1)
    for m in range(2,M+1):
        if m%4==2: continue
        for q in range(2,qmax+1):
            occupancies = [(rs, factorial(m)//prod(factorial(r) for r in rs)*prod(B[r] for r in rs))
                           for rs in compositions(m,q) if max(rs)<m and all(B[r] for r in rs)]
            den = (q**m-q)*S**(q-1)
            for inc in quotients[q]:
                for p in (0,1):
                    if (m*(m-1)-2*m*p)%4: continue
                    num = 0
                    for rs,w in occupancies:
                        if all((r*(r-1)-2*r*((p-sum(rs[j] for j in inc[i]))%2))%4==0
                               for i,r in enumerate(rs)):
                            num += w
                    B[m] = max(B[m], (num+den-1)//den)
    return B

def report(B,z):
    mass=exp(-z);v=[0.,0.,0.,0.]
    for m,b in enumerate(B):
        v[m%4]+=mass*b/S
        mass*=z/(m+1)
    return v

def poly_value(coeff,x):
    v=0
    for c in reversed(coeff):v=v*x+c
    return v

def grid(B,lo,hi,mesh,cnum,cden,tail_den=10**6):
    M=len(B)-1
    fact=[factorial(i) for i in range(M+1)]
    # b_m <= 6m for all m>=1, from the universal source generating bound.
    # tail <= 6 hi * hi^M/M! / (1-hi/(M+1)).
    assert hi < M+1
    assert 6*hi**(M+1)*(M+1)*tail_den <= fact[M]*(M+1-hi)
    denom=S*mesh**M*fact[M]
    co=[[(B[m]*(mesh**(M-m))*(fact[M]//fact[m]) if m%4==r else 0) for m in range(M+1)] for r in RES]
    # Lower Taylor bound e^(cnum*i/(cden*mesh)).
    E=M
    ed=cden*mesh
    eden=ed**E*fact[E]
    ex=[ed**(E-j)*(fact[E]//fact[j]) for j in range(E+1)]
    worst=0.; at=None
    for i in range(lo*mesh,hi*mesh):
        upper=max(poly_value(cc,i+1) for cc in co)
        lower=poly_value(ex,cnum*i)
        a=2*(upper*tail_den+denom)*eden
        b=lower*denom*tail_den
        assert a<=b,(i,a/b)
        if a/b>worst:worst=a/b;at=i/mesh
    print('GRID PASS',len(range(lo*mesh,hi*mesh)),'intervals; worst ratio',worst,'at',at)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--qmax',type=int,default=5);ap.add_argument('--M',type=int,default=500);ap.add_argument('--grid',action='store_true');args=ap.parse_args()
    B,ps=envelope(args.qmax,args.M)
    print('polynomial counts', {str(k):len(v) for k,v in sorted(ps.items())})
    print('initial B',B[:13])
    assert direct_prefix(args.qmax,min(args.M,9))==B[:min(args.M,9)+1]
    print('DIRECT PREFIX PASS through order',min(args.M,9))
    for z in [3,5,10,12,15,20,25,30,35,40,50,60,80,100,120,150]:print(z,report(B,z))
    if args.grid:grid(B,30,150,50,999,1000)
