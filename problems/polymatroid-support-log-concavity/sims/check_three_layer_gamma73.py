#!/usr/bin/env python3
"""Exact certificates for three-layer preorder gamma ULC and Sturm obstruction."""
from math import comb, factorial
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ
import sympy as sp
import argparse

def choose(n, k):
    return comb(n, k) if 0 <= k <= n else 0

def gamma(a, b, c, k):
    return sum(choose(a,p)*choose(c,q)*choose(b,k-p)*choose(b-k+p,k-q)
               for p in range(max(0,k-b),k+1)
               for q in range(max(0,k-b),k+1)
               if p+q >= k and 2*k-p-q <= b)

def scaled_gammas(b, A, C, R):
    Ap, Cp = [R.one], [R.one]
    for j in range(1,b+1):
        Ap.append(Ap[-1]*(A-j+1))
        Cp.append(Cp[-1]*(C-j+1))
    out = []
    for k in range(b+1):
        f, P = factorial(k), R.zero
        for p in range(max(0,k-b),k+1):
            for q in range(max(0,k-b),k+1):
                if p+q >= k and 2*k-p-q <= b:
                    w=choose(b,k-p)*choose(b-k+p,k-q)*(f//factorial(p))*(f//factorial(q))
                    P += w*Ap[p]*Cp[q]
        out.append(P)
    return out

def margin(G,k,r):
    return (k+1)*(r-k)*G[k]**2-k*(r-k+1)*G[k-1]*G[k+1]

def verify_middle(b):
    U,x=ring('x',ZZ)
    B,x2,y=ring('x,y',ZZ)
    checked=terms=finite=0
    mincoef=None
    for d in range(b):
        amin=max(1,(b-d+1)//2)
        A=x+amin
        C=A+d
        r=A+(b+d)//2
        G=scaled_gammas(b,A,C,U)
        for k in range(1,b):
            P=margin(G,k,r)
            assert all(v>=0 for v in P.values()), (b,d,k)
            checked+=1
            terms+=len(P)
            if P:
                m=min(P.values())
                mincoef=m if mincoef is None else min(mincoef,m)
    A=x2+1
    C=A+b+y
    r=A+b
    G=scaled_gammas(b,A,C,B)
    for k in range(1,b):
        P=margin(G,k,r)
        assert all(v>=0 for v in P.values()), (b,'unbounded',k)
        checked+=1
        terms+=len(P)
        if P:
            m=min(P.values())
            mincoef=m if mincoef is None else min(mincoef,m)
    for a in range(1,b):
        for c in range(a,b-a):
            r=a+c
            v=[gamma(a,b,c,k) for k in range(r+1)]
            for k in range(1,r):
                assert k*(r-k)*v[k]**2 >= (k+1)*(r-k+1)*v[k-1]*v[k+1], (a,b,c,k)
                finite+=1
    return checked,terms,mincoef,finite

def verify_outer(r):
    R,x=ring('x',ZZ)
    B=x+r
    bp=[R.one]
    for k in range(1,r+1):
        bp.append(bp[-1]*(B-k+1))
    count=terms=0
    mincoef=None
    for a in range(1,r//2+1):
        c=r-a
        G=[]
        for k in range(r+1):
            f,P=factorial(k),R.zero
            for p in range(min(a,k)+1):
                for q in range(max(0,k-p),min(c,k)+1):
                    w=comb(a,p)*comb(c,q)*(f//factorial(k-p))*(f//factorial(k-q))
                    P+=w*bp[2*k-p-q]
            G.append(P)
        for k in range(1,r):
            P=margin(G,k,r)
            assert all(v>=0 for v in P.values()), (a,c,k)
            count+=1
            terms+=len(P)
            if P:
                m=min(P.values())
                mincoef=m if mincoef is None else min(mincoef,m)
    return count,terms,mincoef

def sturm_census(limit):
    z=sp.symbols('z')
    total=0
    bad=[]
    for n in range(3,limit+1):
        for a in range(1,n-1):
            for b in range(1,n-a):
                c=n-a-b
                if a>c:
                    continue
                r=min(n//2,a+b,a+c,b+c)
                v=[gamma(a,b,c,k) for k in range(r+1)]
                assert v[-1]>0
                p=sp.Poly.from_list(v[::-1],gens=z)
                roots=sum(m*f.count_roots(-sp.oo,0) for f,m in p.sqf_list()[1])
                total+=1
                if roots<p.degree():
                    bad.append((n,a,b,c,roots,p.degree()))
    if limit==25:
        assert total==1222 and bad==[(25,9,6,10,10,12)], (total,bad)
    v=[gamma(9,6,10,k) for k in range(13)]
    assert v==[1,204,10125,186060,1538910,6316272,13539120,15536160,9553140,3022210,450675,26484,395]
    seq=sp.Poly.from_list(v[::-1],gens=z).sturm()
    signs_minus=''.join('+' if sp.sign(f.LC())*(-1)**f.degree()>0 else '-' for f in seq)
    signs_zero=''.join('+' if f.eval(0)>0 else '-' if f.eval(0)<0 else '0' for f in seq)
    assert [f.degree() for f in seq]==list(range(12,-1,-1))
    assert signs_minus=='+-+-+-+-++-+-' and signs_zero=='+++++++++----'
    return total,bad,signs_minus,signs_zero

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--middle',type=int,default=28)
    p.add_argument('--outer',type=int,default=30)
    p.add_argument('--sturm',type=int,default=25)
    args=p.parse_args()
    for b in range(2,args.middle+1):
        print('middle',b,verify_middle(b),flush=True)
    for r in range(2,args.outer+1):
        print('outer',r,verify_outer(r),flush=True)
    print('Sturm:',sturm_census(args.sturm),flush=True)
    print('All exact checks passed.')
