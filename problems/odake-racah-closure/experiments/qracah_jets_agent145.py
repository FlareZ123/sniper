#!/usr/bin/env python3
"""Exact rational diagnostics for the ordinary q-Racah residual-degree law.
All computations use Fraction; the proof is not based on finite experiments.
"""
from fractions import Fraction as F
from math import prod
import argparse


def mul(p,q,d):
    z=[F(0)]*d
    for i,a in enumerate(p[:d]):
        for j,b in enumerate(q[:d-i]): z[i+j]+=a*b
    return z

def add(p,q): return [a+b for a,b in zip(p,q)]
def neg(p): return [-a for a in p]
def factors(cs,d):
    p=[F(1)]+[F(0)]*(d-1)
    for c in cs: p=mul(p,[F(1),-c],d)
    return p

def divide(p,q,d):
    z=[F(0)]*d
    for i in range(d):
        z[i]=(p[i]-sum(q[j]*z[i-j] for j in range(1,min(i+1,len(q)))))/q[0]
    return z

def coeff_series(q,a,b,c,d,h,j,order):
    t=q**j
    ap=factors([a*t,b*t,c*t,h*t],order)
    cp=[d*x for x in factors([h*t/a,h*t/b,h*t/c,t],order)]
    # (1-h*t^2*y^2)(1-h*q*t^2*y^2), likewise C
    ad=mul([F(1),F(0),-h*t*t],[F(1),F(0),-h*q*t*t],order)
    cd=mul([F(1),F(0),-h*t*t/q],[F(1),F(0),-h*t*t],order)
    A=divide(ap,ad,order); C=divide(cp,cd,order)
    return A,neg(add(A,C)),C

def coeff(q,a,b,c,d,h,y):
    A=prod(1-t*y for t in (a,b,c,h))/((1-h*y*y)*(1-h*q*y*y))
    # At the boundary y=1 the generic downward coefficient is identically zero.
    # Take that parameter continuation even if the displayed formula is 0/0.
    C=F(0) if y==1 else d*prod(1-t*y for t in (h/a,h/b,h/c,F(1)))/((1-h*y*y/q)*(1-h*y*y))
    return A,-A-C,C

def jets(q,a,b,c,d,h,L):
    dim=L
    allc={j:coeff_series(q,a,b,c,d,h,j,dim) for j in range(-L,L+1)}
    p={0:[F(1)]+[F(0)]*(dim-1)}
    moments=[]
    for _ in range(L):
        nxt={}
        for j,weight in p.items():
            for k,entry in zip((1,0,-1),allc[j]):
                nxt[j+k]=add(nxt.get(j+k,[F(0)]*dim),mul(weight,entry,dim))
        p=nxt; moments.append(p[0])
    return [list(row) for row in zip(*moments)]

def solve(mat,t):
    M=[list(row)+[v] for row,v in zip(mat,t)]
    n=len(M)
    for k in range(n):
        pivot=next((i for i in range(k,n) if M[i][k]),None)
        if pivot is None: raise ValueError('singular')
        M[k],M[pivot]=M[pivot],M[k]
        v=M[k][k]; M[k]=[x/v for x in M[k]]
        for i in range(n):
            if i!=k and M[i][k]:
                v=M[i][k];M[i]=[x-v*y for x,y in zip(M[i],M[k])]
    return [r[-1] for r in M]

def energy(q,h,n): return q**(-n)+h*q**n-1-h

def coefficients(q,a,b,c,d,h,N,n,X):
    # The actual finite recurrence matrix: each path stays in 0..N.
    p={n:F(1)}; result={}
    for s in X:
        nxt={}
        for j,v in p.items():
            if not v: continue
            for k,w in zip((1,0,-1),coeff(q,a,b,c,d,h,q**j)):
                if 0<=j+k<=N:
                    nxt[j+k]=nxt.get(j+k,F(0))+v*w
        p=nxt
        for j,v in p.items(): result[j]=result.get(j,F(0))+s*v
    return result

def interpolate(xs,ys):
    d=len(xs); result=[F(0)]*d
    # Newton divided differences, then expansion.
    dd=ys[:]
    for k in range(1,d):
        for i in range(d-1,k-1,-1): dd[i]=(dd[i]-dd[i-1])/(xs[i]-xs[i-k])
    p=[F(1)]+[F(0)]*(d-1)
    for i in range(d):
        result=add(result,[dd[i]*v for v in p]); p=mul(p,[-xs[i],F(1)],d)
    return result

def polyeval(p,x):
    s=F(0)
    for v in reversed(p): s=s*x+v
    return s

def degree(p): return max((i for i,v in enumerate(p) if v),default=-1)

def residual_values(q,a,b,c,d,h,N,L,X):
    xs=[energy(q,h,n) for n in range(N+1)]; ys=[]
    for n,z in enumerate(xs):
        D=prod(z-energy(q,h,n+k) for k in range(-L,L+1) if k)
        ys.append(D*coefficients(q,a,b,c,d,h,N,n,X).get(n,F(0)))
    return xs,ys

