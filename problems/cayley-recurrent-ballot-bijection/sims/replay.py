#!/usr/bin/env python3
"""Replay both bijections of the A70 Cayley-recurrent manuscript.

Pure Python, no enumeration/rank pairing inside either map.
Parent array p is 1-indexed with p[0]=0 and p[v]=0 at a root.
The recurrent permutation is standardized on the increasingly ordered roots.
"""
from functools import lru_cache
from itertools import product, permutations
from collections import Counter, deque
import argparse

def roots(p):
    return tuple(v for v in range(1,len(p)) if p[v]==0)

def internal(p):
    return set(roots(p)) | set(p[1:])-{0}

def assert_forest(p):
    n=len(p)-1
    assert p[0]==0 and all(0<=v<=n for v in p)
    for u in range(1,n+1):
        seen=set()
        while u:
            assert u not in seen
            seen.add(u)
            u=p[u]
    i=len(internal(p))
    assert internal(p)==set(range(1,i+1))
    return i

def assert_ballot(b,n,r):
    assert all(block and tuple(sorted(set(block)))==block for block in b)
    assert sorted(x for block in b for x in block)==list(range(1,n+1))
    if r==0:
        assert n==0 and b==()
        return
    positions={x:j for j,block in enumerate(b) for x in block}
    assert [positions[x] for x in range(1,r+1)]==sorted(set(positions[x] for x in range(1,r+1)))
    if n>r:
        assert positions[r+1] in {positions[x] for x in range(1,r+1)}

def relabel(p,rename):
    q=[0]*len(p)
    for u in range(1,len(p)):
        q[rename[u]]=rename[p[u]]
    return tuple(q)

def demotion(n,i,v):
    # This permutation is on [n] (the remaining vertices).
    return tuple(i if u==v else u-1 if v<u<=i else u for u in range(n+1))

@lru_cache(maxsize=100000)
def encode(p):
    i=assert_forest(p)
    n=len(p)-1
    r=len(roots(p))
    if n==r:
        return tuple((v,) for v in range(1,n+1))
    assert n not in internal(p)
    v=p[n]
    smaller=p[:-1]
    if v in internal(smaller):
        b=list(encode(smaller))
        b[v-1]=b[v-1]+(n,)
    else:
        q=relabel(smaller,demotion(n-1,i,v))
        b=list(encode(q))
        b.insert(v-1,(n,))
    b=tuple(b)
    assert len(b)==i
    assert_ballot(b,n,r)
    return b

@lru_cache(maxsize=100000)
def decode(b,r):
    n=sum(map(len,b))
    assert_ballot(b,n,r)
    i=len(b)
    if n==r:
        return (0,)*(n+1)
    v=next(j for j,block in enumerate(b,1) if n in block)
    smaller=list(b)
    if len(b[v-1])>1:
        smaller[v-1]=b[v-1][:-1]
        q=decode(tuple(smaller),r)
        assert v in internal(q)
    else:
        del smaller[v-1]
        q=decode(tuple(smaller),r)
        assert i not in internal(q) and 1<=i<n
        inverse=[0]*n
        for u,w in enumerate(demotion(n-1,i,v)):
            inverse[w]=u
        q=relabel(q,inverse)
        assert v not in internal(q)
    p=q+(v,)
    assert assert_forest(p)==i
    assert len(roots(p))==r
    return p

def strip_recurrent(f):
    n=len(f)-1
    degree=[0]*(n+1)
    for v in f[1:]:
        degree[v]+=1
    todo=deque(v for v in range(1,n+1) if degree[v]==0)
    while todo:
        u=todo.popleft()
        v=f[u]
        degree[v]-=1
        if degree[v]==0:
            todo.append(v)
    rr=tuple(u for u in range(1,n+1) if degree[u]>0)
    ids={u:j for j,u in enumerate(rr,1)}
    perm=tuple(ids[f[u]] for u in rr)
    p=tuple(0 if u in ids else f[u] for u in range(n+1))
    assert roots(p)==rr
    return p,perm

def restore_recurrent(p,perm):
    rr=roots(p)
    assert len(rr)==len(perm)
    f=list(p)
    for u,v in zip(rr,perm):
        f[u]=rr[v-1]
    return tuple(f)

def split_merge(b,r,mark):
    n=sum(map(len,b))
    assert_ballot(b,n,r)
    if n==r:
        # Distinguish the two summands even when the suffix is empty.
        return (mark,(),())
    x=r+1
    S=[]; G=[[]]; j=None
    for block in b:
        d=tuple(v for v in block if v<=r)
        if d:
            assert len(d)==1 and d[0]==len(S)+1
            if x in block:
                assert j is None
                j=len(S)
            S.append(tuple(v for v in block if v>x))
            G.append([])
        else:
            G[-1].append(block)
    assert j is not None and len(S)==r
    left,right=tuple(G[j]),tuple(G[j+1])
    if mark==0:
        center=left+((x,),)+right
    elif not right:
        S[j]=(x,)+S[j]
        center=left
    else:
        center=left+((x,)+right[0],)+right[1:]
    B=tuple(tuple(g) for g in G[:j])+(center,)+tuple(tuple(g) for g in G[j+2:])
    return (1,tuple(S),B)

