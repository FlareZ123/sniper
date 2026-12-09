#!/usr/bin/env python3
"""Exact p-adic cyclic prime quotient digit lifting; Python standard library."""
from itertools import product
from math import comb

def poly(a,p,r,mod):
    dp=[[0]*p for _ in range(r+1)];dp[0][0]=1
    for x,n in enumerate(a):
        if not n:continue
        cs=[comb(n,k)%mod for k in range(min(n,r)+1)]
        for k in range(r,0,-1):
            v=dp[k]
            for j in range(1,min(k,n)+1):
                c=cs[j]
                if c:
                    for y,w in enumerate(dp[k-j]):v[(y+j*x)%p]=(v[(y+j*x)%p]+c*w)%mod
    return dp

def central(dp,p,r,n,mod):
    c=[comb(n,k)%mod for k in range(min(n,r//p)+1)]
    return [[sum(c[j]*dp[k-j*p][y] for j in range(min(k//p,n)+1))%mod for y in range(p)] for k in range(r+1)]

def affine_solutions(rows,rhs,p,budget=None):
    A=[[x%p for x in row]+[y%p] for row,y in zip(rows,rhs)]; piv=[];i=0
    for j in range(p):
        k=next((k for k in range(i,len(A)) if A[k][j]),None)
        if k is None:continue
        A[i],A[k]=A[k],A[i];v=pow(A[i][j],-1,p);A[i]=[x*v%p for x in A[i]]
        for k in range(len(A)):
            if k!=i and A[k][j]:
                v=A[k][j];A[k]=[(x-v*y)%p for x,y in zip(A[k],A[i])]
        piv.append(j);i+=1
    if any(row[-1] for row in A[i:]):return
    free=[j for j in range(p) if j not in piv]
    def bounded(n,b):
        if n==0:
            yield ();return
        for x in range(min(p-1,b)+1):
            for y in bounded(n-1,b-x):yield (x,)+y
    for vs in (product(range(p),repeat=len(free)) if budget is None else bounded(len(free),budget)):
        x=[0]*p
        for j,v in zip(free,vs):x[j]=v
        for k,j in enumerate(piv):x[j]=(A[k][-1]-sum(A[k][h]*x[h] for h in free))%p
        yield tuple(x)

def canonical(c):
    p=len(c)
    return min(tuple(c[(a*x+b)%p] for x in range(p)) for a in range(1,p) for b in range(p))

def digit_lift(m,r,p,verbose=True,initial=None):
    N=comb(m,r);assert N%p==0 and p>=3 and all(p%d for d in range(2,p))
    T=N//p
    reps=set()
    for a in (product(range(p),repeat=p) if initial is None else initial):
        sa=sum(a)
        if sa>m or (m-sa)%p:continue
        C=central(poly(a,p,r,p),p,r,(m-sa)//p,p)[r]
        if all(v==T%p for v in C):reps.add(canonical(a))
    stats=[len(reps)];power=p;sols=set()
    while reps:
        new=set();mod=power*p
        for a in reps:
            B=(m-sum(a))//power
            if B==0:
                C=poly(a,p,r,N+1)[r]
                if all(v==T for v in C):sols.add(a)
                continue
            # Base product with every high digit treated as a central block.
            dp=poly(a,p,r,mod);n=(m-sum(a))//p
            C=central(dp,p,r,n,mod)[r]
            assert all((T-v)%power==0 for v in C)
            Q=central(dp,p,r,n-1,p)
            rows=[[sum((comb(p,j)//p)*Q[r-j][(y-x*j)%p] for j in range(1,min(p-1,r)+1))%p for x in range(p)] for y in range(p)]
            rhs=[((T-v)//power)%p for v in C]
            rows.append([1]*p);rhs.append(B%p)
            for b in affine_solutions(rows,rhs,p,B):
                if sum(b)>B:continue
                aa=tuple(x+power*y for x,y in zip(a,b))
                assert (m-sum(aa))%mod==0
                new.add(canonical(aa))
        power=mod;reps=new;stats.append(len(reps))
        if verbose:print('digit',m,p,power,len(reps),flush=True)
    if verbose:print('RESULT',m,p,stats,'solutions',len(sols),sorted(sols),flush=True)
    return sols,stats


def moment_initial(m,r,p,center=True):
    assert p>=3 and all(p%d for d in range(2,p)) and comb(m,r)%p==0
    T=comb(m,r)//p
    inv=[0]+[pow(i,-1,p) for i in range(1,p)]
    fac=[1]*p
    for k in range(1,p):fac[k]=fac[k-1]*k%p
    # E_h = M_h/h!, H_h = E_h * L_h(z)
    L=[[0]*(r+1)]+[[0]+[((-1)**(a-1)*pow(a,h-1,p))%p for a in range(1,r+1)] for h in range(1,p)]
    F=[[comb(m,a)%p for a in range(r+1)]]+[[0]*(r+1) for h in range(1,p)]
    lin=[[0]*(r+1)]+[[sum(L[h][a]*F[0][j-a] for a in range(1,j+1))%p for j in range(r+1)] for h in range(1,p)]
    E=[m%p]+[0]*(p-1)
    reps=set();nodes=0;leaves=0
    # direct moment inversion modulo p
    I=[[fac[k]*((int(k==0)-int(k==p-1)) if x==0 else (0 if k==0 else -pow(x,-k,p)))%p for k in range(p)] for x in range(p)]
    def rec(k):
        nonlocal nodes,leaves
        nodes+=1
        if k==p:
            leaves+=1
            a=tuple(sum(u*v for u,v in zip(row,E))%p for row in I)
            if sum(a)<=m and (m-sum(a))%p==0:reps.add(canonical(a))
            return
        K=[0]*(r+1)
        for h in range(1,k):
            if not E[h]:continue
            v=h*E[h]*inv[k]%p
            for j in range(1,r+1):K[j]=(K[j]+v*sum(L[h][a]*F[k-h][j-a] for a in range(1,j+1)))%p
        rhs=(((-T*pow(fac[-1],-1,p)) if k==p-1 else 0)-K[r])%p
        a=lin[k][r]
        if a:opts=(rhs*inv[a]%p,)
        elif rhs:return
        else:opts=range(p)
        # Translation is an affine equivalence and allows centering if m is a unit.
        if k==1 and center and m%p:opts=(0,) if 0 in opts else ()
        for e in opts:
            E[k]=e;F[k]=[(x+e*y)%p for x,y in zip(K,lin[k])];rec(k+1)
    rec(1)
    print('moment initial',m,p,'nodes',nodes,'leaves',leaves,'orbits',len(reps),flush=True)
    return reps

