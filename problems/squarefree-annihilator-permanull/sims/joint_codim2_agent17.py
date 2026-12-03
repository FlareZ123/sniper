#!/usr/bin/env python3
"""Independent exact product-span tests for the joint codimension-two classification.
Requires numpy; all arithmetic is over a prime field. No random inference in proof.
"""
import itertools as it
import random
import numpy as np


def basis(rows, p, n=None):
    """Row echelon basis; accepts iterable of rows."""
    R = {}
    for row in rows:
        v = np.array(row, dtype=np.int64) % p
        for k, u in R.items():
            if v[k]:
                v = (v - v[k]*u) % p
        nz = np.flatnonzero(v)
        if len(nz):
            k = int(nz[0]); v = v*pow(int(v[k]), -1, p) % p
            R[k] = v
    if not R:
        return np.zeros((0, n or 0), dtype=np.int64)
    return np.array(list(R.values()))


def nullspace(H, p, n):
    R = basis(H, p, n)
    piv = [int(np.flatnonzero(u)[0]) for u in R]
    free = [j for j in range(n) if j not in piv]
    out = []
    for j in free:
        v = np.zeros(n, dtype=np.int64); v[j] = 1
        for k, u in reversed(list(zip(piv, R))):
            v[k] = -int(u @ v) % p
        out.append(v)
    return np.array(out, dtype=np.int64).reshape(-1,n)


def joint_null(S, p):
    """Full exact tensor test by homogeneous product spans in squarefree algebra."""
    n = len(S)
    masks = [list(sum(1<<j for j in J) for J in it.combinations(range(n),d)) for d in range(n+1)]
    U = np.ones((1,1), dtype=np.int64)
    for d, X in enumerate(S):
        dst = {m:i for i,m in enumerate(masks[d+1])}
        add = []
        for j in range(n):
            pairs = [(i,dst[m|(1<<j)]) for i,m in enumerate(masks[d]) if not m&(1<<j)]
            add.append((np.array([a for a,b in pairs], dtype=int),np.array([b for a,b in pairs], dtype=int)))
        def mul():
            for v in X:
                Q = np.zeros((len(U),len(dst)), dtype=np.int64)
                for j,(a,b) in enumerate(add):
                    if v[j]: Q[:,b] += v[j]*U[:,a]
                yield from Q
        # Stream Gaussian elimination, stopping as soon as the full degree is spanned.
        R = {}
        for row in mul():
            v = row % p
            for k,u in R.items():
                if v[k]: v = (v-v[k]*u)%p
            nz = np.flatnonzero(v)
            if len(nz):
                k = int(nz[0]); R[k] = v*pow(int(v[k]),-1,p)%p
                if len(R)==len(dst): break
        if not R: return True
        U = np.array(list(R.values()))
    return False


def classify(S,p):
    n=len(S)
    for j in range(n):
        if all(not X[:,j].any() for X in S): return 'A'
    for a,b in it.combinations(range(n),2):
        V=[basis(X[:,[a,b]],p,2) for X in S]
        V=[X for X in V if len(X)]
        if len(V)<=1: return 'B'
        if len(V)==2 and not ((V[0] @ V[1][:,::-1].T)%p).any(): return 'B'
    if p!=3: return None
    for C in it.combinations(range(n),3):
        V=[basis(X[:,C],p,3) for X in S]
        for i in range(2):
            if len(V[i])!=1 or not V[i][0].all(): continue
            v=V[i][0]; exc=[X for X in V if len(basis(np.vstack([X,v]),p,3))>1]
            if len(exc)<=1:
                a,b,c=v; normal=np.array([b*c,a*c,a*b])
                if all(not ((X@normal)%p).any() for X in exc): return 'C'
    for C in it.combinations(range(n),4):
        W=basis(S[0][:,C],p,4)
        if len(W)!=2: continue
        # Four projectively distinct nonzero coordinate forms over F3.
        forms=[tuple(int(t*pow(int(next(x for x in v if x)), -1,p)%p) for t in v) for v in W.T if v.any()]
        if len(set(forms))!=4: continue
        if all(len(basis(np.vstack([W,X[:,C]]),p,4))==2 for X in S): return 'D'
    return None


