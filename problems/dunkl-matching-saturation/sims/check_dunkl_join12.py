"""Exact rank diagnostics for the complete-join and boundary codimension theorems."""
from functools import lru_cache
from itertools import combinations, product
from math import comb
import random

@lru_cache(None)
def matchings(vertices, k):
    if k == 0:
        return ((),)
    if len(vertices) < 2*k:
        return ()
    v = vertices[0]
    result = list(matchings(vertices[1:], k))
    for i,w in enumerate(vertices[1:], 1):
        for m in matchings(vertices[1:i]+vertices[i+1:], k-1):
            result.append(((v,w),)+m)
    return tuple(result)

@lru_cache(None)
def expansion(m):
    terms = {0:1}
    for a,b in m:
        terms = {mask | (1 << v): s * sign for mask,s in terms.items()
                 for v,sign in ((a,1),(b,-1))}
    return tuple(sorted(terms.items()))

def rank(n,k,edges,p):
    basis={}
    for m in matchings(tuple(range(n)),k):
        if any(e not in edges for e in m):
            continue
        v={i:x%p for i,x in expansion(m)}
        while v:
            h=max(v)
            if h not in basis:
                z=pow(v[h],-1,p)
                basis[h]={i:x*z%p for i,x in v.items()}
                break
            z=v[h]
            for i,x in basis[h].items():
                y=(v.get(i,0)-z*x)%p
                if y: v[i]=y
                else: v.pop(i,None)
    return len(basis)

def partitions(n,lo=1):
    if not n:
        yield ()
    for i in range(lo,n+1):
        for tail in partitions(n-i,i):
            yield (i,)+tail

def deficit(n,k,sizes):
    q=n-k; t=n-2*k; d=sum(sizes)-q
    a=['D']*t + [None]*(k-d)
    for g,s in enumerate(sizes): a.extend([g]*s)
    assert len(a)==2*q and d>=1
    @lru_cache(None)
    def dp(i,j):
        if i>j: return (1,)+(0,)*(d-1)
        z=[0]*d
        for l in range(i+1,j+1,2):
            if a[i]==a[l]=='D': continue
            w=int(a[i] is not None and a[i]!='D' and a[i]==a[l])
            for x,u in enumerate(dp(i+1,l-1)):
                for y,v in enumerate(dp(l+1,j)):
                    if x+y+w<d: z[x+y+w]+=u*v
        return tuple(z)
    return sum(dp(0,2*q-1))

def coeff_deficit(n,k,sizes):
    q=n-k; t=n-2*k; d=sum(sizes)-q
    assert d==1
    f=[1]
    for m in (t,)+(1,)*(k-1)+sizes:
        g=[0]*(len(f)+m)
        for i,x in enumerate(f):
            for j in range(m+1):g[i+j]+=x
        f=g
    return f[q]-f[q-1]

def make(n,k,sizes,random_connected=False,rng=None):
    t=n-sum(sizes); edges=set(combinations(range(t),2)) if rng is None else {e for e in combinations(range(t),2) if rng.randrange(2)}
    edges.update((u,v) for u in range(t) for v in range(t,n))
    i=t
    for s in sizes:
        if random_connected:
            edges.update((j,j+1) for j in range(i,i+s-1))
            edges.update(e for e in combinations(range(i,i+s),2) if rng.randrange(3)==0)
        else:edges.update(combinations(range(i,i+s),2))
        i+=s
    return edges

def main():
    rng=random.Random(12); count=0; coeffs=0
    for n in range(2,10):
        for k in range(1,n//2+1):
            full=comb(n,k)-comb(n,k-1)
            q=n-k
            for s in range(q+1,n+1):
                d=s-q
                for sizes in partitions(s):
                    # exact modulo 2,3 and 5, plus arbitrary connected components for d=1
                    expected=full-deficit(n,k,sizes)
                    variants=[make(n,k,sizes,rng=rng)]
                    if d==1:
                        assert deficit(n,k,sizes)==coeff_deficit(n,k,sizes),(n,k,sizes)
                        coeffs+=1
                        variants.append(make(n,k,sizes,True,rng))
                    for g in variants:
                        for p in (2,3,5):
                            got=rank(n,k,g,p)
                            assert got==expected,(n,k,sizes,p,got,expected)
                            count+=1
    print('PASS rank checks',count,'coefficient checks',coeffs)

if __name__=='__main__':main()
