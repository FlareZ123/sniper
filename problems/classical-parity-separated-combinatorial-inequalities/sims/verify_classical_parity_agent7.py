#!/usr/bin/env python3
"""Finite certificates and bijection tests for two parity-separated inequalities.
All certificate assertions use exact integers, not numerical asymptotics.
"""
from collections import Counter
from functools import lru_cache


def require(ok, label):
    if not ok:
        raise RuntimeError(label)


def tri(j):
    return j * (j + 1) // 2


def j_of(e, r):
    return 2*r + ((r & 1) if e == 0 else 1-(r & 1))


def weights(e, R):
    """All (half-weight, triangular index, even staircase size) up to R."""
    ans = []
    r = 0
    while True:
        j = j_of(e, r)
        b = (tri(j)-e)//2
        if b > R:
            break
        l = 0
        while b+l*(l+1)//2 <= R:
            ans.append((b+l*(l+1)//2, j, l))
            l += 1
        r += 1
    return sorted(ans)


def marker_difference(s, t):
    a = Counter(t)
    a.subtract(s)
    return {k:v for k,v in sorted(a.items()) if v}


def finite_prefix(H, K):
    """Verify constructive prefix-injection lemma and reserved slots.
    Let a_i(n) be coefficient of H/prod_{k=1}^i(1-x^k).
    For n>=T require a_i(n)>=0 (i<K-1), a_{K-1}(n)>=B.
    The bounded consecutive windows imply this inductively by adding parts.
    """
    T = max(K, K*(K-1)//2, max(H)+1)
    M = T+K-2
    a = [H.get(n, 0) for n in range(M+1)]
    require(all(v==0 for v in a[T:]), 'polynomial support')
    layers = []
    for k in range(1,K):
        for n in range(k,M+1):
            a[n] += a[n-k]
        layers.append(a[:])
    neg = sum(-min(0,v) for v in a[:K])
    B = neg+1
    for k,layer in enumerate(layers,1):
        bound = B if k==K-1 else 0
        require(all(layer[n]>=bound for n in range(T,T+k)), ('window',k))
    finite_min = None
    for n in range(K,T):
        w = sum(-min(0,v) for v in a[:min(K,n-K+1)])
        margin = a[n]-w
        require(margin>=1, ('finite margin',n))
        finite_min = margin if finite_min is None else min(finite_min, margin)
    print('prefix:', H, 'K,T,maxdegree,negative_mass,minimum_margin=',
          K,T,M,neg,finite_min, 'windows=',K*(K-1)//2)
    return K


def from_C(k, lam):
    # Pad the ordinary residual partition to at least k rows.
    x=list(lam)+[0]*max(0,k-len(lam))
    return tuple(2*v+2*(k-i)-1 if i<k else 2*v for i,v in enumerate(x))


def to_C(p):
    k=sum(v%2 for v in p)
    a=[(v-1)//2-(k-1-i) if i<k else v//2 for i,v in enumerate(p)]
    return k, tuple(v for v in a if v)


def from_Z(k, lam):
    x=list(lam)+[0]*max(0,k-len(lam))
    return tuple(2*v+(i<k) for i,v in enumerate(x))


def to_Z(p):
    return sum(v%2 for v in p), tuple(v//2 for v in p if v//2)


def transpose(p):
    return tuple(sum(v>=j for v in p) for j in range(1,max(p,default=0)+1))


def distinct_to_marker(p):
    g=[v//2 for v in p if v%2==0]
    aa=[(v-1)//4 for v in p if v%4==1]
    bb=[(v-3)//4 for v in p if v%4==3]
    r,s=len(aa),len(bb)
    a=[v-(r-1-i) for i,v in enumerate(aa)]
    b=[v-(s-1-i) for i,v in enumerate(bb)]
    nu=[s+v for v in a]+list(transpose(b))
    nu=tuple(v for v in nu if v)
    k=r-s
    j=2*k-1 if k>0 else -2*k
    c=Counter(nu)
    lam=tuple(sorted(g+list((c+c).elements()),reverse=True))
    return j,lam


def marker_to_distinct(j,lam):
    k=(j+1)//2 if j%2 else -j//2
    c=Counter(lam)
    g=[2*v for v,w in c.items() if w%2]
    nu=tuple(sorted((v for v,w in c.items() for _ in range(w//2)),reverse=True))
    r,s=max(k,0),max(-k,0)
    while r<len(nu) and nu[r]>=s+1:
        r+=1;s+=1
    a=[(nu[i] if i<len(nu) else 0)-s for i in range(r)]
    b=list(transpose(nu[r:]))
    b += [0]*(s-len(b))
    aa=[4*(v+r-1-i)+1 for i,v in enumerate(a)]
    bb=[4*(v+s-1-i)+3 for i,v in enumerate(b)]
    return tuple(sorted(g+aa+bb,reverse=True))


def distinct_to_odd(p):
    odd=[]
    for v in p:
        k=1
        while v%2==0:
            v//=2;k*=2
        odd += [v]*k
    return tuple(sorted(odd))


def into_X(l, odd):
    k=len(odd)
    x=[0]*l+[(v-1)//2 for v in odd]
    a=[1]*k+[2*j for j in range(1,l+1)]
    return tuple(sorted((v+2*w for v,w in zip(a,x)),reverse=True))


@lru_cache(None)
def partitions(n, maxpart):
    if n==0: return ((),)
    return tuple((v,)+p for v in range(min(n,maxpart),1-1,-1)
                 for p in partitions(n-v,v))


def is_sep(p, low):
    a=[v for v in p if v%2==low]
    b=[v for v in p if v%2!=low]
    return not a or not b or max(a)<min(b)


def counts_and_bijections(N=30):
    counts=[]
    total=0
    for n in range(N+1):
        c=y=z=x=0
        for p in partitions(n,n):
            total+=1
            distinct_even=len(set(v for v in p if v%2==0))==sum(v%2==0 for v in p)
            distinct_odd=len(set(v for v in p if v%2==1))==sum(v%2==1 for v in p)
            if is_sep(p,0):
                z+=1
                k,lam=to_Z(p)
                require(k+2*sum(lam)==n and from_Z(k,lam)==p,'Z roundtrip')
                if distinct_odd:
                    c+=1
                    k,lam=to_C(p)
                    require(k*k+2*sum(lam)==n and from_C(k,lam)==p,'C roundtrip')
                if distinct_even: y+=1
            if is_sep(p,1) and distinct_even: x+=1
            if len(set(p))==len(p):
                j,lam=distinct_to_marker(p)
                require(tri(j)+2*sum(lam)==n and marker_to_distinct(j,lam)==p,'Gauss roundtrip')
        # Full inverse tests (also ensure surjectivity of Gauss marker map).
        for j in range(n+1):
            if tri(j)>n: break
            if (n-tri(j))%2:continue
            m=(n-tri(j))//2
            for lam in partitions(m,m):
                p=marker_to_distinct(j,lam)
                require(len(set(p))==len(p) and sum(p)==n and distinct_to_marker(p)==(j,lam),'Gauss inverse')
        # Test all X lower subfamily maps disjointly, not merely cardinalities.
        images=set()
        for _,j,l in weights(n%2,(n-n%2)//2):
            m=(n-tri(j)-l*(l+1))//2
            for lam in partitions(m,m):
                p=into_X(l,distinct_to_odd(marker_to_distinct(j,lam)))
                require(sum(p)==n and is_sep(p,1) and len(set(v for v in p if not v%2))==sum(not v%2 for v in p),'X admissibility')
                require(p not in images,'X injection')
                images.add(p)
        counts.append((c,y,z,x))
    print('literal partitions checked through',N,':',total)
    print('C=Y ties:',[n for n,(c,y,z,x) in enumerate(counts) if c==y])
    print('Z=X ties:',[n for n,(c,y,z,x) in enumerate(counts) if z==x])
    require(all(c<=y and z<=x for c,y,z,x in counts),'finite nonnegativity')
    require([n for n,(c,y,z,x) in enumerate(counts) if c==y]==[0,1,4],'C equality')
    require([n for n,(c,y,z,x) in enumerate(counts) if z==x]==[0,1,2,4],'Z equality')


def main():
    b=[tri(j_of(0,r))//2 for r in range(6)]
    hc=marker_difference([2*r*r for r in range(5)],b)
    require(hc=={2:-1,3:1,5:1,8:-1,14:1,32:-1,33:1},'C polynomial')
    require(finite_prefix(hc,15)==15,'C prefix')
    # All R>=900 covered analytically by the quarter ellipse estimate.
    for e,R0 in [(0,15),(1,10)]:
        W=weights(e,899)
        cum=0
        ctr=Counter(b for b,j,l in W)
        for R in range(900):
            cum+=ctr[R]
            if R>=R0:require(cum>=R+2,('lattice count',e,R))
        h=marker_difference(range(R0),[b for b,j,l in W[:R0+1]])
        print('X parity',e,'first target markers',W[:R0+1])
        if e==0:
            require(h=={2:-1,3:1,6:2,7:-1,12:-1,15:1},'X even polynomial')
            finite_prefix(h,11)
        else:
            require(h=={1:1,5:-1,7:1,9:-1,10:1},'X odd polynomial')
            for k in range(11):
                require(sum(v for i,v in h.items() if i<=k)>=0,'odd prefix cumulative')
            require(sum(h.values())==1,'odd cumulative tail')
    counts_and_bijections()

if __name__=='__main__':main()
