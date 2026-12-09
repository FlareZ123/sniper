#!/usr/bin/env python3
"""Exact diagnostics for Q=32-1+31-2+1-32 low-fiber theorem.
No external dependencies. The proofs, not these tests, establish all-length claims.
"""
from bisect import bisect_left
from collections import Counter
from itertools import permutations
from math import comb
from random import Random


def desc(w):
    return [i for i in range(len(w)-1) if w[i]>w[i+1]]


def qcount(w):
    return sum(sum(y<w[i] for y in w[i+2:])+sum(y<w[i+1] for y in w[:i])
               for i in desc(w))


def corrections(w):
    return (sum(b<a<c for a,b,c in zip(w,w[1:],w[2:])),
            sum(b<c<a for a,b,c in zip(w,w[1:],w[2:])))


def good(w):
    return qcount(w)+len(desc(w))


def counter(w):
    a,b=corrections(w)
    return good(w)+a-b


def anchored_h(w):
    """Signed one-free-block example with both endpoint comparisons."""
    if len(w)<2:
        return 0
    u,v=w[0],w[-1]
    return (2*int(u<v)-int(u>v)+len(desc(w))
            +sum(2*(y<u)-3*(y<v) for y in w[1:-1])
            +sum(3*(a<u<b)-2*(b<v<a)+int(a<b<v)
                 for a,b in zip(w[1:-1],w[2:-1])))


def signed_test(w):
    return qcount(w)+anchored_h(w)


def baseline(w,K):
    """Literal disjoint Q charge; tests before adding any H."""
    U,V=w[:K],w[-K:]
    mid=w[K:-K]
    d=len(desc(mid))
    b=sum(sum(y<U[p] for p in desc(U))+sum(y<V[p+1] for p in desc(V))
          +(y<U[-1]) for y in mid)
    assert qcount(w)>=b-(d+1)+comb(d,2)


def standard(w):
    r={a:i+1 for i,a in enumerate(sorted(w))}
    return tuple(r[a] for a in w)


def runs(w):
    out=[]
    for a in w:
        if not out or out[-1][-1]>a:
            out.append([])
        out[-1].append(a)
    return out


def encode(w,K):
    R=runs(w)
    marks=[tuple(r) if len(r)<=2*K else tuple(r[:K]+r[-K:]) for r in R]
    raw=sorted(a for m in marks for a in m)
    rank={a:i+1 for i,a in enumerate(raw)}
    M=tuple(tuple(rank[a] for a in m) for m in marks)
    intervals=[[] for _ in range(len(raw)+1)]
    for label,r in enumerate(R):
        if len(r)>2*K:
            for a in r[K:-K]:
                intervals[bisect_left(raw,a)].append((a,label))
    L=tuple(tuple(label for _,label in sorted(iv)) for iv in intervals)
    return M,L


def eligible(M,K):
    return [tuple(j for j,m in enumerate(M) if len(m)==2*K and m[K-1]<=i<m[K])
            for i in range(sum(map(len,M))+1)]


def decode(M,L,K):
    N=sum(map(len,M))
    assert len(L)==N+1
    E=eligible(M,K)
    markval={}; bulk=[[] for _ in M]; x=0
    for i,iv in enumerate(L):
        for j in iv:
            assert j in E[i]
            x+=1; bulk[j].append(x)
        if i<N:
            x+=1; markval[i+1]=x
    word=[]
    for j,m in enumerate(M):
        z=[markval[a] for a in m]
        if len(m)==2*K:
            z=z[:K]+bulk[j]+z[K:]
        else:
            assert not bulk[j]
        word+=z
    return tuple(word)


def add(L,i,j,pos=0):
    L=list(L); L[i]=L[i][:pos]+(j,)+L[i][pos:]
    return tuple(L)


def base_truncated(L,K):
    return tuple(tuple(j for j,b in sorted(Counter(iv).items()) for _ in range(min(b,K)))
                 for iv in L)


def fiber_diagnostic():
    tests=0; basechecks=0
    for n in range(1,9):
        h=Counter(); a=Counter(); b=Counter(); N=comb(n,2)
        for w in permutations(range(1,n+1)):
            f=good(w); g=counter(w)
            inv=sum(x>y for i,x in enumerate(w) for y in w[i+1:])
            h[inv]+=1; a[f]+=1; b[g]+=1
            assert 0<=g<=N
            assert (g==0)==(w==tuple(range(1,n+1)))
            assert (g==N)==(w==tuple(range(n,0,-1)))
            d=len(desc(w)); A=n-1-d
            assert comb(d,2)<=qcount(w)<=comb(n-1,2)-comb(A,2)
            for K in range(1,min(3,n//2)+1):
                baseline(w,K); basechecks+=1
            M,L=encode(w,2)
            assert decode(M,L,2)==w
            tests+=1
        assert a==h
        assert sum(k*v for k,v in b.items())==sum(k*v for k,v in h.items())
        if n>=2:
            assert b[1]==comb(n-1,2)+1
        print(f'n={n}: F1={b[1]}, inversion coefficient={h[1]}')
    print('exhaustive words',tests,'baseline charges',basechecks)


def random_templates():
    rng=Random(1704104); checks=0; slopes=0; interleavings=0
    for _ in range(3000):
        n=rng.randrange(6,70); K=rng.randrange(2,5)
        # Random concatenation of sorted blocks, so some runs have bulk.
        w=list(range(1,n+1)); rng.shuffle(w)
        cuts=sorted(rng.sample(range(1,n),rng.randrange(min(5,n-1)+1)))
        w=tuple(a for s,t in zip([0]+cuts,cuts+[n]) for a in sorted(w[s:t]))
        M,L=encode(w,K)
        assert decode(M,L,K)==w
        baseline(w,K)
        L2=[]
        for iv in L:
            iv=list(iv); rng.shuffle(iv); L2.append(tuple(iv))
        w2=decode(M,tuple(L2),K)
        assert encode(w2,K)==(M,tuple(L2))
        for F in (good,counter,signed_test):
            assert F(w)==F(w2)
            B=base_truncated(L,K); bw=decode(M,B,K); base=F(bw); pred=base
            for i,iv in enumerate(L):
                for j,num in Counter(iv).items():
                    if num>=K:
                        delta=F(decode(M,add(B,i,j),K))-base
                        now=F(decode(M,add(L,i,j,rng.randrange(len(iv)+1)),K))-F(w)
                        assert now==delta
                        if F in (good,counter): assert delta>=0
                        pred+=(num-K)*delta; slopes+=1
            assert F(w)==pred
            interleavings+=1
        checks+=1
    print('random template roundtrips',checks,'interleaving equalities',interleavings,'affine slope checks',slopes)


def dominant_counter_template():
    K=3; n=34; x=23; z=12
    w=tuple(a for a in range(2,x+1) if a!=z)+(1,z)+tuple(range(x+1,n+1))
    assert counter(w)==1
    M,L=encode(w,K); B=base_truncated(L,K); b=decode(M,B,K)
    assert counter(b)==1
    zeros=[]
    for i,iv in enumerate(L):
        for j,num in Counter(iv).items():
            if num>=K and counter(decode(M,add(B,i,j),K))==counter(b):
                zeros.append((i,j))
    assert len({i for i,j in zeros})>=3
    print('counterexample: three independent zero-cost rank intervals',zeros)

if __name__=='__main__':
    fiber_diagnostic(); random_templates(); dominant_counter_template()
