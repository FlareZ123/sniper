#!/usr/bin/env python3
"""Finite diagnostics only for complete residual/Gauss contraction theorem.
No finite computation is an assumption of the manuscript's all-order proof.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import product, combinations, permutations
from math import comb
from random import Random

def rank(a,p):
    a=[list(row) for row in a]; r=0
    if not a:return 0
    for j in range(len(a[0])):
        i=next((i for i in range(r,len(a)) if a[i][j]%p),None)
        if i is None:continue
        a[r],a[i]=a[i],a[r]
        v=pow(a[r][j]%p,-1,p);a[r]=[v*x%p for x in a[r]]
        for i in range(r+1,len(a)):
            v=a[i][j]%p
            if v:a[i]=[(x-v*y)%p for x,y in zip(a[i],a[r])]
        r+=1
        if r==len(a):break
    return r

def gammas(p,n):
    forms=list(product(range(p),repeat=n)); curr={ (1,):1 }; out={n:F(0)}
    old=[()]
    for d in range(1,n):
        new=list(combinations(range(n),d)); idx={a:i for i,a in enumerate(old)}
        terms=[[(idx[tuple(k for k in s if k!=j)],j) for j in s] for s in new]
        nxt=Counter()
        for h,c in curr.items():
            if not any(h):nxt[(0,)*len(new)]+=c*len(forms);continue
            for x in forms:
                z=tuple(sum(h[i]*x[j] for i,j in t)%p for t in terms);nxt[z]+=c
        out[n-d]=F(nxt[(0,)*len(new)],p**(n*d));curr=nxt;old=new
    return out

def residual():
    checks=0
    for p,maxn in [(3,4),(5,3),(7,3)]:
        g={n:gammas(p,n) for n in range(1,maxn+1)};kappa=F(1,p)
        for n in range(2,maxn+1):
            for k in range(2,n):
                d=n-k;rhs=kappa*g[n-1][k-1];survive=F(1)
                for j in range(d-1):
                    h=kappa**(k+j+1);rhs+=(1-kappa)*survive*h*g[n-1][k+j];survive*=1-h
                assert g[n][k]<=rhs;checks+=1
            if n>=4:
                delta=sum(comb(n,j)*(1-kappa)**j*kappa**(n-j) for j in range(4))
                rhs=(kappa+(1-kappa)*delta)*g[n-1][1]+(1-kappa)*(1-delta)*g[n-1][2]+kappa**n
                assert g[n][1]<=rhs;checks+=1
    return checks

def quadratic():
    rng=Random(1706);checks=0
    for p,r,count in [(3,3,27),(3,4,45),(5,3,50),(5,4,40)]:
        forms=list(product(range(p),repeat=r));full=set(range(r))
        Hsets=list(combinations(range(r),r-3));
        for it in range(count):
            H={s:rng.randrange(p) for s in Hsets};U=forms[rng.randrange(len(forms))]
            # Output missing coordinate k; B(x,y)_k=sum H_{rest} x_i y_j.
            b=[[[0 if i==j or k in (i,j) else H[tuple(sorted(full-{k,i,j}))] for j in range(r)] for i in range(r)] for k in range(r)]
            M=[[sum(b[k][i][j]*U[i] for i in range(r))%p for j in range(r)] for k in range(r)]
            h=rank([[b[k][i][j] for i in range(r) for j in range(r)] for k in range(r)],p);s=rank(M,p)
            image={tuple(sum(row[j]*x[j] for j in range(r))%p for row in M) for x in forms}
            assert len(image)==p**s
            hits=0
            for V in forms:
                # Shift B(U,U) lies in image, hence can be omitted from membership.
                q=tuple(sum(b[k][i][j]*V[i]*V[j] for i in range(r) for j in range(r))%p for k in range(r))
                hits+=q in image
            lhs=F(hits,p**(r+s));rhs=F(1,p**(s+1))+F(p-1,p**(h+1))
            assert lhs<=rhs,(p,r,H,U,lhs,rhs);checks+=1
    return checks

def block_rank():
    rng=Random(1729);checks=0
    for p in (3,5,7,11):
        for b in (1,2,3):
            for blocks in (2,3,4):
                n=b*blocks
                for _ in range(30):
                    a=[[0]*n for _ in range(n)]
                    for i in range(n):
                        for j in range(i+1,n):
                            if i//b!=j//b:a[i][j]=a[j][i]=rng.randrange(p)
                    assert not any(map(any,a)) or rank(a,p)>=2;checks+=1
    return checks

def ring_weights():
    from math import gcd
    rng=Random(170617); checks=0
    for m in (9,15,21,25,45):
        for p in (3,5,7):
            if m%p:continue
            for n in (3,4,5):
                ps=list(permutations(range(n-1)))
                def cof(A,i):
                    cols=[j for j in range(n) if j!=i]
                    return sum(prod(A[k][cols[pi[k]]] for k in range(n-1)) for pi in ps)%m
                for _ in range(30):
                    A=[[rng.randrange(m) for j in range(n)] for i in range(n-1)]
                    weights=[rng.randrange(1,p) for j in range(n)]
                    units=[next(u for u in range(1,m) if gcd(u,m)==1 and (u*a)%p==1) for a in weights]
                    inv=pow(prod(units)%m,-1,m)
                    C=[[(A[i][j]*units[j]*(inv if i==0 else 1))%m for j in range(n)] for i in range(n-1)]
                    assert all((cof(C,j)-weights[j]*cof(A,j))%p==0 for j in range(n));checks+=1
    return checks

def charpoly():
    # Exact F3 Fourier norm using zeta^2+zeta+1=0.
    p=3;checks=0
    for n in (2,3):
        g=gammas(p,n)[1];perms=list(permutations(range(n)))
        for k in range(1,n):
            theta=list(product(range(p),repeat=k));counts={(a,t):[0]*p for a in range(1,p) for t in theta}
            for flat in product(range(p),repeat=n*n):
                A=[flat[i*n:(i+1)*n] for i in range(n)]
                per=sum(prod(A[i][pi[i]] for i in range(n)) for pi in perms)%p
                lead=[-sum(A[i][i] for i in range(n))%p]
                if k==2:lead.append(sum(A[i][i]*A[j][j]-A[i][j]*A[j][i] for i in range(n) for j in range(i+1,n))%p)
                for a,t in counts:counts[a,t][(a*per+sum(x*y for x,y in zip(t,lead)))%p]+=1
            for cnt in counts.values():
                a,b,c=cnt;norm=a*a+b*b+c*c-a*b-b*c-c*a
                assert norm<=(g*p**(n*n))**2;checks+=1
    return checks

def prod(xs):
    y=1
    for x in xs:y*=x
    return y

if __name__=='__main__':
    print('PASS residual/field boundary',residual())
    print('PASS exact quadratic-fiber contraction',quadratic())
    print('PASS zero diagonal block rank',block_rank())
    print('PASS composite-ring prime weight normalization',ring_weights())
    print('PASS exact leading characteristic-polynomial Fourier bounds',charpoly())
