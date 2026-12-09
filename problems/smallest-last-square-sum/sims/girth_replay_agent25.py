#!/usr/bin/env python3
"""Independent checks of the circulant and the high-girth lifting lemma."""
from collections import deque
from fractions import Fraction as F
import random


def base(d, L):
    k = d - 1
    n = k * L
    A = list(range(1, d // 2)) + [k]
    E = sorted({tuple(sorted((x, (x + a) % n))) for x in range(n) for a in A})
    return n, E


def graph(n, E):
    adj = [set() for _ in range(n)]
    for a, b in E:
        assert a != b and b not in adj[a]
        adj[a].add(b); adj[b].add(a)
    return adj


def cost(adj, order, greedy=False):
    n = len(adj)
    deg = [len(a) for a in adj]
    hist = [0] * (max(deg, default=0) + 1)
    for d in deg: hist[d] += 1
    alive = [True] * n
    answer = 0
    for v in order:
        assert alive[v]
        d = deg[v]
        if greedy: assert d == next(i for i, count in enumerate(hist) if count)
        answer += d * d
        hist[d] -= 1; alive[v] = False
        for w in adj[v]:
            if alive[w]:
                hist[deg[w]] -= 1; deg[w] -= 1; hist[deg[w]] += 1
    assert not any(alive)
    return answer


def formula(d,L):
    k=d-1;t=d//2;n=k*L
    return L*sum(j*j for j in range(1,d))+2*k, n*t*t+2*(sum(j*j for j in range(2,t+1))+t)


def base_check(d,L):
    n,E=base(d,L); adj=graph(n,E);k=d-1
    assert all(len(a)==d for a in adj)
    D=cost(adj,[x for i in range(k) for x in range(i,n,k)],True)
    U=cost(adj,range(n-1,-1,-1))
    assert (D,U)==formula(d,L)
    return D,U


def short_cycle(adj,g):
    # Return a shortest simple cycle of length below g (or None).
    best=None
    for root in range(len(adj)):
        dist={root:0};parent={root:-1};queue=deque([root])
        while queue:
            u=queue.popleft()
            if 2*dist[u]+1 >= (len(best) if best else g)+1: continue
            for v in sorted(adj[u]):
                if v not in dist:
                    dist[v]=dist[u]+1;parent[v]=u;queue.append(v)
                elif parent[u]!=v and parent[v]!=u:
                    # Reconstruct the two paths to their lowest common ancestor.
                    p=[];w=u
                    while w!=-1:p.append(w);w=parent[w]
                    q=[];w=v
                    while w!=-1:q.append(w);w=parent[w]
                    pos={w:i for i,w in enumerate(p)}
                    j=next(j for j,w in enumerate(q) if w in pos)
                    C=p[:pos[q[j]]+1]+q[:j][::-1]
                    if 3<=len(C)<(len(best) if best else g):
                        assert len(C)==len(set(C)) and all(C[(i+1)%len(C)] in adj[w] for i,w in enumerate(C))
                        best=C
                        if len(best)==3:return best
    return best


def ball(adj,roots,r):
    seen=set(roots);front=set(roots)
    for _ in range(r):
        front=set().union(*(adj[v] for v in front))-seen if front else set()
        seen|=front
    return seen


def lifted(d,L,M,g,seed):
    assert L%2==1
    n,E=base(d,L); k=d-1
    # Bipartite double cover, vertex 2*x+parity.
    BE=sorted({tuple(sorted((2*a+p,2*b+1-p))) for a,b in E for p in (0,1)})
    BN=2*n; rng=random.Random(seed)
    classes=[[2*(i+k*(j%L))+(j%2) for j in range(2*L)] for i in range(k)]
    # L odd, so each list enumerates the entire double-covered class cycle.
    assert len(set(sum(classes,[])))==BN
    internal={}
    for C in classes:
        for j,a in enumerate(C):
            b=C[(j+1)%len(C)];shift=int(j+1==len(C))
            internal[tuple(sorted((a,b)))]=[(a*M+t,b*M+(t+shift)%M) for t in range(M)]
    E2=[]
    for a,b in BE:
        if (a,b) in internal:E2.extend(internal[a,b])
        else:
            perm=list(range(M));rng.shuffle(perm)
            E2.extend((a*M+t,b*M+perm[t]) for t in range(M))
    adj=graph(BN*M,E2); count=0
    while (C:=short_cycle(adj,g)) is not None:
        pair=None
        for i,u in enumerate(C):
            w=C[(i+1)%len(C)]
            a,b=sorted((u,w),key=lambda x:x//M)
            if (a//M,b//M) not in internal:pair=(a,b);break
        assert pair is not None
        a,b=pair; forbidden=ball(adj,[a,b],len(C))
        for a1 in range((a//M)*M,(a//M+1)*M):
            b1=next(w for w in adj[a1] if w//M==b//M)
            if a1 not in forbidden and b1 not in forbidden:break
        else:raise AssertionError('no distant edge; increase M')
        assert b1 not in adj[a] and b not in adj[a1]
        for u,w in [(a,b),(a1,b1)]:adj[u].remove(w);adj[w].remove(u)
        for u,w in [(a,b1),(a1,b)]:adj[u].add(w);adj[w].add(u)
        count+=1
    assert all(len(a)==d for a in adj)
    assert all((u//M)%2 != (v//M)%2 for u,A in enumerate(adj) for v in A)
    peel=[a*M+t for C in classes for t in range(M) for a in C]
    D=cost(adj,peel,True); U=cost(adj,range(BN*M-1,-1,-1))
    assert D==2*M*L*sum(j*j for j in range(1,d))+2*k
    assert U==2*M*formula(d,L)[1]
    return len(adj),count,D,U


def f(x):
    # Finite range suffices for this exact rational replay.
    return max([F(0),F(5,2)*x-F(3,2),3*x-F(13,6)]+[j*x-F(j*j,4) for j in range(4,max(5,int(2*x)+3))])


def potential_check():
    for d in range(3,300):
        a=F(d,2); low=a-F(1,2*d)
        # The supporting line of slope d dominates all lesser slopes at low.
        line=d*low-F(d*d,4) if d>=4 else 3*low-F(13,6)
        lower=[F(0),F(5,2)*low-F(3,2)]
        if d>=4:lower += [3*low-F(13,6)]+[j*low-F(j*j,4) for j in range(4,d)]
        assert line>=max(lower)
        assert f(a)+d*a>=F(3,4)*d*d
        if d%2==0:assert f(a)==a*a
    for n in range(5,300):assert n+F(1,4)>=F(3,4)*(n+2)
    for l in range(300):assert l+F(7,2)-F(1,2)>=F(3,4)*(l+4)
    c,beta=F(130,191),F(80,191)
    ff=lambda j: F(0) if j<=1 else c*j*(2*j+1)/6-beta/(j+1)
    assert ff(2)==F(190,191) and ff(3)==F(435,191) and ff(4)==4
    assert 2*ff(3)-ff(2)-2*beta==4*c
    for d in range(3,1000):
        assert (d+1)*ff(d)-d*ff(d-1)==c*d*d
        assert 2*(ff(d+1)-2*ff(d)+ff(d-1))>=2*beta
        if d%2==0:assert ff(d)<=F(d*d,4)


if __name__=='__main__':
    for d in range(4,42,2):
        for L in range(3,10):base_check(d,L)
    D,U=base_check(32,18); assert (D,U,7*D-9*U)==(187550,145870,20)
    potential_check()
    print('134 direct base checks; exact rational potential checks PASS')
    for p in [(4,3,80,5,251),(4,3,150,6,252),(6,3,150,5,253)]:print(p,lifted(*p))
