#!/usr/bin/env python3
"""Exact scalar projection census and relaxed coset Fourier inconsistency.
No odd H-label enumeration. All modular computations use Python integers.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, combinations_with_replacement, product

E = (4,5,8,9)
U = tuple(g for g in range(4,16) if g not in E)

def parity(a): return a.bit_count() & 1

def comps(n, k):
    if k == 1:
        yield (n,)
    else:
        for a in range(n+1):
            for b in comps(n-a, k-1): yield (a,) + b

@lru_cache(None)
def fiber_options(m, p):
    n = 2*m+1
    if m == 0: vs = ((x,) for x in range(p))
    elif m == 1: vs = combinations_with_replacement(range(p), 3)
    else: vs = {tuple(sorted((t,)*(2*m)+(s,))) for t in range(1,p) for s in range(p)}
    ans = []
    for v in vs:
        M = max((v.count(t) for t in range(1,p)), default=0)
        deficit = m - max(0,M-m-1)
        if deficit <= 1:
            ans.append((v, deficit, sum(v)%p))
    return sorted(ans)

PERMS = tuple(sorted({(a,b,c,d) for (a,b),(c,d) in (((0,1),(2,3)),((2,3),(0,1))) for a,b in ((a,b),(b,a)) for c,d in ((c,d),(d,c))}))
# Avoid relying on any particular symmetry: every raw projected pattern is
# tested (via its canonical representative under the proved automorphisms).
assert len(PERMS) == 8

def canonical(f, p):
    return min(tuple(g[i] for i in perm) for s in range(1,p)
               for g in [tuple(tuple(sorted(s*x%p for x in v)) for v in f)]
               for perm in PERMS)

def census(p):
    raw=0; cases=set(); masscounts=Counter()
    for m in comps(p,4):
        for a in product(*(fiber_options(x,p) for x in m)):
            if sum(x[1] for x in a)>1 or sum(x[2] for x in a)%p: continue
            f=tuple(x[0] for x in a)
            raw+=1; masscounts[tuple(sorted(m))]+=1
            cases.add(canonical(f,p))
    return raw, sorted(cases), masscounts

@lru_cache(None)
def profiles(r):
    seen=set(); out=[]
    for Q in combinations(U,r):
        gap=[sum(1-2*(g in Q) for g in U if parity(w&g)) for w in range(16)]
        if min(gap)<0: continue
        deg={}
        for w,G in enumerate(gap):
            u=sum(parity(w&g)<<i for i,g in enumerate(E))
            d=4-r-G
            if d%2 != (r+parity(u))%2: d-=1
            if d>=0: deg[u]=max(deg.get(u,-1),d)
        ds=tuple(sorted(deg.items()))
        if ds not in seen: out.append((Q,ds));seen.add(ds)
    return out

def groups(f,p):
    out=[]
    for i, v in enumerate(f):
        for t,n in sorted(Counter(v).items()):
            if n>1 and n%p in (0,1):
                k=1 if n%p==0 else 2
                out.extend([(i,t,1)]*k);n-=k
            assert n==1 or (n%p!=0 and (n-1)%p!=0)
            out.append((i,t,n))
    return out

def countdata(f,p):
    a=groups(f,p);n=tuple(x[2] for x in a);t=[x[1] for x in a]
    pivot=next(i for i,v in enumerate(t) if v)
    inds=[i for i in range(len(a)) if i!=pivot]
    inv2=pow(2,-1,p)
    for k in product(*(range(v+1) for v in n)):
        if sum(x*y for x,y in zip(k,t))%p:continue
        e=0
        for (i,_,_),ki in zip(a,k):e^=(ki&1)<<i
        z=tuple((k[i]-n[i]*inv2)%p for i in inds)
        endpoint=1 if not any(k) else -1 if k==n else 0
        yield e,z,endpoint

def rows(data,ds,p,r):
    v=len(data[0][1]);mons={0:[()],1:[(i,) for i in range(v)],2:[()]+list(combinations_with_replacement(range(v),2))}
    ms=[(u,a) for u,d in ds for a in mons[d]]
    for e,z,y in data:
        yield [(-1 if parity(e&u) else 1)*(1 if not a else z[a[0]] if len(a)==1 else z[a[0]]*z[a[1]])%p for u,a in ms]+[abs(y) if r%2==0 else y%p]

def inconsistent(rs,p):
    basis={}
    for a in rs:
        for i,b in sorted(basis.items()):
            if a[i]:
                z=a[i];a=[(x-z*y)%p for x,y in zip(a,b)]
        j=next((i for i,v in enumerate(a[:-1]) if v),None)
        if j is None:
            if a[-1]:return True
        else:
            z=pow(a[j],-1,p);basis[j]=[x*z%p for x in a]
    return False

def check(f,p):
    data=list(countdata(f,p))
    for r in (2,3):
        for Q,ds in profiles(r):
            if inconsistent(rows(data,ds,p,r),p):return Q
    return None

def main(p=5):
    raw, cases, masses = census(p)
    print('p',p,'raw',raw,'canonical',len(cases),'by masses',sorted(masses.items()),flush=True)
    print('profiles',profiles(2),profiles(3),flush=True)
    wins=Counter();fail=[]
    for i,f in enumerate(cases):
        Q=check(f,p)
        if Q is None:fail.append(f)
        else:wins[Q]+=1
        if (i+1)%200==0:print('checked',i+1,'survive',len(fail),flush=True)
    print('inconsistent',sum(wins.values()),'by profile',sorted(wins.items()),'survive',len(fail),flush=True)
    for f in fail[:100]:print('survivor',f)
    return fail

if __name__=='__main__':
    import sys
    main(int(sys.argv[1]) if len(sys.argv)>1 else 5)
