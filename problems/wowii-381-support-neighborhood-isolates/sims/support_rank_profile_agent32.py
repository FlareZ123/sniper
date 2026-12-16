#!/usr/bin/env python3
"""Exact cyclic connected-graph extension of the isolated-support profile.
Standard-library set-cover oracle; no reuse of prior tree census.
"""
from functools import lru_cache
from random import Random
import argparse


def vertex(g):
    g.append(set())
    return len(g)-1


def edge(g,u,v):
    assert u!=v and v not in g[u]
    g[u].add(v); g[v].add(u)


def attach(g,u):
    v=vertex(g); edge(g,u,v); return v


def path(g,n):
    p=[vertex(g)]
    for _ in range(n-1): p.append(attach(g,p[-1]))
    return p


def connector(g,u,v,L):
    for _ in range(L-1): u=attach(g,u)
    edge(g,u,v)


def leaf(g,u,n=1):
    for _ in range(n): attach(g,u)


def free_triangle(g,u):
    x=attach(g,u); y=attach(g,u); edge(g,x,y)


def paid_tail(g,z,r):
    if r==0:
        free_triangle(g,z); return z
    u=z
    for _ in range(2*r-1): u=attach(g,u)
    free_triangle(g,u)
    return u


def support_set(g):
    return {next(iter(a)) for a in g if len(a)==1}


def gamma_t(g):
    """All supports forced; exact set cover on the residual targets."""
    n=len(g); S=support_set(g)
    dominated=set().union(*(g[u] for u in S)) if S else set()
    targets=set(range(n))-dominated
    if not targets: return len(S)
    target_mask=sum(1<<u for u in targets)
    covers={sum(1<<w for w in g[v] if w in targets) for v in range(n) if v not in S}
    covers.discard(0)
    # Dominated cover sets are never needed in an optimum.
    ordered=sorted(covers,key=lambda x:(-x.bit_count(),x))
    maximal=[]
    for x in ordered:
        if not any(x&y==x for y in maximal): maximal.append(x)
    by={u:[x for x in maximal if x>>u&1] for u in targets}
    assert all(by.values())
    @lru_cache(None)
    def go(mask):
        if not mask: return 0
        u=min((u for u in targets if mask>>u&1),key=lambda u:len(by[u]))
        nexts={mask&~x for x in by[u]}
        return 1+min(go(z) for z in nexts)
    return len(S)+go(target_mask)


def params(g):
    S=support_set(g); assert S
    A={u for u in S if not(g[u]&S)}
    N=set().union(*(g[u] for u in S))
    I={v for v in N if not(g[v]&N)}
    mu=sum(map(len,g))//2-len(g)+1
    return gamma_t(g),max(len(g[u]) for u in S),len(S),len(A),mu,len(I)


def rankmax(s,d):
    x=(s+1)//2
    r=s*(d-1)-2*x
    return x-s+1+r*(r-1)//2


def feasible(k,d,s,a,mu):
    if not(k>=2 and d>=2 and 1<=s<=k and 0<=a<=s and mu>=1):return False
    if s-a==1 or (d==2 and s>a):return False
    e=k-s
    if a>0:return e>=1
    if e>0:return True
    return mu<=rankmax(s,d)


