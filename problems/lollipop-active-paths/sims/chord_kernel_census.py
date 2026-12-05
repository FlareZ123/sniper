"""Exact finite census for the linear chord kernel, Agent 30, 2026-12-05.
Run python3 chord_kernel_census.py [K] (default K=4).
Uses only the Python standard library. Labels 0..n-1, root 0.
"""
import itertools
import collections
import math
import sys

def cyclic(n,a,b):
    return (a-b)%n in (1,n-1)

def rank(p):
    return sum(not cyclic(len(p),a,b) for a,b in zip(p,p[1:]))

def allrank(n,k):
    for F in itertools.combinations(range(n),k+1):
        if 0 not in F and n-1 not in F:
            continue
        cut=set(F)
        blocks=[]
        for i in F:
            v=(i+1)%n
            b=[v]
            while v not in cut:
                v=(v+1)%n
                b.append(v)
            blocks.append(tuple(b))
        a=next(b for b in blocks if 0 in b)
        if a[0]!=0:
            a=a[::-1]
        assert a[0]==0
        rest=[b for b in blocks if 0 not in b]
        for perm in itertools.permutations(rest):
            choices=[(b,b[::-1]) if len(b)>1 else (b,) for b in perm]
            for bs in itertools.product(*choices):
                p=a
                for b in bs:
                    if cyclic(n,p[-1],b[0]):
                        break
                    p+=b
                else:
                    yield p

def active(n,k):
    roots={(0,)+tuple(range(1,n)),(0,)+tuple(range(n-1,0,-1))}
    seen=set(roots)
    todo=[(p,0) for p in roots]
    for p,r in todo:
        w=p[-1]
        for i in range(n-2):
            if cyclic(n,p[i],p[i+1]):
                nr=r+(not cyclic(n,p[i],w))
                if nr<=k:
                    t=p[:i+1]+p[i+1:][::-1]
                    if t not in seen:
                        seen.add(t)
                        todo.append((t,nr))
    return seen

def marks(p):
    n=len(p)
    return {0}|{v for a,b in zip(p,p[1:]) if not cyclic(n,a,b) for v in (a,b)}

def kernel(p):
    n=len(p)
    if not rank(p):
        return p
    M=marks(p)
    keep=sorted(M|{i for i in range(1,n) if i not in M and (i-1)%n in M})
    ren={a:i for i,a in enumerate(keep)}
    return tuple(ren[a] for a in p if a in ren)

def inverse(p):
    n=len(p)
    w=p[-1]
    for v in ((w+1)%n,(w-1)%n):
        i=p.index(v)
        if i<n-2:
            yield p[:i+1]+p[i+1:][::-1]

def reverse_active(p):
    seen={p}
    todo=[p]
    for q in todo:
        if not rank(q):
            return True
        for t in inverse(q):
            if t not in seen:
                seen.add(t)
                todo.append(t)
    return False

def diagnostic():
    for n in range(3,10):
        A=active(n,n-1)
        cache={}
        count=0
        for s in itertools.permutations(range(1,n)):
            p=(0,)+s
            q=kernel(p)
            assert rank(p)==rank(q)
            if q not in cache:
                cache[q]=reverse_active(q)
            assert cache[q]==(p in A),(p,q)
            count+=p not in A
        print("diagnostic",n,count)

def count(K):
    bad=collections.defaultdict(collections.Counter)
    allkern=collections.defaultdict(collections.Counter)
    for n in range(3,3*K+3):
        maxk=min(K,n-1)
        A=active(n,maxk)
        for k in range(1,maxk+1):
            if n>3*k+2:
                continue
            seen=set()
            for p in allrank(n,k):
                assert p not in seen and rank(p)==k
                seen.add(p)
                M=marks(p)
                if not all(i in M or (i+1)%n in M for i in range(n)):
                    continue
                g=n-len(M)
                assert g<=k+1
                allkern[k][n,g]+=1
                if p not in A:
                    bad[k][n,g]+=1
            assert {p for p in A if rank(p)==k}<=seen
    print("BAD COEFFS", {k:dict(sorted(v.items())) for k,v in bad.items()})
    print("TOTAL COEFFS", {k:dict(sorted(v.items())) for k,v in allkern.items()})
    for k in range(1,K+1):
        print(k,[(n,sum(v*(math.comb(n-m+g-1,g-1) if g>0 and n>=m else int(g==0 and n==m)) for (m,g),v in bad[k].items())) for n in range(3,21)])
    return bad,allkern

if __name__=="__main__":
    diagnostic()
    count(int(sys.argv[1]) if len(sys.argv)>1 else 4)
