#!/usr/bin/env python3
"""Exact all-index rational identity + finite source-edge injection diagnostics."""
from itertools import combinations, product, permutations
from collections import Counter
from functools import lru_cache
import sympy as S


def verify_identity():
    # a=q^d, z=q^s, s=2u-v. Treat all four symbols as independent.
    q, a, z, s = S.symbols('q a z s')
    r = q-1
    def Q(power, j):
        return S.prod((power/q**i-1)/(q**(i+1)-1) for i in range(j))
    def bracket(power):
        return (power-1)/(q-1)
    def elem(start, length, n, k):
        return sum((-1)**(k-j)*S.binomial(n-j,k-j).expand(func=True)
                   * start**j*q**(j*(j-1)//2)*Q(length,j)
                   for j in range(k+1))
    def ratio(j):
        return S.prod((z/q**i-1)/(a*q**(i+1)-1) for i in range(j))
    def direct(k):
        return sum(a**j*q**(j*(j-1)//2)*(a*z/q**h)**(j-h)*ratio(j)
                   *Q(a*q**j,h)*Q(z/q**j,h)*q**(h*(h-1)//2)
                   *S.prod(q**i-1 for i in range(1,h+1))*Q(a*q**j,j-h)
                   *elem(a*q**j,z/q**j,s-j,k-j)
                   for j in range(k+1) for h in range(j+1))
    def candidate(k):
        return sum((a*z)**j*q**(-j*(j+1)//2)*Q(z,j)
                   *elem(a*a*z,z/q**j,s-j,k-j) for j in range(k+1))
    R = r*a*a*z/q*bracket(a*z/q)*bracket(z)*bracket(z/q)/bracket(a*q)
    C = (a*z/q + bracket(a*z/q**2)*(a*z+a*z/q**2)
         + bracket(z/q**2)*(a*a*z+a*z/q**2)
         - bracket(a*z/q)*(a*z/q+a*z/q**2)-(s-2))
    for k in range(4):
        diff = direct(k)-candidate(k)
        if k == 2:
            diff -= R
        if k == 3:
            diff -= R*C + r*(q+1)*(a*z)**4/q**7*Q(z,2)
        # Fixed common denominator; exact polynomial coefficient comparison,
        # not evaluation at finitely many q or indices.
        den = 6*q**32*S.prod(a*q**j-1 for j in range(1,4))*S.prod(q**j-1 for j in range(1,4))**3
        numer = S.cancel(den*diff)
        assert S.Poly(numer,q,a,z,s).is_zero, (k,numer)
    print('PASS four exact rational identities in independent q,a,z,s')


# A path is its tuple of visited vertices; source long edges skip columns.
@lru_cache(None)
def paths(u, v, j=0):
    """Ordinary steps, with optional initial length-j rise-j source edge."""
    d=v-u
    if j>u or d<0 or d>u-j:
        return ()
    out=[]
    for double in combinations(range(u-j), d):
        double=set(double)
        x,y=-u,0
        p=[(x,y)]
        if j:
            x+=j; y+=j; p.append((x,y))
        for t in range(u-j):
            x+=1; y+=1+(t in double);p.append((x,y))
        out.append(tuple(p))
    return tuple(out)


def disjoint(family):
    seen=set()
    for p in family:
        if seen.intersection(p): return False
        seen.update(p)
    return True


def families(H,J):
    return [P for P in product(*(paths(h,j) for h,j in zip(H,J))) if disjoint(P)]


def verify_long3():
    negative=0; images=set()
    # Bound diagnostic only; analytic proof handles arbitrary sources.
    for m in range(2,4):
        for H in combinations(range(1,7),m):
            for i,u in enumerate(H):
                if u<3 or i==0 or H[i-1]!=u-1: continue
                for J in combinations(range(1,13),m):
                    # Only possible negative permutation swaps adjacent ranks.
                    K=list(J);K[i],K[i-1]=K[i-1],K[i]
                    opts=[paths(h,v,3 if k==i else 0) for k,(h,v) in enumerate(zip(H,K))]
                    for F in product(*opts):
                        if not disjoint(F):continue
                        P,Q=F[i],F[i-1];t=-u
                        assert Q[:3]==((t+1,0),(t+2,2),(t+3,4))
                        assert P[:2]==((t,0),(t+3,3))
                        G=list(F)
                        G[i]=((t,0),(t+2,2),(t+3,4))+Q[3:]
                        G[i-1]=((t+1,0),(t+2,1),(t+3,3))+P[2:]
                        assert disjoint(G)
                        assert tuple(p[-1][1] for p in G)==J
                        key=(H,J,i,tuple(G))
                        assert key not in images
                        images.add(key);negative+=1
    print('PASS long3 injection:',negative,'negative families, distinct sorted images')


def verify_denominator():
    negative=0; images=set()
    for m in range(1,4):
        lists=list(combinations(range(1,7),m))
        for I,J in product(lists,repeat=2):
            M=tuple(min(i,j) for i,j in zip(I,J))
            assign=tuple(0 if i<=j else 1 for i,j in zip(I,J))
            for p,k in enumerate(M):
                h=k-1
                if h<1 or (p and M[p-1]>=h):continue
                H=list(M);H[p]=h;H=tuple(H)
                idx=[tuple(i for i in range(m) if i==p or assign[i]!=a) for a in range(2)]
                As=[I,J];Hs=[tuple(H[i] for i in inds) for inds in idx]
                Js=[tuple(As[a][i] for i in inds) for a,inds in enumerate(idx)]
                at=[inds.index(p) for inds in idx]
                for pair in product(families(Hs[0],Js[0]),families(Hs[1],Js[1])):
                    if not all(pair[a][at[a]][1]==(-h+1,2) for a in range(2)):continue
                    G=[list(F) for F in pair]
                    a=assign[p];b=1-a
                    P=G[a][at[a]];Q=G[b][at[b]]
                    # On the assigned side, the old path has exactly one double,
                    # so after inserting a leading unit step it is the equal pivot.
                    piv=((-k,0),(-h,1))+P[1:]
                    assert tuple(y for x,y in piv)==tuple(range(k+1))
                    G[a][at[a]]=piv
                    assert disjoint(G[a])
                    del G[a][at[a]]
                    # Other side gets the reserved special length-two source edge.
                    G[b][at[b]]=((-k,0),)+Q[1:]
                    assert disjoint(G[b])
                    key=(I,J,p,tuple(tuple(F) for F in G))
                    assert key not in images
                    images.add(key);negative+=1
    print('PASS denominator injection:',negative,'negative families, distinct reserved images')


if __name__=='__main__':
    verify_identity()
    verify_long3()
    verify_denominator()
