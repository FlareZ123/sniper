#!/usr/bin/env python3
"""Literal symplectic/orthogonal matrix and subgroup-space checks.
Companion to extraspecial-source-transition-agent89.md; requires NumPy and
check_kernel_rank89.py in the same directory. No group algebra CAS.
"""
from itertools import product, combinations
from math import comb
from collections import defaultdict, Counter
import numpy as np
from check_kernel_rank89 import rankmod, vp, heis


def gl(n,p):
    z=1
    for i in range(n): z*=p**n-p**i
    return z


def gauss(n,k,p):
    z=1
    for i in range(k): z*=p**n-p**i
    return z//gl(k,p)


def symp_matrix(m,p):
    A=np.zeros((2*m,2*m),dtype=np.int64)
    for i in range(m): A[2*i,2*i+1]=1; A[2*i+1,2*i]=-1
    return A%p


def qval(v,eps):
    v=np.asarray(v)
    z=np.sum(v[...,::2]*v[...,1::2],axis=-1)
    if eps==-1: z=z+v[...,-2]+v[...,-1]
    return z%2


def subspaces(d,p):
    for k in range(d+1):
        for piv in combinations(range(d),k):
            free=[(i,j) for i in range(k) for j in range(piv[i]+1,d) if j not in piv]
            for vals in product(range(p),repeat=len(free)):
                B=np.zeros((k,d),dtype=np.int64)
                for i,j in enumerate(piv): B[i,j]=1
                for (i,j),v in zip(free,vals): B[i,j]=v
                yield B


def independent_rows(B,p):
    if not len(B): return np.asarray(B)
    C=[]; r=0
    for v in B:
        C1=C+[v]
        if rankmod(np.asarray(C1),p)>r:
            C=C1; r+=1
    return np.asarray(C,dtype=np.int64).reshape(-1,B.shape[1])


def split(B,J,p):
    C=[v.copy() for v in B]; pairs=[]
    while C:
        hit=next(((i,j) for i in range(len(C)) for j in range(i+1,len(C)) if C[i]@J@C[j]%p),None)
        if hit is None: break
        i,j=hit; u=C[i]; v=C[j]*pow(int(u@J@C[j]%p),-1,p)%p
        C=[(x-int(x@J@v%p)*u+int(x@J@u%p)*v)%p for l,x in enumerate(C) if l not in (i,j)]
        pairs.append((u,v))
    return pairs,C


def orbit_formula(B,J,p,eps=None):
    m=len(J)//2; pairs,R=split(B,J,p); a=len(pairs); b=m-a; h=len(R)
    if p!=2: return m*m-b*b+comb(h,2)
    f=lambda n:n*(n-1)+1 if n else 0
    eps_L=(-1)**sum(int(qval(u,eps)*qval(v,eps)) for u,v in pairs)
    eps0=eps*eps_L
    if not h: g=0
    elif any(qval(v,eps) for v in R): g=b-1+comb(h-1,2)
    else: g=comb(h,2)+int(h==b and eps0==1)
    return f(m)-f(b)+g


def isometries(m,p,eps=None):
    d=2*m; J=symp_matrix(m,p); V=np.array(list(product(range(p),repeat=d)),dtype=np.int64)
    W=V@J@V.T%p
    Q=qval(V,eps) if eps is not None else None
    result=[]
    def walk(C,frame):
        if len(frame)==d:
            result.append(V[frame].T); return
        want=int(eps==-1 and len(frame)==d-2) if eps is not None else 0
        for i in C:
            if i==0 or (Q is not None and Q[i]!=want): continue
            D=C[W[i,C]==1]
            if Q is not None: D=D[Q[D]==want]
            for j in D:
                C1=C[(W[i,C]==0)&(W[j,C]==0)]
                walk(C1,frame+[i,j])
    walk(np.arange(len(V)),[])
    return np.asarray(result)


def fixed_count(G,B,p):
    if not len(B): return len(G)
    return int(np.count_nonzero(np.all(np.einsum('gij,kj->gki',G,B)%p==B,axis=(1,2))))


