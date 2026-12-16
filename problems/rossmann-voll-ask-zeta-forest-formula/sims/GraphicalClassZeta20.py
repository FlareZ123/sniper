#!/usr/bin/env python3
"""Independent exact diagnostics for A20's graphical-group class-zeta proofs.
Uses only the Python 3 standard library. The manuscript, not this finite
suite, proves the unbounded statements.
"""
from fractions import Fraction as Q
from itertools import combinations, product
from collections import Counter
from random import Random


def graphs(n):
    pairs = tuple(combinations(range(n), 2))
    for mask in range(1 << len(pairs)):
        yield (n, tuple(e for i,e in enumerate(pairs) if mask >> i & 1))


def root(par, i):
    while par[i] != i:
        par[i] = par[par[i]]
        i = par[i]
    return i


def rank_tree(G, b):
    """Maximum-weight spanning tree on G + universal root, minus sum(b)."""
    n,E=G
    es=[(b[i]+b[j],i,j) for i,j in E]+[(b[i],i,n) for i in range(n)]
    par=list(range(n+1)); w=0; cnt=0
    for z,i,j in sorted(es,reverse=True):
        a,c=root(par,i),root(par,j)
        if a!=c:
            par[a]=c; w+=z; cnt+=1
    assert cnt==n
    return w-sum(b)


def rank_forest_brute(G,b):
    """Enumerate all ordinary forests and optimize their roots separately."""
    n,E=G; best=0
    for mask in range(1 << len(E)):
        par=list(range(n)); w=0
        for i,(u,v) in enumerate(E):
            if mask>>i & 1:
                a,c=root(par,u),root(par,v)
                if a==c: break
                par[a]=c; w+=b[u]+b[v]
        else:
            maxima={}
            for i,z in enumerate(b):
                j=root(par,i); maxima[j]=max(maxima.get(j,0),z)
            best=max(best,w+sum(maxima.values())-sum(b))
    return best


def valuation(x,p,k):
    v=0
    while v<k and x%p==0:
        x//=p; v+=1
    return v


def comm_matrix(G,x,mod):
    n,E=G; M=[]
    for u,v in E:
        row=[0]*n
        row[u]=(-x[v])%mod; row[v]=x[u]%mod
        M.append(row)
    return M


def rank_local_elimination(G,x,p,k):
    """Smith elimination over Z/p^k, using minimal-valuation pivots.
    This is an independent matrix algorithm, not a graph-forest calculation.
    Returns log_p |image|. It also works for arbitrary unit lifts.
    """
    n,E=G; m=len(E); mod=p**k
    M=comm_matrix(G,x,mod); r=0
    for j in range(min(m,n)):
        a,i0,h0=min((valuation(M[i][h],p,k),i,h)
                   for i in range(j,m) for h in range(j,n))
        if a==k: break
        M[j],M[i0]=M[i0],M[j]
        for row in M: row[j],row[h0]=row[h0],row[j]
        d=p**a; u=M[j][j]//d
        M[j]=[(z*pow(u,-1,mod))%mod for z in M[j]]
        assert M[j][j]==d
        for i in range(j+1,m):
            c=M[i][j]//d
            M[i]=[(z-c*y)%mod for z,y in zip(M[i],M[j])]
            assert M[i][j]==0
        for h in range(j+1,n):
            c=M[j][h]//d
            for i in range(m): M[i][h]=(M[i][h]-c*M[i][j])%mod
        r+=k-a
    return r


def rank_brute_image(G,x,p,k):
    n,E=G; mod=p**k
    im={tuple((x[u]*y[v]-x[v]*y[u])%mod for u,v in E)
        for y in product(range(mod),repeat=n)}
    size=len(im); r=0
    while size>1:
        assert size%p==0; size//=p; r+=1
    return r


def join(G,H):
    n,E=G; h,F=H
    return (n+h,E+tuple((n+i,n+j) for i,j in F)+tuple((i,n+j) for i in range(n) for j in range(h)))


