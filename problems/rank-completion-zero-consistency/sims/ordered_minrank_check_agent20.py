"""Exact diagnostics for ordered sparse support and clique strip criterion.
No external dependencies. Rank tests run in several prime fields.
Graph enumeration independently tests all possible supports of a row normal.
"""
from itertools import combinations
from fractions import Fraction
import random


def rank(A,p):
    if not A or not A[0]: return 0
    a=[list(row) for row in A]; m=len(a);n=len(a[0]);r=0
    for j in range(n):
        i=next((i for i in range(r,m) if a[i][j]%p),None)
        if i is None:continue
        a[r],a[i]=a[i],a[r];z=pow(a[r][j]%p,-1,p)
        a[r]=[(v*z)%p for v in a[r]]
        for i in range(r+1,m):
            c=a[i][j]%p
            if c:a[i]=[(x-c*y)%p for x,y in zip(a[i],a[r])]
        r+=1
        if r==m:break
    return r


def ordered_basis_tests():
    rng=random.Random(20261204);total=deficient=0
    for p in (2,3,7,101):
        for case in range(160):
            n=rng.randrange(2,23);k=rng.randrange(1,min(n,7)+1)
            # Sparse random factorization, conditioned separately on nonzero diagonal.
            U=[];V=[]
            for i in range(n):
                u=[0 if rng.randrange(3)==0 else rng.randrange(p) for _ in range(k)]
                if not any(u):u[rng.randrange(k)]=1
                v=[rng.randrange(p) for _ in range(k)]
                j=next(j for j in range(k) if u[j])
                v[j]=(v[j]+(1-sum(x*y for x,y in zip(u,v)))*pow(u[j],-1,p))%p
                U.append(u);V.append(v)
            M=[[sum(x*y for x,y in zip(u,v))%p for v in V] for u in U]
            assert all(M[i][i]==1 for i in range(n))
            C=[];R=[]
            for j in range(n):
                if rank([[M[i][c] for c in C+[j]] for i in range(n)],p)>len(C):C.append(j)
            for i in reversed(range(n)):
                if rank([M[r] for r in R+[i]],p)>len(R):R.append(i)
            assert len(C)==len(R)==rank(M,p)<=k
            for i in range(n):
                for j in range(i+1):
                    ri=[r for r in R if r>=i];cj=[c for c in C if c<=j]
                    P=[[M[r][c] for c in cj] for r in ri]
                    P0=[[M[r][c] for c in cj]+[M[r][j]] for r in ri]+[[M[i][c] for c in cj]+[0]]
                    d=rank(P,p);d0=rank(P0,p)
                    assert d0-d==int(M[i][j]!=0),(p,n,k,i,j)
                    total+=1;deficient+=int(d<min(len(ri),len(cj)))
    print(f'ordered pivot rank-difference: {total} exact cells; {deficient} rank-deficient cross pivots')


def obs(adj,i,j): return i==j or (i>j and (adj[i]>>j)&1)


def clique(adj,I): return all((adj[i]>>j)&1 for i,j in combinations(I,2))


def strip_bad_independent(adj,I):
    # A full-support complex normal on a subset T exists iff no coordinate
    # axis lies in the span of columns fully observed on T. In this pattern
    # those columns are constant-one or the constant-one plus first unit.
    # Enumerate ALL normal supports, not just the predicted whole clique.
    for r in range(1,len(I)+1):
        for T in combinations(I,r):
            if r==1:continue # positive observed diagonal excludes support 1
            cols=[[2 if i==j else 1 for i in T] for j in range(len(adj)) if all(obs(adj,i,j) for i in T)]
            # exact rank over Q via small integer patterns; rank of each of
            # the at most two distinct positive vectors is checked mod 101.
            A=[list(v) for v in set(map(tuple,cols))]
            s=rank(A,101)
            if all(rank(A+[[int(j==h) for j in range(r)]],101)>s for h in range(r)):
                return False
    return True


def positive_strip_certificate(adj,I):
    r=len(I);n=len(adj);M=[[Fraction(2 if i==j else 1) if obs(adj,i,j) else None for j in range(n)] for i in I]
    for a,b in combinations(range(r),2):
        if not (adj[I[a]]>>I[b])&1:
            for j in range(n):
                x,y=M[a][j],M[b][j]
                assert x is None or y is None or x==y
                M[a][j]=M[b][j]=x if x is not None else (y if y is not None else Fraction(1))
            return True
    for j in range(n):
        if M[1][j] is None:
            for l in range(r):
                if l!=1 and M[l][j] is None:M[l][j]=Fraction(1)
            M[1][j]=sum(M[l][j] for l in range(r) if l!=1)/r
        else:
            miss=[l for l in range(r) if l!=1 and M[l][j] is None]
            left=r*M[1][j]-sum(M[l][j] for l in range(r) if l!=1 and M[l][j] is not None)
            if miss:
                assert left>0
                for l in miss:M[l][j]=left/len(miss)
            else:assert left==0
        assert all(M[l][j]>0 for l in range(r))
        assert r*M[1][j]==sum(M[l][j] for l in range(r) if l!=1)
    return True


def graph_tests():
    rng=random.Random(20261204);graphs=strips=rectangles=certs=0
    for n in range(2,8):
        edges=list(combinations(range(n),2));m=len(edges)
        masks=range(1<<m) if n<=5 else rng.sample(range(1<<m),min(1200,1<<m))
        subsets={r:list(combinations(range(n),r)) for r in range(2,n+1)}
        for mask in masks:
            adj=[0]*n
            for b,(i,j) in enumerate(edges):
                if (mask>>b)&1:adj[i]|=1<<j;adj[j]|=1<<i
            rev=[sum(((adj[n-1-i]>>(n-1-j))&1)<<j for j in range(n)) for i in range(n)]
            graphs+=1
            for r,sets in subsets.items():
                rb={};cb={}
                for I in sets:
                    bad=strip_bad_independent(adj,I)
                    expect=clique(adj,I) and any(all((adj[j]>>i)&1 for i in I) for j in range(I[0]))
                    assert bad==expect,(n,mask,I)
                    rb[I]=bad;strips+=1
                    if not bad:assert positive_strip_certificate(adj,I);certs+=1
                    J=tuple(sorted(n-1-i for i in I))
                    cb[I]=strip_bad_independent(rev,J)
                    assert cb[I]==(clique(adj,I) and any(all((adj[j]>>i)&1 for i in I) for j in range(I[-1]+1,n)))
                    strips+=1
                violates=False
                for I in sets:
                    for J in sets:
                        if not all(obs(adj,i,j) for i in I for j in J):continue
                        singular=(r>=3 or not set(I)&set(J))
                        rectangles+=1
                        if singular and rb[I] and cb[J]:violates=True
                h=4 if r==2 else 2*r-1
                assert violates==any(clique(adj,I) for I in combinations(range(n),h)),(n,mask,r)
                assert any(rb.values())==any(clique(adj,I) for I in combinations(range(n),r+1)),(n,mask,r)
    print(f'clique criterion: {graphs} graphs, {strips} exact normal-support strip tests, {certs} positive certificates, {rectangles} observed rectangles')


if __name__=='__main__':
    ordered_basis_tests()
    graph_tests()
    print('PASS')