def monic_dual(q,a,b,c,d,h,L,z):
    """Dual H swaps d and h; use monic polynomials, no A-prefix division."""
    fs=[F(1)]; aa=F(0)
    for j in range(2*L):
        A,B,C=coeff(q,a,b,c,h,d,q**j)
        fs.append((z-B)*fs[-1]-(aa*C*fs[-2] if j else 0))
        aa=A
    return fs

def lagrange_all(q,a,b,c,d,h,L,n,X):
    """Evaluate Lagrange filter in monic dual basis by recurrence.
    This computes all 2L+1 padded coefficients without spectral matrix powers.
    """
    z=energy(q,h,n); ks=list(range(-L,L+1)); nodes=[energy(q,h,n+k) for k in ks]
    # connection from monomials to monic dual polynomials
    dim=2*L+1; p=[F(1)]+[F(0)]*(dim-1); moments=[]
    fs=monic_dual(q,a,b,c,d,h,L,z)
    Xj=[polyeval([F(0)]+X,(q**(-j)-1)*(1-d*q**j)) for j in range(dim)]
    hcoeff=[coeff(q,a,b,c,h,d,q**j) for j in range(dim)]
    for j in range(dim):
        moments.append(sum(u*v*x for u,v,x in zip(p,fs,Xj)))
        if j==dim-1: break
        nextp=[F(0)]*dim
        for i in range(j+1):
            nextp[i+1]+=p[i]
            nextp[i]+=p[i]*hcoeff[i][1]
            if i: nextp[i-1]+=p[i]*hcoeff[i-1][0]*hcoeff[i][2]
        p=nextp
    results={}
    for k,t in zip(ks,nodes):
        P=[F(1)]+[F(0)]*(dim-1)
        D=F(1)
        for u in nodes:
            if u!=t: P=mul(P,[-u,F(1)],dim); D*=t-u
        results[n+k]=sum(x*y for x,y in zip(P,moments))/D
    return results

def run(L):
    q=F(1,2); N=2*L+2; a=q**(-N); d=F(1,2**(L+3)+1); c=d; b=d*d/a; h=a*b*c/d/q
    assert 0<a*b<d<1 and q*d<c<1 and h<q**(2*L-1)
    J=jets(q,a,b,c,d,h,L)
    # Two square jet matrices certify both rank and the exact degree-L condition.
    solve(J,[F(0)]*L)
    if L>1: solve([row[:-1] for row in J[:-1]],[F(0)]*(L-1))
    cases=[]
    for m in range(L):
        v=[F(0)]*L;v[m]=F(1)
        X=solve(J,v)
        if not X[-1]:
            v[-1]+=1; X=solve(J,v)
        assert X[-1] and [sum(j*x for j,x in zip(row,X)) for row in J][:m+1]==[F(0)]*m+[F(1)]
        xs,ys=residual_values(q,a,b,c,d,h,N,L,X)
        P=interpolate(xs[:2*L+1],ys[:2*L+1])
        assert degree(P)==2*L-m,(L,m,degree(P))
        assert all(polyeval(P,x)==y for x,y in zip(xs,ys))
        # For small examples, independently validate the dual-basis Lagrange formula on every finite column.
        if L<=4:
            for n in range(N+1):
                exact=coefficients(q,a,b,c,d,h,N,n,X)
                pred=lagrange_all(q,a,b,c,d,h,L,n,X)
                assert all(pred[j]==exact.get(j,F(0)) for j in pred),(L,m,n)
        cases.append(degree(P))
        if L==3 and m==2:
            print('L3 maximal drop witness parameters q,a,b,c,d,h =',q,a,b,c,d,h,flush=True)
            # normalize to monic for compact exact output
            print('L3 monic X coefficients (eta,eta^2,eta^3) =',[str(x/X[-1]) for x in X],flush=True)
    print(f'L={L}, N={N}: exact residual degrees {cases}; all {L*(N+1)} grid values verified',flush=True)

def replay_a19():
    q=F(1,2); N=4; a=F(16); b=F(1,1024); c=F(3,4); d=F(1,2); h=F(3,64); X=[F(13,6),F(1)]
    xs,ys=residual_values(q,a,b,c,d,h,N,2,X); P=interpolate(xs,ys)
    expected=[F(-315*x,137438953472) for x in [-15745018575,-32256873920,-1242828537856,47336914944,0]]
    assert P==expected
    for n in range(N+1):
        exact=coefficients(q,a,b,c,d,h,N,n,X); pred=lagrange_all(q,a,b,c,d,h,2,n,X)
        assert all(pred[j]==exact.get(j,F(0)) for j in pred)
    print('A19 cubic counterexample: exact I coefficients and all padded recurrence entries agree',flush=True)

if __name__=='__main__':
    replay_a19()
    p=argparse.ArgumentParser();p.add_argument('--max-L',type=int,default=5);a=p.parse_args()
    for L in range(1,a.max_L+1): run(L)