def rank_join_formula(G,H,b,c):
    a,d=max(b),max(c); n=G[0]; h=H[0]
    if a<d: return rank_join_formula(H,G,c,b)
    return h*a+(n-1)*d+rank_tree(G,tuple(max(0,z-d) for z in b))


def mult(q,b):
    ans=1
    for z in b:
        if z: ans*=(q-1)*q**(z-1)
    return ans


def a_coeff(G,q,y,k):
    """Normalized class-size polynomial A_G(q,y;T) coefficient at T^k."""
    return sum(mult(q,b)*(y/Q(q))**rank_tree(G,b)
               for b in product(range(k+1),repeat=G[0]))


def verify_series(G,H,q,y,K):
    n=G[0]; h=H[0]; u=y/Q(q); D=q*y**(n+h-1)
    aa=[a_coeff(G,q,y,k) for k in range(K+1)]
    bb=[a_coeff(H,q,y,k) for k in range(K+1)]
    jj=[a_coeff(join(G,H),q,y,k) for k in range(K+1)]
    for k in range(K+1):
        lhs=jj[k]-(1+D)*(jj[k-1] if k>=1 else 0)+D*(jj[k-2] if k>=2 else 0)
        rhs=-int(k==0)+D*Q(q)**(-n-h)*int(k==1)
        for a,l in ((aa,h),(bb,n)):
            v=u**l; w=D*Q(q)**(-l)
            rhs+=a[k]*v**k
            if k>=1: rhs-=(v+w)*a[k-1]*v**(k-1)
            if k>=2: rhs+=v*w*a[k-2]*v**(k-2)
        assert lhs==rhs,(G,H,q,y,k,lhs,rhs)


def main():
    rng=Random(20261213); C=Counter()
    for n in range(1,5):
        for G in graphs(n):
            for k in (1,2,3):
                for b in product(range(k+1),repeat=n):
                    r=rank_tree(G,b)
                    if k<=2:
                        assert r==rank_forest_brute(G,b); C['forest']+=1
                    for p in (2,3):
                        mod=p**k
                        x=tuple(0 if not z else (p**(k-z)*rng.choice([i for i in range(1,p**z) if i%p]))%mod for z in b)
                        assert r==rank_local_elimination(G,x,p,k); C['smith']+=1
                        if n<=3 and k<=2:
                            assert r==rank_brute_image(G,x,p,k); C['literal_image']+=1
    small=[G for n in range(1,4) for G in graphs(n)]
    for G in small:
        for H in small:
            J=join(G,H)
            for b in product(range(3),repeat=G[0]):
                for c in product(range(3),repeat=H[0]):
                    assert rank_tree(J,b+c)==rank_join_formula(G,H,b,c); C['join_pointwise']+=1
    P4=(4,((0,1),(1,2),(2,3)))
    for _ in range(1000):
        n,h=rng.randrange(1,9),rng.randrange(1,9)
        G=(n,tuple(e for e in combinations(range(n),2) if rng.getrandbits(1)))
        H=(h,tuple(e for e in combinations(range(h),2) if rng.getrandbits(1)))
        b=tuple(rng.randrange(11) for _ in range(n)); c=tuple(rng.randrange(11) for _ in range(h))
        assert rank_tree(join(G,H),b+c)==rank_join_formula(G,H,b,c); C['join_pointwise']+=1
    pairs=[((1,()),(1,())),(P4,(1,())),(P4,(2,((0,1),))),(P4,P4),((3,((0,1),(1,2))),(3,((0,1),)))]
    for G,H in pairs:
        for q,y in ((2,Q(1)),(3,Q(1)),(2,Q(3,2))):
            verify_series(G,H,q,y,2 if G[0]+H[0]>=8 else 3); C['series_pairs']+=1
    print(dict(C))
    print('PASS: all exact diagnostics')


if __name__=='__main__': main()
