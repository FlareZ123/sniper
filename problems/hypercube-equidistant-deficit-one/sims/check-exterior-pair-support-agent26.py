#!/usr/bin/env python3
"""Diagnostic for pair-difference and 2-adic exterior support theorem."""
from random import Random
from math import prod

def rank(xs):
    p = {}
    for x in xs:
        while x:
            j = x.bit_length() - 1
            if j in p: x ^= p[j]
            else: p[j] = x; break
    return len(p)

def v2(x):
    assert x
    x = abs(x)
    return (x & -x).bit_length() - 1

def pairs_full(cols):
    pairs=[]
    r=rank([c ^ cols[0] for c in cols])
    while len(pairs)<r:
        labels=[cols[i]^cols[j] for i,j in pairs]
        k=len(labels)
        free=[i for i in range(len(cols)) if all(i not in e for e in pairs)]
        add=next(((i,j) for a,i in enumerate(free) for j in free[a+1:]
                  if rank(labels+[cols[i]^cols[j]])>k),None)
        if add is not None: pairs.append(add); continue
        for idx,(i,j) in enumerate(pairs):
            if rank(labels+[cols[i]^cols[free[0]]])==k: continue
            other=labels[:idx]+labels[idx+1:]
            a,b=next((a,b) for pos,a in enumerate(free) for b in free[pos+1:]
                       if rank(other+[cols[a]^cols[b]])==k-1)
            pairs=pairs[:idx]+pairs[idx+1:]+[(i,a),(j,b)]
            break
        else: raise AssertionError('no augmentation')
        assert rank([cols[i]^cols[j] for i,j in pairs])==len(pairs)
    return pairs

def exterior(rows,r):
    f={0}
    for row in rows:
        g=set(f)
        for s in f:
            t=row&~s
            while t:
                b=t&-t;t^=b
                q=s|b
                if q in g:g.remove(q)
                else:g.add(q)
        f=g
    return max(f,key=lambda x:(x.bit_count(),x))

def verify(n,B):
    m=n//2-1; assert len(B)==m and len(set(B))==m
    B=[b^B[0] for b in B]; assert all(b.bit_count()%2==0 and b<1<<(n-1) for b in B)
    cols=[sum(((b>>i)&1)<<j for j,b in enumerate(B)) for i in range(n)]
    pairs=pairs_full(cols);r=rank(B);assert len(pairs)==r
    rows=[sum((((b>>i)^(b>>j))&1)<<l for l,(i,j) in enumerate(pairs)) for b in B]
    hmask=exterior(rows,r);h=hmask.bit_count();d=m-r-1;k=m-h
    assert h>=max(0,r-d) and k<=min(m,2*d+1)
    pairs=[p for j,p in enumerate(pairs) if hmask>>j&1]
    free=[i for i in range(n) if all(i not in p for p in pairs)]
    oddz=(1<<free[0]) if h%2==0 else 0
    alt=0
    for t in range(1<<h):
        y=oddz
        for j,(a,b) in enumerate(pairs): y|=1<<(a if t>>j&1 else b)
        assert y.bit_count()%2==1
        P=prod(n-2*(b^y).bit_count() for b in B)
        alt+=(-1 if t.bit_count()%2 else 1)*P
    assert v2(alt)==m+h
    s=10**9; U=0;outside=0;oddmins=0
    for u in range(1<<(n-1)):
        if u.bit_count()%2: continue
        z=[(n-2*(b^u).bit_count())//4 for b in B]
        if 0 in z:continue
        w=sum(v2(q) for q in z)
        U+=1;outside+=(u not in B)
        if w<s:s=w;oddmins=1
        elif w==s:oddmins+=1
    assert s<=k-k.bit_count()
    t=m-(m+1).bit_length()+1
    assert oddmins>=1<<max(0,t-s)
    assert U>=1<<max(0,h+k.bit_count()-(m+1).bit_length()+1)
    if s<v2(n//4):assert outside>=oddmins
    return r,h,s,U,outside

def main():
    rng=Random(261216);cases=0;profiles={};maxs=0
    for n,count in [(8,100),(12,100),(16,100),(20,6)]:
        m=n//2-1
        for _ in range(count):
            target=rng.randrange((m-1).bit_length(),m)
            basis=[]
            while len(basis)<target:
                v=rng.randrange(1<<(n-1));v^=v.bit_count()%2
                if rank(basis+[v])>len(basis):basis.append(v)
            available=[0]
            for b in basis:available += [a^b for a in available]
            B=rng.sample(available,m)
            r,h,s,U,c=verify(n,B);cases+=1;maxs=max(maxs,s)
            profiles[(n,r)]=min(profiles.get((n,r),(10**9,10**9,10**9)),(c,h,s))
    print('PASS',cases,'instances; max minimum valuation',maxs)
    for key,v in sorted(profiles.items()):print(key,'minimum (c,h,s)',v)
if __name__=='__main__':main()
