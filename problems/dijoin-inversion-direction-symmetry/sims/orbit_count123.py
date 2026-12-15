#!/usr/bin/env python3
"""Exact low-dimensional checks for orbit restriction and good-border counts.
All spaces F_2, vectors encoded as bitsets. No external dependencies.
"""
from collections import defaultdict
from itertools import product
from functools import lru_cache
import random


def basis(xs):
    p = {}
    for x in xs:
        while x:
            j = x.bit_length() - 1
            if j in p:
                x ^= p[j]
            else:
                p[j] = x
                for k in p:
                    if k != j and (p[k] >> j) & 1:
                        p[k] ^= x
                break
    return tuple(p[j] for j in sorted(p))


def span(B):
    S = [0]
    for b in B:
        S += [x ^ b for x in S]
    return S


def dim(S):
    assert len(S) and len(S) & (len(S)-1) == 0
    return len(S).bit_length()-1


def dot(x,y):
    return (x & y).bit_count() & 1


def J(x,n):
    return ((x & ((1<<n)-1)) << n) | (x>>n)


def om(x,y,n):
    return dot(J(x,n), y)


def E(x,n):
    return (x >> n) << n


def mat(A,x):
    return sum(dot(r,x)<<i for i,r in enumerate(A))


def perp(S,n):
    B=basis(S)
    return frozenset(x for x in range(1<<(2*n)) if all(not om(x,y,n) for y in B))


def polar_rad(S,n):
    B=basis(S)
    return frozenset(x for x in S if all(not om(x,y,n) for y in B))


@lru_cache(None)
def gaussian(n,k):
    if k<0 or k>n:
        return 0
    if k==0 or k==n:
        return 1
    return gaussian(n-1,k-1)+(1<<k)*gaussian(n-1,k)


@lru_cache(None)
def iso(m,k):
    """Isotropic k-subspaces in symplectic dimension 2m."""
    if k<0 or k>m:
        return 0
    p=q=1
    for i in range(k):
        p*=((1<<(2*m-i))-(1<<i))
        q*=((1<<k)-(1<<i))
    assert p%q==0
    return p//q


@lru_cache(None)
def lag(m):
    return iso(m,m)