def random_H(rng,p,n,rank=2,support=None):
    if support is None: support=list(range(n))
    H=np.zeros((rank,n),dtype=np.int64)
    for i in range(rank):
        for j in support: H[i,j]=rng.randrange(p)
    return H


def test_cases(n,p,count,rng):
    E=np.eye(n,dtype=np.int64)
    Z=[]
    for _ in range(count):
        Z.append(('random', [nullspace(random_H(rng,p,n,rng.choice([1,2,2,2])),p,n) for i in range(n)]))
        Z.append(('sparse', [nullspace(random_H(rng,p,n,2,rng.sample(range(n),rng.randint(2,min(n,4)))),p,n) for i in range(n)]))
    for _ in range(max(2,count//3)):
        # Arbitrary regular chart; all but two slots share pair 0,1. Mixed codims.
        S=[]
        for i in range(n):
            H=random_H(rng,p,n,2)
            if i<n-2: H[:,:2]=np.eye(2,dtype=np.int64)
            S.append(nullspace(H,p,n))
        Z.append(('partial chart',S))
        # Shared zero coordinate, diverse second constraints, rank one included.
        S=[]
        for i in range(n):
            H=np.vstack([E[0],random_H(rng,p,n,1,rng.sample(range(1,n),rng.randint(1,n-1)))])
            S.append(nullspace(H,p,n))
        Z.append(('A',S))
        # Zero pair bulk, a single full exceptional slot or orthogonal nonisotropic lines.
        S=[E[2:].copy() for i in range(n)]
        if rng.randrange(2): S[0]=E.copy()
        else:
            a=rng.randrange(1,p); S[0]=np.vstack([np.array([1,a]+[0]*(n-2)), E[2:]])
            S[1]=np.vstack([np.array([1,-a%p]+[0]*(n-2)), E[2:]])
        Z.append(('B',S))
        # Non-null perturbations of B, with one of two exceptional projections changed.
        T=[E[2:].copy() for i in range(n)]
        T[0]=np.vstack([np.array([1,1]+[0]*(n-2)),E[2:]])
        T[1]=T[0].copy()
        Z.append(('B perturbed',T))
        if p==3:
            v=np.array([1,rng.randrange(1,p),rng.randrange(1,p)]+[0]*(n-3))
            S=[np.vstack([v,E[3:]]) for i in range(n)]
            normal=np.array([v[1]*v[2],v[0]*v[2],v[0]*v[1]]+[0]*(n-3))
            S[0]=nullspace([normal],p,n)
            Z.append(('C',S))
            T=[X.copy() for X in S]; T[1]=S[0].copy(); Z.append(('C perturbed',T))
            W=np.array([[1,0,1,1]+[0]*(n-4)],[0,1,1,2]+[0]*(n-4)])
            S=[np.vstack([W,E[4:]]) for i in range(n)]
            Z.append(('D',S))
            T=[X.copy() for X in S]; T[0]=E.copy(); Z.append(('D perturbed',T))
    for label,S in Z:
        # Randomize slot and coordinate labels and nonzero coordinate scalars.
        rng.shuffle(S); perm=rng.sample(range(n),n); scale=np.array([rng.randrange(1,p) for j in range(n)])
        S=[X[:,perm]*scale%p for X in S]
        typ=classify(S,p); actual=joint_null(S,p)
        assert bool(typ)==actual,(n,p,label,typ,actual,[X.tolist() for X in S])
    return len(Z)


if __name__=='__main__':
    rng=random.Random(916283)
    total=0
    for p,n,count in [(3,8,24),(5,8,24),(7,8,12),(3,9,10),(5,9,8),(3,10,5)]:
        c=test_cases(n,p,count,rng); total+=c; print('PASS',p,n,c,flush=True)
    print('TOTAL',total)