def direct_orbit_checks(m,p,eps=None):
    d=2*m; J=symp_matrix(m,p); G=isometries(m,p,eps)
    c0=m*m if p!=2 else m*(m-1)+1
    assert vp(len(G),p)==c0
    reps={}; spaces=list(subspaces(d,p))
    for B in spaces:
        pairs,R=split(B,J,p)
        a,h=len(pairs),len(R)
        if eps is None: key=(a,h)
        else: key=(a,h,(-1)**sum(int(qval(x,eps)*qval(y,eps)) for x,y in pairs),bool(any(qval(v,eps) for v in R)))
        reps.setdefault(key,B)
    count=0
    for B in reps.values():
        f=fixed_count(G,B,p); assert f and len(G)%f==0
        assert vp(len(G)//f,p)==orbit_formula(B,J,p,eps),(m,p,eps,B,f)
        count+=1
    if p!=2:
        u=np.zeros((1,d),dtype=np.int64); u[0,0]=1
        Gu=G[np.all(G[:,:,0]==u[0],axis=1)]; assert vp(len(Gu),p)==c0
        # All subspaces are small enough here; directly fix u and U.
        for B in spaces:
            Bu=independent_rows(np.vstack([B,u]),p)
            f=fixed_count(Gu,B,p)
            assert vp(len(Gu)//f,p)==orbit_formula(Bu,J,p)
            count+=1
    print(f'Literal isometries: p={p}, m={m}, eps={eps}, group={len(G)}, spaces={len(spaces)}, orbit checks={count}: PASS',flush=True)
    return count,len(G)


def witnesses(m,p,eps=None,high=False):
    d=2*m; J=symp_matrix(m,p); types=defaultdict(Counter); checks=0
    u=np.zeros((1,d),dtype=np.int64); u[0,0]=1
    for W in subspaces(d,p):
        k=len(W); j=d-k; pairs,R=split(W,J,p)
        power_nonzero=(any(qval(v,eps) for v in W) if p==2 else bool(high and np.any(W@J@u.T%p)))
        dK=k+int(not pairs and not power_nonzero)
        types[j][dK]+=1
        # Use the actual annihilator U: enumerate a basis of W^perp.
        U=independent_rows(np.array([v for v in product(range(p),repeat=d) if not np.any(W@J@v%p)],dtype=np.int64),p)
        if high: U=independent_rows(np.vstack([U,u]),p)
        av=orbit_formula(U,J,p,eps)
        if j: assert av>=j-1
        if m>=2:
            for t in (1,max(1,p-1),p,p*p):
                q=p**j; delta=max(((dK-1)*t+q-1)//q,0)
                if k: delta=max(delta,k*((t+q-1)//q)-t//q)
                assert av+delta>=d-2
                if t<p: assert av+delta>=d-1
                checks+=1
    for j in range(d+1): assert sum(types[j].values())==gauss(d,j,p)
    vals={}
    for j in range(1,min(3,m+1)+1):
        for a in (1,2,3):
            r=a*p**j; total=0
            for i in range(j+1):
                for k,ct in types[i].items():
                    total+=gauss(j,i,p)*ct*gl(i,p)*p**(r+a*p**(j-i)*(k-1))
            val=vp(total,p); vals[j,a]=val
            if j<m: assert val==r+a*(d-j-1)+comb(j,2)
            if m==2 and j==2 and a==1: assert val==r+(2 if p==2 else 3)
            if m==1 and p!=2:
                if j==2 and not high: assert val==r+1
                if j==1 and high: assert val==r+1
            checks+=1
    print(f'Kernel and regular witness checks: p={p}, m={m}, eps={eps}, high={high}, cases={checks}, val(p)={vals[1,1]}, val(p^2)={vals.get((2,1))}: PASS',flush=True)
    return checks


def stable_ideal_checks(p):
    G=heis(p); n=G.n; T=G.T
    x,y=G.gens; z=G.comm(x,y)
    e=np.eye(n,dtype=np.int64); one=e[0]
    def mul(a,b):
        c=np.zeros(n,dtype=np.int64)
        for i in np.flatnonzero(a):
            for j in np.flatnonzero(b): c[T[i][j]]+=a[i]*b[j]
        return c%p
    def powers(a):
        vals=[one]
        for _ in range(p): vals.append(mul(vals[-1],a))
        return vals
    X,Y,Z=[powers((e[a]-one)%p) for a in (x,y,z)]
    tau=[0]*n
    tg=[x,T[y][x]]
    for b,g,i in G.tree: tau[b]=T[tau[g]][tg[i]]
    assert len(set(tau))==n
    assert all(tau[T[a][b]]==T[tau[a]][tau[b]] for a in range(n) for b in G.gens)
    inv=np.argsort(tau)
    checks=0
    for v in (range(n+1) if p==3 else sorted(set([0,1,n-1,n]+list(range(0,n+1,7))))):
        a,b=divmod(v,p*p); gens=[]
        if a: gens.append(Z[p-a])
        if b:
            c,d=divmod(b,p)
            if c: gens.append(mul(Z[p-a-1],X[p-c]))
            if d: gens.append(mul(mul(Z[p-a-1],X[p-c-1]),Y[p-d]))
        if not gens: continue
        rows=np.array([mul(e[g],w) for g in range(n) for w in gens])
        assert rankmod(rows,p)==v,(p,v)
        assert rankmod(np.vstack([rows,rows[:,inv]]),p)==v,(p,v)
        checks+=1
    print(f'Tau-stable ideal rank and invariance: p={p}, cases={checks}: PASS',flush=True)
    return checks


def main():
    no=ng=0
    for m,p,eps in ((1,3,None),(2,3,None),(2,2,1),(2,2,-1),(3,2,1),(3,2,-1)):
        a,b=direct_orbit_checks(m,p,eps); no+=a; ng+=b
    nw=0
    for m,p,eps,high in ((1,3,None,False),(1,3,None,True),(2,3,None,False),(2,3,None,True),(2,2,1,False),(2,2,-1,False),(3,2,1,False),(3,2,-1,False)):
        nw+=witnesses(m,p,eps,high)
    ni=stable_ideal_checks(3)+stable_ideal_checks(5)
    print(f'PASS: {ng} literal isometries, {no} exact orbit valuations, {nw} kernel and witness checks, {ni} invariant ideal dimensions')

if __name__=='__main__': main()
