#!/usr/bin/env python3
"""Exact independent forced-path evaluator for two nearly-deleted hubs.

No numerical approximations; inclusion-exclusion only over ordinary deletions.
M is n-3, so there are M+1 ordinary vertices. A virtual edge is a
specified route through one or both hubs, not an actual ordinary edge.
"""
from functools import lru_cache
from itertools import combinations
from math import comb, factorial, isqrt
from random import Random


def edge(a,b):
    assert a != b
    return tuple(sorted((a,b)))


def powerset(es):
    for i in range(len(es)+1):
        yield from combinations(es,i)


@lru_cache(None)
def words(f,k):
    return (1<<k)*sum(comb(f,q)*factorial(q+k) for q in range(f+1))


@lru_cache(None)
def forced(M,y,z,es):
    """Ordinary simple y-z paths containing every distinct edge in es."""
    assert y != z and len(es)==len(set(es))
    adj={y:[],z:[]}
    for a,b in es:
        adj.setdefault(a,[]).append(b)
        adj.setdefault(b,[]).append(a)
    if max(map(len,adj.values()))>2 or len(adj[y])>1 or len(adj[z])>1:
        return 0
    seen=set(); k=0
    for a in adj:
        if a in seen: continue
        todo=[a]; comp=set()
        while todo:
            v=todo.pop()
            if v in comp: continue
            comp.add(v); todo.extend(adj[v])
        seen |= comp
        d=sum(len(adj[v]) for v in comp)
        if d != 2*(len(comp)-1): return 0
        if y in comp and z in comp:
            return int(d==2*len(es))
        if y not in comp and z not in comp:
            k+=1
    return words(M+1-len(adj),k)


def path(M,y,z,F,P=()):
    if y==z: return int(not P)
    if len(set(P))<len(P): return 0
    y,z=edge(y,z)
    return sum((-1)**len(D)*forced(M,y,z,tuple(sorted(P+D)))
               for D in powerset(tuple(sorted(set(F)-set(P)))))


def ordinary(M,F,S,T,e,y,z):
    a=edge(y,z); assert a not in F
    P=tuple(combinations(sorted(S),2)); R=tuple(combinations(sorted(T),2))
    ans=path(M,y,z,F)-1
    ans+=sum(path(M,y,z,F,(p,)) for p in P+R)
    ans+=sum(path(M,y,z,F,(p,q)) for p in P for q in R if p!=q)
    if e:
        ans+=sum(path(M,y,z,F,(edge(u,v),)) for u in S for v in T if u!=v)
    return ans


def hub(M,F,S,T,e,y):
    assert y in T
    ans=0
    for z in T-{y}:
        ans+=path(M,y,z,F)
        ans+=sum(path(M,y,z,F,(p,)) for p in combinations(sorted(S),2))
    if e:
        ans+=sum(path(M,y,z,F) for z in S)
    return ans


def cap(M,F,S,T,e):
    F=set(F); S=set(S); T=set(T)
    active=S|T|{v for f in F for v in f}
    fresh=[v for v in range(M+1) if v not in active][:2]
    A=active|set(fresh)
    ans=[ordinary(M,F,S,T,e,y,z) for y,z in combinations(sorted(A),2)
         if edge(y,z) not in F]
    ans.extend(hub(M,F,S,T,e,y) for y in T)
    ans.extend(hub(M,F,T,S,e,y) for y in S)
    if e: ans.append(sum(path(M,y,z,F) for y in S for z in T))
    return max(ans,default=0)


def literal(M,F,S,T,e):
    m=M+1; x=m; v=m+1; n=m+2
    E=set(combinations(range(m),2))-set(F)
    E|={edge(x,y) for y in S}|{edge(v,y) for y in T}
    if e:E.add(edge(x,v))
    A=[0]*n
    for y,z in E:
        A[y]|=1<<z; A[z]|=1<<y
    vals=[]
    for y,z in E:
        @lru_cache(None)
        def go(w,seen):
            cand=A[w]&~seen
            ans=int(bool(cand&(1<<z)))
            cand&=~(1<<z)
            while cand:
                bit=cand&-cand; cand^=bit
                ans+=go(bit.bit_length()-1,seen|bit)
            return ans
        vals.append(go(y,1<<y)-1)
    return max(vals,default=0)


def qs(M):
    q=[1]
    for l in range(1,M):q.append(1+l*q[-1])
    return lambda j:q[M-j]


def U(s,t,j,Q):
    D=Q(2)-Q(3); H=Q(2)-2*Q(3)
    return (t-1)*Q(1)+s*(s-1)*(t-1)*D-(s-1)*j*H


def W(s,t,j,Q):
    D=Q(2)-Q(3); H=Q(2)-2*Q(3)
    return ((t-1)*Q(1)+(s-1)*(s-2)*(t-1)*D-(s-2)*(j-1)*H
            +(s-1)*(t-1)*Q(2)-(j-1)*(Q(2)-1))


