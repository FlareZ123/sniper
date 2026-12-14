#!/usr/bin/env python3
"""Exact bounded diagnostics for A103's two analytic theorems; no external deps."""
from itertools import product, combinations
from random import Random


def dot(a, b, p):
    return sum(x*y for x,y in zip(a,b)) % p


def sub(a,b,p):
    return tuple((x-y)%p for x,y in zip(a,b))


def digit(us,vs,S,p):
    ans=0
    for ts in product(range(1,p),repeat=len(S)):
        w=tuple(sum(vs[j][k]*t for j,t in zip(S,ts))%p for k in range(2))
        ans += all(dot(sub(us[i],us[S[0]],p),w,p)==0 for i in S)
    return ans


def ternary():
    p=3; U=list(product(range(p),repeat=2)); V=[(1,0),(0,1),(1,1),(1,2)]
    pairs=triples=0
    for us in combinations(U,4):
        for vs in product(V,repeat=4):
            if not all(dot(sub(us[i],us[j],p),vs[i],p) and
                       dot(sub(us[i],us[j],p),vs[j],p)
                       for i,j in combinations(range(4),2)):
                continue
            pairs+=1
            ds=[digit(us,vs,S,p) for S in combinations(range(4),3)]
            assert all(x in (0,2) for x in ds)
            if ds != [2]*4: continue
            triples+=1
            assert digit(us,vs,tuple(range(4)),p)==0
    assert (pairs,triples)==(630,144)
    us=((0,0),(1,0),(2,0),(0,1)); vs=((1,2),(1,0),(1,1),(0,1))
    assert all(digit(us,vs,S,3)==2 for k in range(1,4) for S in combinations(range(4),k))
    assert digit(us,vs,tuple(range(4)),3)==0
    for p in (5,7,11,13,17):
        al=range(4); us=[(a,a*a%p) for a in al]; vs=[((-2*a)%p,1) for a in al]
        assert all(digit(us,vs,S,p)==p-1 for k in range(1,4) for S in combinations(range(4),k))
        assert digit(us,vs,tuple(range(4)),p)==(p-1)*(p-3)
    return pairs,triples


def span(vs,p,s):
    a={(0,)*s}
    for v in vs:
        a={tuple((x[i]+k*v[i])%p for i in range(s)) for x in a for k in range(p)}
    return a


def coeffs(h,k,w,modes,p):
    n=len(h); result=[]
    hs=[[p-1 if dot(a,x,p)==0 else -1 for a in h] for x in modes]
    ks=[[int(dot(a,x,p)==0) for a in k] for x in modes]
    for S in range(1<<n):
        z=0
        for q in range(len(modes)):
            y=w[q]
            for i in range(n): y*=hs[q][i] if (S>>i)&1 else ks[q][i]
            z+=y
        result.append(z)
    return result


def vp(z,p):
    assert z>0; v=0
    while z%p==0:z//=p;v+=1
    return v


def chart_tests():
    rng=Random(1034273); charts=identities=prefixes=0
    for _ in range(260):
        p=rng.choice((3,5)); s=rng.randrange(0,4); n=rng.randrange(2,8)
        modes=list(product(range(p),repeat=s))
        vec=lambda:tuple(rng.randrange(p) for _ in range(s))
        h=[vec() for i in range(n)]; k=[vec() for i in range(n)]
        # Arbitrary equality and zero-strict initial factors, exact Fourier kernels.
        pre=[(vec(),vec(),vec(),rng.randrange(2)) for _ in range(rng.randrange(4))]
        w=[]
        for x in modes:
            z=1
            for a,b,c,e in pre:
                u=p-1 if dot(a,x,p)==0 else -1
                z*=int(dot(b,x,p)==0)+u*(int((dot(b,x,p)+dot(c,x,p))%p==0) if e else 1)
            w.append(z)
        A=coeffs(h,k,w,modes,p)
        assert A[0]>0 and min(A)>=0
        charts+=1
        P=[]; J=[]; red=[]
        for i in reversed(range(n)):
            K=span([k[j] for j in P],p,s)
            if k[i] not in K:P.append(i);continue
            H=span([k[j] for j in P]+[h[j] for j in J],p,s)
            if h[i] not in H:J.append(i);continue
            if red and red[-1]==i+1:
                T=[sum(1<<j for q,j in enumerate(J) if (mask>>q)&1) for mask in range(1<<len(J))]
                for low in range(1<<i):
                    e0=sum(A[S|low] for S in T)
                    assert sum(A[S|low|(1<<i)] for S in T)==(p-1)*e0
                    assert sum(A[S|low|(1<<(i+1))] for S in T)==(p-1)*e0
                    identities+=1
            red.append(i)
        # Arbitrary strictly superincreasing weights, not just powers of two.
        bs=[]; B=0
        for i in range(n):
            b=B+rng.randrange(1,4);bs.append(b);B+=b
        ws=[sum(bs[i] for i in range(n) if (S>>i)&1) for S in range(1<<n)]
        assert ws==sorted(set(ws))
        z=sum(a*p**b for a,b in zip(A,ws)); val=vp(z,p)
        # Prefix zeroing exact, and cutoff at first weight larger than prefix valuation.
        for i in range(n+1):
            Z=sum(A[S]*p**ws[S] for S in range(1<<i))
            if i<n:
                assert (z-Z)%p**bs[i]==0
                if bs[i]>vp(Z,p):assert val==vp(Z,p)
            prefixes+=1
    return charts,identities,prefixes


if __name__=='__main__':
    print('ternary pair-uniform, triple-uniform:',ternary())
    print('mixed Fourier charts, aggregate identities, prefixes:',chart_tests())
    print('PASS')
