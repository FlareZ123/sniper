"""Exact double-cut Fourier support certificates for three odd prime powers.

This is a finite conductor-frontier check, not a search over matrices.
True proves the lower bound using the analytic weighted restriction lemma.
False/None means not certified, never a counterexample.
"""
from itertools import combinations
from math import comb


def phi(p, i):
    return 1 if i == 0 else (p-1)*p**(i-1)


def weighted(Z, X, Y, k, h, zprime=None):
    M, N = X-k+1, Y-h+1
    if M == N:
        if zprime is not None and Z>=5 and M>=Z:
            return (Z+1)*M-Z//zprime
        return (Z+1)*(M-1)+1
    return min(M+Z*N-1, N+Z*M-1)


def antichains(b, c):
    """All antichains in [1,b] x [1,c], each exactly once."""
    for t in range(min(b,c)+1):
        for ii in combinations(range(1,b+1),t):
            for jj in combinations(range(1,c+1),t):
                yield tuple(zip(ii, reversed(jj)))


def no_full_certificate(Z, q, b, r, c, T, max_antichains=1000000,
                        all_residuals=False, zprime=None):
    """Prove rank>=T conditional on absence of the full (b,c) pair."""
    X, Y=q**b,r**c
    if comb(b+c,b)>max_antichains:
        return None,0,[]
    W={(u,v):weighted(Z,X,Y,q**u,r**v,zprime) for u in range(b) for v in range(c)}
    P={(i,j):phi(q,i)*phi(r,j) for i in range(1,b+1) for j in range(1,c+1)}
    visited=0;bad=[]
    for D in antichains(b,c):
        if D == ((b,c),):
            continue
        visited+=1
        cost=sum(P[i,j] for i,j in D)
        if cost>=T:continue
        best=cost
        for (u,v),w in W.items():
            if any(i>u and j>v for i,j in D):continue
            payment=0
            for i,j in D:
                x,y=phi(q,i),phi(r,j)
                payment+=x*y-(x if i>u else y if j>v else 1)
            best=max(best,w+payment)
            if best>=T:break
        if best<T:
            bad.append((D,T-best))
            if not all_residuals:return False,visited,bad
    assert visited==comb(b+c,b)-1
    return not bad,visited,bad


def certificate(A, q, b, r, c, max_antichains=1000000, zprime=None):
    B,C=q**b,r**c
    assert 1<A<B<C
    T=A*B+C-1
    if phi(q,b)*phi(r,c)<T:
        return False,0,[(('full',),T-phi(q,b)*phi(r,c))]
    return no_full_certificate(A,q,b,r,c,T,max_antichains,zprime=zprime)


def joint_certificate(factors, max_antichains=1000000):
    """Each factor is (prime,positive exponent), sorted internally by size."""
    f=sorted(factors,key=lambda pe:pe[0]**pe[1])
    sizes=[p**e for p,e in f]
    A,B,C=sizes
    T=A*B+C-1
    dims=[phi(*pe) for pe in f]
    good=[]; visited=0; proof=[]
    for i,j,k in [(1,2,0),(0,2,1),(0,1,2)]:
        ok,n,bad=no_full_certificate(sizes[k],*f[i],*f[j],T,max_antichains,zprime=f[k][0])
        visited+=n
        w=dims[i]*dims[j]
        if ok:
            good.append((i,j,w))
            proof.append((i,j,n,w))
            if w>=T:
                return True,visited,proof
            for a,b,v in good[:-1]:
                if min(w+v,dims[0]*dims[1]*dims[2])>=T:
                    return True,visited,proof
    return False,visited,proof


def check_payments():
    # All actual support masks on small exponent grids, and all valid cuts.
    # Compute image weights directly by listing residues and restriction maps.
    # One A frequency suffices; disjoint A fibres repeat this exact inequality.
    n=0
    for p,q,b,c in [(3,5,1,2),(3,5,2,1),(3,5,2,2),(5,7,1,1)]:
        X,Y=p**b,q**c
        cells=[(i,j) for i in range(b+1) for j in range(c+1)]
        orbits={}
        from math import gcd
        for i,j in cells:
            orbits[i,j]={(x,y) for x in range(X) for y in range(Y)
                if X//gcd(X,x)==p**i and Y//gcd(Y,y)==q**j}
        for mask in range(1<<len(cells)):
            D=[cell for k,cell in enumerate(cells) if (mask>>k)&1]
            support=set().union(*(orbits[cell] for cell in D)) if D else set()
            for u in range(b):
                for v in range(c):
                    if any(i>u and j>v for i,j in D):continue
                    k,h=p**u,q**v
                    image={(x%(X//k),y%(Y//h)) for x,y in support}
                    W=sum(k if x else h if y else 1 for x,y in image)
                    payment=sum(phi(p,i)*phi(q,j)-(phi(p,i) if i>u else phi(q,j) if j>v else 1)
                                for i,j in D)
                    assert len(support)>=W+payment
                    n+=1
    return n


def theorem_conditions(A,q,b,r,c):
    B,C=q**b,r**c
    H=phi(r,c)
    return (phi(q,b)*H>=A*B+C-1 and H*(q-2)>=A*(q-1)
            and (q-1)*(r-2)>=A*(r-1))


def regressions():
    for b in range(1,8):
        for c in range(1,8):
            ds=list(antichains(b,c))
            assert len(set(ds))==len(ds)==comb(b+c,b)
    payments=check_payments()
    exact=[(9,19,6,5,11),(25,53,3,3,11),(49,101,5,13,9),
           (9,11,2,5,3),(25,13,2,3,5),(81,7,3,19,2),(121,5,4,3,6)]
    for x in exact:
        ok,n,bad=certificate(*x)
        assert ok,(x,n,bad)
        print('exact',x,'rank',x[0]*x[1]**x[2]+x[3]**x[4]-1,'frontiers',n)
    # Four profiles closed only by the sharper equal-effective-size bound in this test.
    sharp=[(121,11,7,3,19,2),(125,5,7,3,19,2),
           (169,13,7,3,19,2),(243,3,7,3,19,2)]
    for A,p,q,b,r,c in sharp:
        assert not certificate(A,q,b,r,c)[0]
        ok,n,bad=certificate(A,q,b,r,c,zprime=p)
        assert ok,(A,p,q,b,r,c,n,bad)
        print('sharp equal',A,q**b,r**c,'rank',A*q**b+r**c-1,'frontiers',n)
    # Exact theorem arithmetic checks, including small h and equal effective sizes.
    primes=[3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97]
    profiles=0; equal=0
    for p in primes[:8]:
        for a in range(1,5):
            A=p**a
            for q in primes:
                if q==p:continue
                for r in primes:
                    if r in (p,q):continue
                    for b in range(1,5):
                        for c in range(1,5):
                            B,C=q**b,r**c
                            if not A<B<C:continue
                            cond=theorem_conditions(A,q,b,r,c)
                            if q-1>=2*A:assert cond
                            if not cond:continue
                            T=A*B+C-1
                            profiles+=1
                            for u in range(b):
                                for v in range(c):
                                    k,h=q**u,r**v
                                    P=phi(r,c)*(phi(q,u)-1)
                                    Q=k*(q-1)*(phi(r,v)-1)
                                    assert P>=A*(k-1) and Q>=A*(h-1)
                                    assert weighted(A,B,C,k,h)+P+Q>=T
                                    equal+=B-k==C-h
    print('PASS literal support-cut payments',payments,'theorem profiles',profiles,'equal-effective cuts',equal)

if __name__=='__main__':
    regressions()
