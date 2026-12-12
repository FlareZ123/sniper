#!/usr/bin/env python3
"""Exact small relation-space and divided-power diagnostics (A44).

p=2 is used only for the alternating-space combinatorics, not as a
nonabelian exponent-2 group model. The group-count test uses odd p=3.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, product
from math import gcd, factorial
from random import Random

# Binary finite linear algebra, canonical RREF with ascending pivot index.
def basis(xs):
    a = {}
    for x in xs:
        for j in sorted(a):
            if x >> j & 1:
                x ^= a[j]
        if x:
            j = (x & -x).bit_length()-1
            for i in list(a):
                if a[i] >> j & 1:
                    a[i] ^= x
            a[j] = x
    return tuple(a[j] for j in sorted(a))


def span(B):
    s = [0]
    for b in B:
        s += [x ^ b for x in s]
    return s


@lru_cache(None)
def subspaces(d):
    out = []
    for r in range(d+1):
        for piv in combinations(range(d),r):
            slots = [(i,j) for i in range(r) for j in range(piv[i]+1,d) if j not in piv]
            for bits in range(1<<len(slots)):
                rows = [1<<j for j in piv]
                for k,(i,j) in enumerate(slots):
                    if bits>>k&1:
                        rows[i] |= 1<<j
                out.append(tuple(rows))
    assert len(out) == len(set(out))
    return tuple(out)


@lru_cache(None)
def pairs(d):
    return tuple(combinations(range(d),2))


def wedge(x,y,d):
    return sum((((x>>i&1)*(y>>j&1)) ^ ((x>>j&1)*(y>>i&1)))<<k
               for k,(i,j) in enumerate(pairs(d)))


def lin(x,cols):
    y = 0
    while x:
        b = x&-x
        y ^= cols[b.bit_length()-1]
        x ^= b
    return y


def exterior(cols,d):
    return tuple(wedge(cols[i],cols[j],d) for i,j in pairs(len(cols)))


def support(K,d):
    cols = []
    for x in K:
        c = [0]*d
        for k,(i,j) in enumerate(pairs(d)):
            if x>>k&1:
                c[i] ^= 1<<j
                c[j] ^= 1<<i
        cols.extend(c)
    return basis(cols)


def induced(Kset,S,d):
    E = exterior(S,d)
    return basis(x for x in range(1<<len(E)) if lin(x,E) in Kset)


@lru_cache(None)
def GL(d):
    out = [()]
    for _ in range(d):
        out = [a+(x,) for a in out for x in range(1,1<<d) if x not in span(a)]
    return tuple(out)


@lru_cache(None)
def exterior_GL(d):
    return tuple(exterior(g,d) for g in GL(d))


canon_cache = {}
aut = {}

def typ(d,K):
    K = basis(K)
    key = d,K
    if key not in canon_cache:
        orb = Counter(basis(lin(x,E) for x in K) for E in exterior_GL(d))
        t = d,min(orb)
        aut[t] = orb[K]
        assert len(orb)*aut[t] == len(GL(d))
        for B in orb:
            canon_cache[d,B] = t
    return canon_cache[key]


EMPTY = (0,())
aut[EMPTY] = 1
A = 4

@lru_cache(None)
def tsum(t,u):
    d,K = t; e,L = u
    n = d+e
    i = exterior(tuple(1<<j for j in range(d)),n)
    j = exterior(tuple(1<<(d+k) for k in range(e)),n)
    return typ(n,basis([lin(x,i) for x in K]+[lin(x,j) for x in L]))


def clean(z,M=0):
    return {t:(v%M if M else v) for t,v in z.items() if (v%M if M else v)}


def mul(x,y,M=0):
    z = Counter()
    for t,a in x.items():
        for u,b in y.items():
            if t[0]+u[0]<=A:
                z[tsum(t,u)] += a*b
    return clean(z,M)


ONE = {EMPTY:1}

def inverse(z,M=0):
    assert z.get(EMPTY)==1
    w = {t:-v for t,v in z.items() if t!=EMPTY}
    out = Counter(ONE); poww = ONE
    for _ in range(A):
        poww = mul(poww,w,M)
        out.update(poww)
    inv = clean(out,M)
    assert mul(z,inv,M)==ONE
    return inv


def power(z,n,M=0):
    if n<0:
        return power(inverse(z,M),-n,M)
    out=ONE
    while n:
        if n&1:
            out=mul(out,z,M)
        z=mul(z,z,M); n//=2
    return out


def mu(k):
    return (-1)**k * 2**(k*(k-1)//2)


def profile(d,K):
    z=Counter(ONE); KS=set(span(K))
    for S in subspaces(d):
        e=len(S)
        if not 0<e<=A:
            continue
        L=induced(KS,S,d)
        if len(support(L,e))==e:
            z[typ(e,L)]+=1
    return dict(z)


@lru_cache(None)
def Z(t):
    return profile(*t)


@lru_cache(None)
def Y(t):
    d,K=t; KS=set(span(K)); y=ONE
    for S in subspaces(d):
        L=induced(KS,S,d)
        y=mul(y,power(Z(typ(len(S),L)),mu(d-len(S))))
    return y


def all_types():
    full=set()
    for d in range(2,A+1):
        for K in subspaces(len(pairs(d))):
            if len(support(K,d))==d:
                full.add(typ(d,K))
    decomp={tsum(t,u) for t in full for u in full if t[0]+u[0]<=A}
    return full,full-decomp,decomp


def weighted(z,M):
    return clean({t:aut[t]*v for t,v in z.items()},M)


def factors(n):
    out={}; p=2
    while p*p<=n:
        while n%p==0:
            out[p]=out.get(p,0)+1; n//=p
        p+=1
    if n>1:
        out[n]=out.get(n,0)+1
    return out


def raw_order(M,L):
    n=1
    for ell,k in factors(M).items():
        q=L; a=0
        while q>=ell:
            q//=ell; a+=1
        n*=ell**(k+a)
    return n


def check_orders(full,ind,decomp):
    count=0
    for t in full:
        y=Y(t)
        if t in decomp:
            assert y==ONE
            continue
        assert all(u==EMPTY or u[0]>=t[0] for u in y)
        assert y[t]==1
        for u,v in y.items():
            if u!=EMPTY:
                assert (v*aut[u])%aut[t]==0
        for M in range(2,26):
            L=A//t[0]; n=raw_order(M,L)
            assert power(y,n,M)==ONE
            for ell in factors(n):
                assert power(y,n//ell,M)!=ONE
            n=M//gcd(M,aut[t])
            assert weighted(power(y,n,M),M)==ONE
            for ell in factors(n):
                assert weighted(power(y,n//ell,M),M)!=ONE
            count+=1
    return count


def check_profiles(ind):
    rng=Random(4412); count=0
    for d in range(2,7):
        for _ in range(5):
            K=basis(rng.randrange(1<<len(pairs(d))) for j in range(rng.randrange(1,5)))
            z=profile(d,K)
            ans=ONE
            for t in ind:
                ans=mul(ans,power(Y(t),z.get(t,0)))
            assert ans==z,(d,K,ans,z)
            count+=1
    return count

# Odd-p actual relation-map and free-extension check, using a=3,d=3.
def vecs(p,d):
    return list(product(range(p),repeat=d))


def rank_p(rows,p,d):
    A=[list(x) for x in rows]; k=0
    for j in range(d):
        i=next((i for i in range(k,len(A)) if A[i][j]%p),None)
        if i is None:
            continue
        A[i],A[k]=A[k],A[i]
        t=pow(A[k][j]%p,-1,p)
        A[k]=[t*x%p for x in A[k]]
        for i in range(len(A)):
            if i!=k:
                t=A[i][j]%p; A[i]=[(x-t*y)%p for x,y in zip(A[i],A[k])]
        k+=1
    return tuple(tuple(x) for x in A[:k])


def subspaces_p(p,d):
    out=[]
    for r in range(d+1):
        for piv in combinations(range(d),r):
            slots=[(i,j) for i in range(r) for j in range(piv[i]+1,d) if j not in piv]
            for vals in product(range(p),repeat=len(slots)):
                rows=[[int(j==i) for j in range(d)] for i in piv]
                for (i,j),v in zip(slots,vals): rows[i][j]=v
                out.append(tuple(tuple(x) for x in rows))
    return out


def wedge_p(x,y,p):
    return tuple((x[i]*y[j]-x[j]*y[i])%p for i,j in pairs(len(x)))


def ext_p(cols,p):
    return [wedge_p(cols[i],cols[j],p) for i,j in pairs(len(cols))]


def lin_p(x,cols,p,d):
    return tuple(sum(a*b[j] for a,b in zip(x,cols))%p for j in range(d))


def support_p(K,p,d):
    rows=[]
    for A in K:
        C=[[0]*d for i in range(d)]
        for v,(i,j) in zip(A,pairs(d)):
            C[i][j]=v;C[j][i]=-v
        rows+=C
    return rank_p(rows,p,d)


def count_maps(p,a,K,d,T,injective=False):
    t=len(pairs(d)); TK=set(lin_p(x,T,p,t) for x in vecs(p,len(T)))
    n=0
    for cols in product(vecs(p,d),repeat=a):
        if injective and len(rank_p(cols,p,d))!=a:
            continue
        E=ext_p(cols,p)
        if all(lin_p(x,E,p,t) in TK for x in K): n+=1
    return n


def quotient(p,a,L):
    # Standard projection modulo the row-reduced kernel L.
    piv=[next(i for i,x in enumerate(v) if x) for v in L]
    free=[j for j in range(a) if j not in piv]
    out=[]
    for i in range(a):
        v=[int(i==j) for j in range(a)]
        for j,row in zip(piv,L):
            t=v[j];v=[(x-t*y)%p for x,y in zip(v,row)]
        out.append(tuple(v[j] for j in free))
    return out


def check_kernel(p=3):
    a=d=3;t=len(pairs(d));count=0
    sources=[(),((1,0,0),),((1,0,0),(0,1,0)),((1,0,0),(0,1,0),(0,0,1))]
    targets=[(),((1,0,0),),((1,0,0),(0,1,0)),((1,0,0),(0,1,0),(0,0,1))]
    for K,T in product(sources,targets):
        literal=count_maps(p,a,K,d,T)
        TK=set(lin_p(x,T,p,t) for x in vecs(p,len(T)))
        ans=0
        for L in subspaces_p(p,a):
            e=a-len(L); Q=quotient(p,a,L); E=ext_p(Q,p)
            KL=rank_p([lin_p(x,E,p,len(pairs(e))) for x in K],p,len(pairs(e)))
            S=support_p(KL,p,e); b=len(S)
            # Coordinates of KL inside its actual support S.
            ES=ext_p(S,p); pre={lin_p(x,ES,p,len(pairs(e))):x for x in vecs(p,len(ES))}
            KS=tuple(pre[x] for x in KL)
            n=0
            # Independently enumerate each possible full-support image of S.
            for U in subspaces_p(p,d):
                if len(U)!=b: continue
                EU=ext_p(U,p)
                KU=rank_p([x for x in vecs(p,len(EU)) if lin_p(x,EU,p,t) in TK],p,len(EU))
                if len(support_p(KU,p,b))==b:
                    n+=count_maps(p,b,KS,b,KU,injective=True)
            for j in range(b,e): n*=p**d-p**j
            ans+=n
        assert ans==literal,(K,T,ans,literal)
        count+=1
    return count

if __name__=='__main__':
    full,ind,decomp=all_types()
    print('binary full-support / indecomposable / decomposable types through dimension 4:',len(full),len(ind),len(decomp),flush=True)
    print('raw and weighted generator orders and automorphism divisibility:',check_orders(full,ind,decomp),flush=True)
    print('literal arbitrary ambient relation profiles from connected factors:',check_profiles(ind),flush=True)
    print('odd-p literal kernel/support hom-map identities:',check_kernel(),flush=True)
