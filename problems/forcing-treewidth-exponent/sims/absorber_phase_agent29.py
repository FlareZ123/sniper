#!/usr/bin/env python3
"""Literal diagnostics for the sharp universal URM absorber phase theorem.
No test is a premise of the proof. Standard Python 3 only.
"""
from itertools import combinations
from random import Random

def simplex(d,n):
    assert d<=n<2**d
    if d==1: return [1],[]
    e=1<<(d-1); b=min(n-1,e-1)
    T,R=simplex(d-1,b); P=T[:n-1-b]
    return [e]+T+[e+x for x in P],R+[(e,x,e+x) for x in P]

def extension(d,n,known):
    V,_=simplex(d,n); known=set(known)
    assert 1<=len(known)<=2 and known<=set(V)
    if len(known)==1 and d>1:
        x=next(v for v in V if v not in known)
        return [x]+extension(d,n,known|{x})
    if d==1: return []
    e=1<<(d-1); b=min(n-1,e-1)
    P={x&(e-1) for x in known if x!=e}
    if e in known or len(P)==1: return extension(d-1,b,P)
    return [e]+extension(d-1,b,P)

def close(rows,known):
    known=set(known); rows=[set(r) for r in rows]
    while True:
        old=len(known)
        for row in rows:
            diff=row-known
            if len(diff)==1: known.update(diff)
        if len(known)==old: return known

def group_lift(d,r,c):
    n=max(d,(r+c-1)//c); V,R=simplex(d,n)
    G={v:[i] for i,v in enumerate(V)}; nxt=n
    for v in V:
        count=min(c-1,r-nxt)
        G[v].extend(range(nxt,nxt+count));nxt+=count
    assert nxt==r
    rows=[tuple(G[v][0] for v in row) for row in R]
    rows.extend((u,w) for group in G.values() for u,w in zip(group,group[1:]))
    assert len(rows)==r-d and max(map(len,G.values()))<=c
    return V,G,rows

def seed_witness(d,V,G,rows,outside):
    outside=set(outside)
    known=[v for v in V if outside.intersection(G[v])]
    assert len(known)>=2
    ext=extension(d,len(V),known[:2])
    extra={G[v][0] for v in ext if v not in known}
    assert len(extra)<=d-2 and not outside.intersection(extra)
    assert len(close(rows,outside|extra))==sum(map(len,G.values()))
    return extra

def gf2rank(rows):
    basis={}
    for x in rows:
        while x:
            j=x.bit_length()-1
            if j in basis:x^=basis[j]
            else:basis[j]=x;break
    return len(basis)

def null_basis(rows,n):
    a=[x for x in rows if x]; piv=[];i=0
    for j in range(n):
        p=next((p for p in range(i,len(a)) if (a[p]>>j)&1),None)
        if p is None:continue
        a[i],a[p]=a[p],a[i]
        for p in range(len(a)):
            if p!=i and ((a[p]>>j)&1):a[p]^=a[i]
        piv.append(j);i+=1
    out=[]
    for j in range(n):
        if j in piv:continue
        x=1<<j
        for i,p in enumerate(piv):
            if (a[i]>>j)&1:x|=1<<p
        out.append(x)
    assert all(not ((x&row).bit_count()%2) for x in out for row in rows)
    return out

def rejection(rows,q,k,s):
    c=k+s+1;d=s+2;n=q+c+1
    assert q>=(2**d-2)*c
    D=null_basis(rows,n)[:d];assert len(D)==d
    buckets={}
    for i in range(n):
        f=sum(((x>>i)&1)<<j for j,x in enumerate(D))
        buckets.setdefault(f,[]).append(i)
    f=max((f for f in buckets if f),key=lambda f:len(buckets[f]))
    outside=(buckets.get(0,[])+buckets[f])[:c+1]
    assert len(outside)==c+1
    mask=((1<<n)-1)^sum(1<<j for j in outside)
    assert mask.bit_count()==q and gf2rank([row&mask for row in rows])<q-s
    return mask

def main():
    pairs=0; exhaustive=0; sampled=0; rejects=0
    rng=Random(291205)
    for d in range(2,7):
        for n in range(d,2**d):
            V,R=simplex(d,n)
            assert len(R)==n-d
            for u,v in combinations(V,2):
                extra=extension(d,n,[u,v]); assert len(extra)==d-2
                assert len(set(extra)|{u,v})==d
                assert close(R,[u,v]+extra)==set(V)
                pairs+=1
    for k in range(5):
        for s in range(4):
            d=s+2;c=k+s+1;T=(2**d-2)*c
            for q in sorted({s+2,s+3,max(s+2,T-2),max(s+2,T-1)}):
                if q>=T:continue
                r=q+c+1;V,G,rows=group_lift(d,r,c)
                outside_size=c+1
                if r<=16:
                    for O in combinations(range(r),outside_size):
                        seed_witness(d,V,G,rows,O)
                        W=set(range(r))-set(O)
                        assert any(len(close(rows,set(O)|set(S)))==r for S in combinations(W,s))
                        exhaustive+=1
                else:
                    for _ in range(80):
                        seed_witness(d,V,G,rows,rng.sample(range(r),outside_size));sampled+=1
            q=T
            if q>=s+2:
                n=q+c+1
                for _ in range(12):
                    rows=[rng.getrandbits(n) for _ in range(q+k)]
                    rejection(rows,q,k,s);rejects+=1
    print(f'PASS {pairs} pair-extension cases, {exhaustive} literal subset tests, {sampled} sampled large lifts, {rejects} explicit rank-rejection witnesses')
if __name__=='__main__':main()