def detach_loss(d,Q):
    return (d-1)*(2*(Q(2)-Q(3))
        +4*comb(d-2,2)*(Q(3)-2*Q(4)+Q(5))
        +4*(d-2)*(Q(3)-Q(4)))


def shape(s,t,j):
    return set(range(s)),set(range(j))|set(range(s,s+t-j))


def root(M,K):
    disc=(2*K-1)**2-12*M
    assert disc>=0
    s=max(1,(2*K-1-isqrt(disc))//6)
    while s*(2*K-3*s-1)<M:s+=1
    while s>1 and (s-1)*(2*K-3*(s-1)-1)>=M:s-=1
    return s


def nested_hub(s,K,Q):
    t=K+2-s
    if s==t:return W(s,t,s,Q)
    return max(U(s,t,s,Q),W(t,s,s,Q))


def main():
    rng=Random(64); count=0
    for M in range(4,9):
        E=list(combinations(range(M+1),2))
        for _ in range(35):
            F=set(rng.sample(E,rng.randrange(4)))
            S=set(rng.sample(range(M+1),rng.randrange(4)))
            T=set(rng.sample(range(M+1),rng.randrange(4)))
            e=rng.randrange(2)
            assert cap(M,F,S,T,e)==literal(M,F,S,T,e),(M,F,S,T,e)
            count+=1
    print('literal two-hub graphs:',count)
    count=0
    for M in [40,60,100]:
        Q=qs(M)
        # Detached deletion loss, every possible overlap and single-deletion
        # endpoint category (including support and two fresh vertices).
        for d in [3,4,5]:
            K=2*d-3
            S,T=shape(d,d,d)
            f=edge(d,d+1)
            assert hub(M,{f},S,T,0,0)==W(d,d,d,Q)-detach_loss(d,Q)
            chosen=min(U(d-1,d,d-1,Q),W(d,d,d,Q)-detach_loss(d,Q))
            if d in [3,4]:assert chosen==W(d,d,d,Q)-detach_loss(d,Q)
            else:assert chosen==U(d-1,d,d-1,Q)
            if d==3:assert chosen<2*Q(1)+2
            for j in range(d+1):
                S,T=shape(d,d,j)
                active=S|T; A=active|{len(active),len(active)+1}
                for f in combinations(sorted(A),2):
                    # exact hub maximum; the ordinary anchor is irrelevant
                    # to the lower bound, and for chosen types verified below.
                    c=max([hub(M,{f},S,T,0,y) for y in T]+
                          [hub(M,{f},T,S,0,y) for y in S])
                    assert c>=chosen,(M,d,j,f)
                    if c==chosen:assert d in (3,4) and j==d and not set(f)&S
                    count+=1
            S,T=shape(d,d,d)
            if d in (3,4):assert cap(M,{edge(d,d+1)},S,T,0)==chosen
            else:
                S,T=shape(d-1,d,d-1)
                assert cap(M,set(),S,T,0)==chosen
    print('single-deletion hub comparisons:',count)
    count=0
    for M in [12,25,60]:
        Q=qs(M)
        for j in range(3):
            S,T=shape(2,2,j)
            c=cap(M,set(),S,T,0)
            base=Q(1)-1+4*(Q(2)-Q(3))
            assert (c==base if j==2 else c>base)
            count+=1
        # Low constant budget: wedge vs matching; triangle vs matching.
        for b in range(4):
            matching={edge(2*i,2*i+1) for i in range(b)}
            cand=cap(M,matching,{0},{0},1)
            if b==1:assert cand==Q(1)-1-Q(2)
            if b==2:
                c=cap(M,{(0,1),(0,2)},{0},{0},1)
                assert c==Q(1)-2*Q(2) and c<cand
            if b==3:
                c=cap(M,{(0,1),(0,2),(1,2)},{0},{0},1)
                assert c==Q(1)-1-4*Q(2)+4*Q(3) and c<cand
            count+=1
    print('small-budget exact cap checks:',count)
    count=0
    for M in [100,300,1000,3000,10000]:
        Q=qs(M)
        for K in range(2*isqrt(M),min(M//3,8*isqrt(M))+1,max(1,isqrt(M)//3)):
            s=root(M,K)
            v=nested_hub(s,K,Q)
            # At moderate scales the root need not win: report only
            # trials sufficiently separated from the finite-size crossover.
            if K<3*isqrt(M) or M//K<5:continue
            allv=[nested_hub(i,K,Q) for i in range(1,(K+2)//2+1)]
            assert v==min(allv) and allv.count(v)==1,(M,K,s)
            count+=1
    print('supercritical complete nested-degree scans:',count)


if __name__=='__main__':main()