@lru_cache(None)
def deg_iso(d,r,k):
    """Isotropic k-subspaces in dimension d, polar radical dimension r."""
    assert 0<=r<=d and (d-r)%2==0
    return sum(gaussian(r,a)*iso((d-r)//2,k-a)*(1<<((r-a)*(k-a)))
               for a in range(min(r,k)+1))


@lru_cache(None)
def avoid(m,d,r):
    """Number of Lagrangians avoiding a fixed subspace of polar type (d,r)."""
    assert 0<=r<=d<=2*m and (d-r)%2==0 and r<=2*m-d, (m,d,r)
    return sum((-1)**k*(1<<(k*(k-1)//2))*deg_iso(d,r,k)*lag(m-k)
               for k in range(min(m,d)+1))


@lru_cache(None)
def lagrangians(n):
    S={frozenset({0})}
    for _ in range(n):
        S={frozenset(U | {u^v for u in U}) for U in S
           for v in perp(U,n)-U}
    assert len(S)==lag(n)
    return tuple(S)


def quotient_reps(S,U):
    """One representative per coset, exact and deterministic."""
    todo=set(S)
    out=[]
    while todo:
        x=min(todo)
        out.append(x)
        todo.difference_update(x^u for u in U)
    return out


def data(n,A,a):
    """A symmetric perturbation matrix, a nonzero marked vector."""
    T=lambda x:J(mat(A,x),n)
    H=perp((a,),n)
    pre={}
    for x in sorted(H):
        for alpha in (0,1):
            y=T(x)^(a if alpha else 0)
            pre[y]=x
    W=frozenset(pre)
    h=lambda u,y:om(u,pre[y]^E(y,n),n)
    assert W==frozenset(span(basis(W))) and a in W
    c=next(x for x in range(1<<(2*n)) if om(a,x,n))
    return T,H,W,h,c


def predicted(n,U,W,h,c,v,a):
    """Total and good-border extensions conditional on K intersection W=U.
    v = T(c) + J(b), where b is the covector of a rotation cut.
    Counts among *all* Lagrangians; graph chart imposes further constraints.
    """
    assert a in W and a not in U
    t=dim(U); m=n-t
    B=basis(U)
    assert all(not om(x,y,n) for x in B for y in B)
    Wp=W&perp(U,n)
    d=dim(Wp)-t; r=dim(polar_rad(Wp,n))-t
    R=frozenset(y for y in U if all(not h(x,y) for x in B))
    total=avoid(m,d,r)
    if not total:
        return 0,0,(0,0,0),dim(R)
    rhs=lambda y:om(c,y,n)^om(v,E(y,n),n)
    if v in W:
        good=total if all(h(v,y)==rhs(y) for y in basis(R)) else 0
        return total,good,None,dim(R)
    if m==0:
        return total,0,(0,0,0),dim(R)
    rad=polar_rad(Wp,n)
    # Count affine solution classes in W/U, then stratify their pairing
    # with Wp/U and its radical. These can be computed by linear ranks,
    # independently of the size of the ambient Lagrangian family.
    counts=[0,0,0]
    for w in quotient_reps(W,U):
        ell=v^w
        if any(om(ell,u,n) for u in B):
            continue
        if any(h(w,y)!=rhs(y) for y in basis(R)):
            continue
        if all(not om(ell,z,n) for z in basis(Wp)):
            counts[0]+=1
        elif all(not om(ell,z,n) for z in basis(rad)):
            counts[1]+=1
        else:
            counts[2]+=1
    types=[(d,r),(d-1,r+1),(d-1,r-1)]
    good=sum(count*avoid(m-1,*ty) for count,ty in zip(counts,types) if count)
    assert good<=total
    return total,good,tuple(counts),dim(R)


def predicted_linear(n,U,W,h,c,v,a):
    """Same count, replacing solution enumeration by three affine ranks."""
    t=dim(U); m=n-t; B=basis(U)
    Wp=W&perp(U,n); d=dim(Wp)-t; rad=polar_rad(Wp,n); r=dim(rad)-t
    R=basis(y for y in U if all(not h(x,y) for x in B))
    total=avoid(m,d,r)
    rhs=lambda y:om(c,y,n)^om(v,E(y,n),n)
    if not total: return 0
    if v in W: return total if all(h(v,y)==rhs(y) for y in R) else 0
    if m==0: return 0
    WB=basis(W)
    equations=[(sum(om(w,u,n)<<i for i,w in enumerate(WB)),om(v,u,n)) for u in B]
    equations += [(sum(h(w,y)<<i for i,w in enumerate(WB)),rhs(y)) for y in R]
    def affine(S):
        eq=equations+[(sum(om(w,z,n)<<i for i,w in enumerate(WB)),om(v,z,n)) for z in basis(S)]
        a1=len(basis(x for x,y in eq)); a2=len(basis(x|(y<<len(WB)) for x,y in eq))
        if a2>a1: return 0
        assert len(WB)-t-a1>=0
        return 1<<(len(WB)-t-a1)
    z=affine(()); q=affine(rad); p=affine(Wp)
    assert 0<=p<=q<=z
    return sum(count*avoid(m-1,*ty) for count,ty in zip((p,q-p,z-q),((d,r),(d-1,r+1),(d-1,r-1))) if count)


def direct(n,K,T,H,c,a,b):
    """Literal enumeration of the linear system, no use of h or W."""
    xs={}
    for x in H:
        for alpha in (0,1):
            y=T(x)^(a if alpha else 0)
            if y in K and x^E(y,n) in K:
                assert x not in xs
                xs[x]=alpha^dot(b,x)
    return dim(xs),not any(xs.values())


def main():
    rng=random.Random(1235358)
    cases=groups=0; shapes=set(); nontrivial=0; strict=0
    for n,reps,rots in [(1,20,4),(2,40,4),(3,30,4),(4,6,3)]:
        N=2*n; Ks=lagrangians(n)
        print('n',n,'Lagrangians',len(Ks),flush=True)
        for rep in range(reps):
            A=[0]*N
            for i in range(N):
                for j in range(i,N):
                    if rng.randrange(2):
                        A[i]|=1<<j; A[j]|=1<<i
            a=rng.randrange(1,1<<N)
            T,H,W,h,c=data(n,A,a)
            for k in range(rots):
                b=rng.randrange(1<<N); v=T(c)^J(b,n)
                counts=defaultdict(lambda:[0,0])
                for K in Ks:
                    if a in K: continue
                    U=K&W
                    z,g=direct(n,K,T,H,c,a,b)
                    R={y for y in U if all(not h(x,y) for x in basis(U))}
                    assert z==n-dim(W)+dim(U)+dim(R),(n,rep,k,z,n-dim(W)+dim(U)+dim(R))
                    counts[U][0]+=1; counts[U][1]+=g; cases+=1
                for U,(tot,g) in counts.items():
                    pt,pg,cs,rd=predicted(n,U,W,h,c,v,a)
                    assert (tot,g)==(pt,pg),(n,rep,k,tot,g,pt,pg,cs,rd)
                    assert pg==predicted_linear(n,U,W,h,c,v,a)
                    if cs is not None: shapes.add(tuple(x>0 for x in cs))
                    groups+=1; nontrivial+=0<g<tot; strict+=g<tot
        print('cumulative:',cases,'literal systems;',groups,'conditional counts;',nontrivial,'strict intermediate;',strict,'strict reductions; types',sorted(shapes),flush=True)

if __name__=='__main__': main()