def split_inverse(out,n,r):
    tag,S,B=out
    if n==r:
        assert tag in (0,1) and not S and not B
        return tuple((v,) for v in range(1,r+1)),tag
    assert tag==1 and len(S)==len(B)==r
    x=r+1
    assert sorted(v for st in S for v in st)+[]==sorted(set(v for st in S for v in st))
    assert sorted([v for st in S for v in st]+[v for bal in B for block in bal for v in block])==list(range(x,n+1))
    S=list(S)
    j=None
    for k,st in enumerate(S):
        if x in st:
            j=k
            S[j]=tuple(v for v in st if v!=x)
            mark=1;left=B[j];right=()
            break
    if j is None:
        for k,bal in enumerate(B):
            for h,block in enumerate(bal):
                if x in block:
                    j=k;left=bal[:h]
                    if len(block)==1:
                        mark=0;right=bal[h+1:]
                    else:
                        mark=1;right=(tuple(v for v in block if v!=x),)+bal[h+1:]
                    break
            if j is not None:
                break
    assert j is not None
    G=B[:j]+(left,right)+B[j+1:]
    out=[]
    for l in range(r):
        out.extend(G[l])
        out.append((l+1,)+((x,) if l==j else ())+S[l])
    out.extend(G[r])
    b=tuple(out)
    assert_ballot(b,n,r)
    return b,mark

def forward(f,mark):
    p,perm=strip_recurrent(f)
    b=encode(p);r=len(perm)
    return (perm,split_merge(b,r,mark))

def backward(target,n):
    perm,out=target;r=len(perm)
    b,mark=split_inverse(out,n,r)
    p=decode(b,r)
    return restore_recurrent(p,perm),mark

@lru_cache(maxsize=None)
def cayley(n):
    if n==0:
        return ((0,),)
    out=[]
    for f in cayley(n-1):
        k=max(f)
        for v in range(1,k+1):
            out.append(f+(v,))
        for v in range(1,k+2):
            out.append(tuple(x+(x>=v) for x in f)+(v,))
    return tuple(out)

@lru_cache(maxsize=None)
def ballots(labels):
    if not labels:
        return ((),)
    x=labels[-1]
    result=[]
    for b in ballots(labels[:-1]):
        for j in range(len(b)):
            result.append(b[:j]+(b[j]+(x,),)+b[j+1:])
        for j in range(len(b)+1):
            result.append(b[:j]+((x,),)+b[j:])
    return tuple(result)

def independent_targets(n,r):
    if n==r:
        for mark in range(2):
            yield mark,(),()
        return
    if r==0:
        return
    labels=tuple(range(r+1,n+1))
    # independently assign each suffix label to one of 2r slots,
    # then enumerate the ordered partitions of each ballot slot.
    for a in product(range(2*r),repeat=n-r):
        slots=tuple(tuple(x for x,j in zip(labels,a) if j==k) for k in range(2*r))
        S=slots[:r]
        for B in product(*(ballots(t) for t in slots[r:])):
            yield 1,S,B

def test(N):
    for n in range(N+1):
        images=set();forest_types=set();normalized=set();stats=Counter()
        for f in cayley(n):
            assert set(f[1:])==set(range(1,max(f)+1))
            p,perm=strip_recurrent(f);r=len(perm)
            assert restore_recurrent(p,perm)==f
            b=encode(p)
            assert decode(b,r)==p
            forest_types.add(p);normalized.add((r,b))
            stats[r]+=1
            for mark in (0,1):
                t=forward(f,mark)
                assert backward(t,n)==(f,mark)
                assert t not in images
                images.add(t)
        expected=set()
        for r in range(n+1):
            for out in independent_targets(n,r):
                for perm in permutations(range(1,r+1)):
                    t=perm,out
                    assert t not in expected
                    expected.add(t)
                    f,mark=backward(t,n)
                    assert forward(f,mark)==t
        assert images==expected
        assert len(forest_types)==len(normalized)
        # independent enumeration of normalized ballots, without assuming
        # any recurrence for the number of recurrent digraphs.
        all_normal=set()
        for b in ballots(tuple(range(1,n+1))):
            if n==0:
                all_normal.add((0,b));continue
            pos={x:j for j,block in enumerate(b) for x in block}
            r=1
            while r<n and pos[r+1] not in {pos[x] for x in range(1,r+1)}:
                r+=1
            if [pos[x] for x in range(1,r+1)]==sorted(pos[x] for x in range(1,r+1)):
                all_normal.add((r,b))
        assert all_normal==normalized
        print(f"n={n}: Cayley={len(cayley(n))} forests={len(forest_types)} normalized={len(normalized)} doubled targets={len(images)} root counts={dict(sorted(stats.items()))} PASS",flush=True)
    print("Both inverse maps and independent target enumeration passed.",flush=True)

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--max-n",type=int,default=7)
    test(parser.parse_args().max_n)
