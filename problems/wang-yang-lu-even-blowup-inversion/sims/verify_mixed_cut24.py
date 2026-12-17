#!/usr/bin/env python3
"""Independent exact rank identity and small-form coset regressions."""
from itertools import product
import random


def rank(rows):
    b = {}
    for x in rows:
        while x:
            h = x.bit_length() - 1
            if h in b:
                x ^= b[h]
            else:
                b[h] = x
                break
    return len(b)


def basis(rows):
    out = []
    for x in rows:
        if rank(out + [x]) > len(out):
            out.append(x)
    return out


def dot(x,y):
    return (x & y).bit_count() & 1


def span_preimages(B):
    n=len(B)
    d={0:0}
    for i,b in enumerate(B):
        if b not in d:
            d.update({x^b:y^(1<<i) for x,y in list(d.items())})
    return d


def rank_on(W, pre, E):
    return rank([sum((dot(pre[x],y)^dot(E&x,y))<<j for j,y in enumerate(W)) for x in W])


def direct_cost(B,S,E):
    R=((1<<len(B))-1)^(S^E)
    return (S^E).bit_count()+rank([(B[i]^(E&(1<<i)))&R for i in range(len(B)) if R>>i&1])


def subsets(S):
    x=S
    while True:
        yield x
        if not x:return
        x=(x-1)&S


def symmetric(n,k):
    a=[0]*n
    z=0
    for i in range(n):
        for j in range(i,n):
            if k>>z&1:
                a[i]|=1<<j;a[j]|=1<<i
            z+=1
    return a


def atom(v,k):
    return sum(((v>>i&1)*(v>>j&1))<<b for b,(i,j) in enumerate((i,j) for i in range(k) for j in range(i,k)))


def coset(W, pre, S):
    k=len(W)
    # Use explicit enumeration, independent of the C++ Gaussian reduction.
    diag={0}
    for i in range(S.bit_length()):
        if S>>i&1:
            v=sum((w>>i&1)<<j for j,w in enumerate(W))
            a=atom(v,k);diag|={x^a for x in diag}
    t=sum(dot(pre[W[i]],W[j])<<b for b,(i,j) in enumerate((i,j) for i in range(k) for j in range(i,k)))
    cut=int(S.bit_count() < 2*k)
    if not cut:return False
    if S.bit_count()==2*k-1:return t in diag
    if S.bit_count()==2*k-2:return any(t^atom(v,k) in diag for v in range(1<<k))
    raise ValueError('unsupported support deficit')


def main():
    rng=random.Random(241508)
    matrices=[symmetric(n,k) for n in range(1,5) for k in range(1<<(n*(n+1)//2))]
    matrices += [symmetric(5,rng.getrandbits(15)) for _ in range(500)]
    cases=0; wc=0; new=0
    for B in matrices:
        n=len(B);r=rank(B);pre=span_preimages(B)
        for S in range(1<<n):
            W=basis([v for v in pre if not v&~S]);d=len(W)
            if 2*d-S.bit_count() in (1,2):
                flag=coset(W,pre,S)
                truth=any(rank_on(W,pre,E)<2*d-S.bit_count() for E in subsets(S))
                assert flag==truth,(B,S,W)
                wc+=1
                if flag and rank_on(W,pre,0)>=2*d-S.bit_count():new+=1
            for E in subsets(S):
                a=direct_cost(B,S,E)
                b=r+S.bit_count()-2*d+rank_on(W,pre,E)
                assert a==b,(B,S,E,a,b)
                cases+=1
    # The pure-deletion test misses this concrete 5-coordinate relation.
    # W=<p1=00011,p2=01100,t=10101>, with mutually orthogonal pair vectors
    # and nonzero pair/transversal pairing. Prescribe a nonsingular inverse
    # form on this 3-dim space, construct B=X G^{-1} X^T, G is self-inverse.
    W=[3,12,21]; G=[4,2,1]
    # G swaps coordinates 0 and 2, fixes coordinate 1.
    X=[sum((w>>i&1)<<j for j,w in enumerate(W)) for i in range(5)]
    B=[sum(dot(sum(dot(x,g)<<j for j,g in enumerate(G)),y)<<l for l,y in enumerate(X)) for x in X]
    pre=span_preimages(B); assert rank(B)==3 and set(W)<=set(pre)
    assert rank_on(W,pre,0)==3 and coset(W,pre,31)
    assert min(direct_cost(B,31,E) for E in subsets(31))==2
    # Actual rank-eight metabolic example, with L totally isotropic. The
    # pair/transversal inverse pairing is nonzero, so A142's pure cut does
    # not fire on this support. The mixed diagonal span cancels it anyway.
    L=[3,12,96,384]; U=[21,512,1024,2048]; W=L+U
    X=[sum((w>>i&1)<<j for j,w in enumerate(W)) for i in range(12)]
    B=[sum(dot(((x&15)<<4)|(x>>4),y)<<l for l,y in enumerate(X)) for x in X]
    pre=span_preimages(B); assert rank(B)==8 and set(W)<=set(pre)
    W0=[3,12,21]; S=31
    assert rank_on(W0,pre,0)==2 and coset(W0,pre,S)
    assert min(direct_cost(B,S,E) for E in subsets(S))==7
    print(f'PASS matrices={len(matrices)} literal_costs={cases} coset_tests={wc} mixed_improves_pure={new}; concrete pair circuit PASS')

if __name__=='__main__':main()
