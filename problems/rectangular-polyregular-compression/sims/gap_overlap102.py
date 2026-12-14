#!/usr/bin/env python3
"""Exact finite-state diagnostics for the weighted sparse-cap theorem.
Only standard library. Finite ambiguity via classical EDA/IDA criterion.
The mathematical proof is independent of the finite tests.
"""
from collections import deque
from itertools import product
import random


def rowmul(x, A, cap=None):
    z = tuple(sum(x[i]*A[i][j] for i in range(len(x))) for j in range(len(x)))
    return z if cap is None else tuple(min(cap, t) for t in z)


def dot(x,y):
    return sum(a*b for a,b in zip(x,y))


def reachable(start, step):
    seen=set(start); todo=deque(seen)
    while todo:
        u=todo.popleft()
        for v in step(u):
            if v not in seen:
                seen.add(v); todo.append(v)
    return seen


def adjacency(As):
    n=len(As[0]); return [tuple(j for j in range(n) if any(A[i][j] for A in As)) for i in range(n)]


def transpose(As):
    return tuple(tuple(zip(*A)) for A in As)


def trim(b,As,f):
    adj=adjacency(As); radj=adjacency(transpose(As))
    ac=reachable((i for i,x in enumerate(b) if x),lambda i:adj[i]); co=reachable((i for i,x in enumerate(f) if x),lambda i:radj[i]); keep=sorted(ac&co)
    return tuple(b[i] for i in keep),tuple(tuple(tuple(A[i][j] for j in keep) for i in keep) for A in As),tuple(f[i] for i in keep)


def finite_ambiguity(b,As,f):
    b,As,f=trim(b,As,f); n=len(b)
    out=[[[j for j in range(n) if A[i][j]] for i in range(n)] for A in As]
    def dstep(st):
        i,j,d=st
        for a,A in enumerate(As):
            for k in out[a][i]:
                for l in out[a][j]:
                    yield k,l,d or i!=j or k!=l or A[i][k]>1
    for p in range(n):
        if (p,p,True) in reachable([(p,p,False)],dstep): return False
    def tstep(st):
        i,j,k=st
        for a,A in enumerate(As):
            yield from product(out[a][i],out[a][j],out[a][k])
    for p,q in product(range(n),repeat=2):
        if p!=q and (p,q,q) in reachable([(p,p,q)],tstep):return False
    return True


def supremum(b,As,f):
    if not finite_ambiguity(b,As,f): return None
    b,As,f=trim(b,As,f)
    if not b:return 0
    rows=reachable([b],lambda x:(rowmul(x,A) for A in As))
    return max(dot(x,f) for x in rows)


def return_prefix_restrict(i,As,f):
    n=len(f); radj=adjacency(transpose(As)); back=reachable([i],lambda j:radj[j]); start=1<<i
    def ns(mask,A):
        z=0
        for j in range(n):
            if mask>>j&1:
                for k in range(n):
                    if A[j][k]:z|=1<<k
        return z
    masks=sorted(reachable([start],lambda mask:(ns(mask,A) for A in As)))
    idx={m:j for j,m in enumerate(masks)}; pairs=[(j,m) for m in masks for j in range(n)]; nm=len(pairs)
    b=tuple(int(j==i and m==start) for j,m in pairs)
    fs=tuple(f[j] if any(m>>k&1 for k in back) else 0 for j,m in pairs)
    matrices=[]
    for A in As:
        mat=[[0]*nm for _ in range(nm)]
        for u,(j,m) in enumerate(pairs):
            off=idx[ns(m,A)]*n
            for k in range(n):mat[u][off+k]=A[j][k]
        matrices.append(tuple(map(tuple,mat)))
    return b,tuple(matrices),fs


def prefix_cap(b,As,f):
    n=len(b); adj=adjacency(As); ac=reachable((i for i,v in enumerate(b) if v),lambda i:adj[i]); bound=0
    for i in sorted(ac):
        if i not in reachable(adj[i],lambda j:adj[j]):continue
        bi=tuple(int(j==i) for j in range(n))
        C=supremum(*return_prefix_restrict(i,As,f))
        if C is None:return None
        if C==0:continue
        B=supremum(b,As,bi)
        if B is None:return None
        bound+=B*C
    return n*bound


def exact_high_prefix_bounded(b,As,f,C):
    """Reachable deterministic capped rows, accepting iff H>C.
    Prefix counts bounded iff no reachable accepting state lies on a cycle.
    """
    cap=C+1;b=tuple(min(x,cap) for x in b)
    rows=reachable([b],lambda x:(rowmul(x,A,cap) for A in As))
    adj={x:tuple(rowmul(x,A,cap) for A in As) for x in rows}
    for x in rows:
        if dot(x,f)>C and x in reachable(adj[x],lambda z:adj[z]):return False
    return True


def random_case(rng,n,alphabet=2):
    density=rng.choice([.2,.35,.55,.75])
    As=tuple(tuple(tuple(rng.choice([1,1,1,2]) if rng.random()<density else 0 for j in range(n)) for i in range(n)) for _ in range(alphabet))
    b=tuple(rng.randrange(2) for _ in range(n));f=tuple(rng.randrange(2) for _ in range(n))
    return b,As,f


def main():
    rng=random.Random(1025195);yes=no=0;max_bound=0;checks=0
    for n in range(1,4):
        for rep in range(140):
            b,As,f=random_case(rng,n)
            # Both original and reverse check, including non-symmetric transitions.
            for b1,A1,f1 in [(b,As,f),(f,transpose(As),b)]:
                C=prefix_cap(b1,A1,f1)
                if C is None:
                    no+=1
                    for t in [0,1,2,4,8]:
                        assert not exact_high_prefix_bounded(b1,A1,f1,t),(b1,A1,f1,t)
                        checks+=1
                else:
                    yes+=1;max_bound=max(max_bound,C)
                    assert exact_high_prefix_bounded(b1,A1,f1,C),(b1,A1,f1,C)
                    checks+=1
    print(f'840 exact finite-state directions: bounded-cap={yes}, no-cap={no}; max computed cap={max_bound}; threshold-cycle checks={checks}')

if __name__=='__main__':main()
