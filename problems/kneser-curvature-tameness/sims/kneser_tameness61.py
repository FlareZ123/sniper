#!/usr/bin/env python3
"""Exact independent diagnostics for Q9.1 (Mijailovic--Petrache).

No third-party packages. Type-level Hall checks use all subsets for t<=2;
for t>=3 check the explicit Hall deficit at adjacent pairs. The literal
check builds actual Kneser graphs, uses BFS (not the distance formula),
and constructs actual augmenting-path matchings. The proof is analytic;
no assertion extrapolates from this finite diagnostic.
"""
from collections import deque
from itertools import combinations
from math import comb
import argparse


def distance(k, t, s):
    return min(2*((k-s+t-1)//t), 2*((s+t-1)//t)+1)


def layers(left, right, radial_left, radial_right, d, edge):
    """The source's sequential witness-layer construction on two copies."""
    starL = [i for i in left if radial_left(i) == d]
    starR = [j for j in right if radial_right(j) == d]
    plusL = [i for i in left if radial_left(i) == d+1]
    plusR = [j for j in right if radial_right(j) == d+1]
    def witnesses(A, B, h):
        return ([i for i in A if any(edge(i,j,h) for j in B)],
                [j for j in B if any(edge(i,j,h) for i in A)])
    negL, negR = witnesses(starL, starR, d-1)
    zeroL, zeroR = witnesses(plusL, plusR, d)
    remL = [i for i in plusL if i not in zeroL]
    remR = [j for j in plusR if j not in zeroR]
    posL, posR = witnesses(remL, remR, d+1)
    mixed = (any(edge(i,j,d) for i in starL for j in remR) or
             any(edge(i,j,d) for i in remL for j in starR))
    return [(negL, negR, d-1), (zeroL, zeroR, d), (posL, posR, d+1)], mixed


def typed(k, t, s):
    m = k-s
    I = list(range(min(m,t)+1))
    w = {i:comb(m,i)*comb(s+t,t-i) for i in I}
    d = distance(k,t,s)
    def e(i,j,h):
        return any(distance(k,t,c)==h for c in
                   range(max(0,s-t+i+j),s+min(i,j)+1))
    rad = lambda i:distance(k,t,m-i)
    return w, e, layers(I,I,rad,rad,d,e)


def type_hall(w, e, blocks):
    for A, B, h in blocks:
        for mask in range(1<<len(A)):
            S = [a for p,a in enumerate(A) if (mask>>p)&1]
            N = [b for b in B if any(e(a,b,h) for a in S)]
            if sum(w[a] for a in S)>sum(w[b] for b in N):
                return False
    return True


def predicted(k,t,s):
    if t==1:
        return True
    if t==2:
        return not(s%2==1 and k-s==s+1)
    assert s==0
    return False


def check_types(K):
    count=0
    for k in range(3,K+1):
        for t in range(1,k-1):
            for s in range(k) if t<=2 else (0,):
                w,e,(blocks,mixed)=typed(k,t,s)
                if t<=2:
                    good=type_hall(w,e,blocks)
                    assert good==predicted(k,t,s),(k,t,s)
                    if good:
                        assert not mixed,(k,t,s)
                else:
                    A,B,h=blocks[1]
                    assert t-1 in A and 1 in B
                    assert [b for b in B if e(t-1,b,h)]==[1]
                    assert w[t-1]>w[1]
                count+=1
    return count


def maximum_matching(A,B,edge):
    adj={a:[b for b in B if edge(a,b)] for a in A}
    right={}
    def augment(a,seen):
        for b in adj[a]:
            if b in seen: continue
            seen.add(b)
            if b not in right or augment(right[b],seen):
                right[b]=a
                return True
        return False
    for a in A: augment(a,set())
    return len(right)


def literal(k,t):
    n=2*k+t; U=(1<<n)-1
    vertices=[sum(1<<i for i in S) for S in combinations(range(n),k)]
    def neighbors(v):
        free=[i for i in range(n) if (U^v)>>i&1]
        return [sum(1<<i for i in S) for S in combinations(free,k)]
    adj={v:neighbors(v) for v in vertices}
    def bfs(v):
        out={v:0}; q=deque([v])
        while q:
            u=q.popleft()
            for w in adj[u]:
                if w not in out:
                    out[w]=out[u]+1; q.append(w)
        assert len(out)==len(vertices)
        return out
    x=(1<<k)-1
    dx=bfs(x)
    L=adj[x]
    du={u:bfs(u) for u in L}
    for v in vertices:
        assert dx[v]==distance(k,t,(x&v).bit_count())
    for s in range(k):
        y=(1<<s)-1 | (((1<<(k-s))-1)<<k)
        dy=bfs(y); d=dx[y]; R=adj[y]
        e=lambda u,v,h:du[u][v]==h
        blocks,mixed=layers(L,R,dy.__getitem__,dx.__getitem__,d,e)
        good=all(maximum_matching(A,B,lambda a,b:e(a,b,h))==len(A)==len(B)
                 for A,B,h in blocks)
        w,et,(bt,mt)=typed(k,t,s)
        assert [(len(A),len(B),h) for A,B,h in blocks]==[
            (sum(w[a] for a in A),sum(w[b] for b in B),h) for A,B,h in bt]
        assert mixed==mt
        if t<=2 or s==0:
            assert good==predicted(k,t,s),(k,t,s)
        if t<=2 and good: assert not mixed
    return k


if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--max-k',type=int,default=80)
    p.add_argument('--literal-max-k',type=int,default=5)
    args=p.parse_args()
    print('type/Hall cases:',check_types(args.max_k),flush=True)
    cnt=0
    for k in range(3,args.literal_max_k+1):
        for t in range(1,k-1):
            cnt+=literal(k,t)
    print('literal BFS and matching pair orbits:',cnt,flush=True)