def zero_extra(k,d,s,mu):
    """All selected vertices supports: exact cycle-rank range."""
    assert k==s and 1<=mu<=rankmax(s,d)
    g=[]
    groups=[path(g,2+(s%2 if i==0 else 0)) for i in range(s//2)]
    S=[u for B in groups for u in B]; assert len(S)==s
    for u in S:leaf(g,u)
    c=len(groups)
    cap={u:d-len(g[u]) for u in S}
    rmax=sum(cap.values()); r=None
    for t in range(2*c,rmax+1):
        if 1-c+(t+1)//2<=mu<=1-c+t*(t-1)//2:
            r=t;break
    assert r is not None
    ports=[]
    for B in groups:
        u,v=B[0],B[-1]
        x,y=attach(g,u),attach(g,v)
        cap[u]-=1;cap[v]-=1;ports.append((x,y))
    R=[u for p in ports for u in p]
    for u in S:
        while cap[u]>0 and len(R)<r:
            R.append(attach(g,u));cap[u]-=1
    assert len(R)==r
    # Cycle of support-components using two ports each, as a matching in R.
    for i in range(c): edge(g,ports[i][1],ports[(i+1)%c][0])
    for i in range(2*c,r-1,2):edge(g,R[i],R[i+1])
    if r%2:edge(g,R[-1],R[0])
    want=mu+c-1
    have=(r+1)//2
    for i in range(r):
        for j in range(i):
            if have<want and R[i] not in g[R[j]]:
                edge(g,R[i],R[j]);have+=1
    assert have==want
    if max(map(lambda u:len(g[u]),S))<d: leaf(g,S[0],d-len(g[S[0]]))
    return g


def construction(k,d,s,a,mu):
    assert feasible(k,d,s,a,mu)
    e=k-s;b=s-a
    if a==0 and e==0:return zero_extra(k,d,s,mu)
    g=[]
    if a==0:
        S=path(g,s)
        for u in S:leaf(g,u)
        z=paid_tail(g,S[0],e)
        leaf(g,S[0],d-len(g[S[0]]))
        for _ in range(mu-1):free_triangle(g,z)
        return g
    h=min(a,e)
    hubs=[vertex(g) for _ in range(h)]
    for i in range(a):
        u=attach(g,hubs[i%h]);leaf(g,u,d-1)
    for i in range(1,h):connector(g,hubs[i-1],hubs[i],2)
    if b:
        S=path(g,b)
        for u in S:leaf(g,u)
        connector(g,hubs[-1],S[0],3)
    paid_tail(g,hubs[0],e-h)
    for _ in range(mu-1):free_triangle(g,hubs[0])
    return g


def check(g, expected=None):
    k,d,s,a,mu,I=params(g)
    assert mu>=1
    assert feasible(k,d,s,a,mu),(k,d,s,a,mu,I)
    assert I<=(d-1)*a+min(a,k-s),(k,d,s,a,mu,I)
    if expected is not None:
        assert (k,d,s,a,mu)==expected,(expected,(k,d,s,a,mu,I))
        assert I==(d-1)*a+min(a,k-s)
        S=support_set(g);A={u for u in S if not(g[u]&S)}
        N=set().union(*(g[u] for u in S))
        J={v for v in N if not(g[v]&N)}
        if a:
            assert all(len(g[u])==d for u in A)
            assert set().union(*(g[u] for u in A))==J
            # Check forest component count in isolated-support incidence graph.
            W=A|J; seen=set(); comps=0; edges=0
            for u in W:
                edges+=len(g[u]&W)
                if u not in seen:
                    comps+=1; q=[u]; seen.add(u)
                    for v in q:
                        for w in g[v]&W:
                            if w not in seen:seen.add(w);q.append(w)
            assert edges//2==len(W)-comps and comps==min(a,k-s)
    return I


def brute(g):
    n=len(g);masks=[sum(1<<u for u in a) for a in g]
    return min(x.bit_count() for x in range(1<<n) if all(x&m for m in masks))


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--max-k',type=int,default=10);ap.add_argument('--random',type=int,default=4000);args=ap.parse_args()
    examples=zero=0
    for k in range(2,args.max_k+1):
        for d in range(2,7):
            for s in range(1,k+1):
                for a in range(s+1):
                    if a==0 and s==k and d>=3:
                        M=rankmax(s,d)
                        mus=range(1,M+1) if M<=80 else sorted({1,2,3,M//2,M-1,M})
                    else:mus=(1,2,5)
                    for mu in mus:
                        if not feasible(k,d,s,a,mu):continue
                        g=construction(k,d,s,a,mu);check(g,(k,d,s,a,mu));examples+=1;zero+=s==k
    print('sharp constructions:',examples,'all-support rank cases:',zero,flush=True)
    rng=Random(320381);checked=small=0
    for _ in range(args.random):
        # Random connected core with cycles, then attach designated leaves.
        n=rng.randint(3,14);g=[set() for _ in range(n)]
        for v in range(1,n):edge(g,v,rng.randrange(v))
        p=rng.random()*0.5
        for i in range(n):
            for j in range(i):
                if j not in g[i] and rng.random()<p:edge(g,i,j)
        if sum(map(len,g))//2==n-1:
            choices=[(i,j) for i in range(n) for j in range(i) if j not in g[i]]
            if choices:edge(g,*rng.choice(choices))
        for v in rng.sample(range(n),rng.randint(1,min(n,4))):leaf(g,v,rng.randint(1,2))
        if not support_set(g):continue
        check(g);checked+=1
        if len(g)<=13 and small<250:
            assert gamma_t(g)==brute(g);small+=1
    print('random cyclic graphs:',checked,'brute oracle comparisons:',small)
    print('PASS: sharp fixed-rank profiles, exact support-incidence equality, feasibility and cycle-rank cap')

if __name__=='__main__':main()
