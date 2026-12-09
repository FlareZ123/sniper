#!/usr/bin/env python3
"""Decide existence of a monotone-matched compatible group certificate.
Independent exhaustive comparator and obstruction families; Python 3 stdlib.
"""
from functools import lru_cache
from itertools import product
from random import Random
from collections import deque


def quotas(w,z,C):
    k=len(w);d=[sum(a)-sum(b) for a,b in zip(w,z)]
    den=C**k-1
    numer=[sum(C**(k-1-j)*d[(r-j)%k] for j in range(k)) for r in range(k)]
    if any(x<0 or x%den for x in numer):return None
    F=tuple(x//den for x in numer)
    if sum(F)>sum(map(len,w))-1:return None
    return F


def lane_automaton(w,z,C,I,F):
    z=z or (0,)
    a=[0];t=[0]
    for x in w:a.append(a[-1]+x)
    for x in z:t.append(t[-1]+x)
    begin=(0,0,0,0);end=(len(z),len(w),I,F)
    # Prefix vertex = (target group count, source cut, incoming prefix, outgoing prefix).
    # Last coordinate is uniquely determined by the first three.
    @lru_cache(None)
    def nexts(v):
        j,p,b,f=v
        if j==len(z):return ()
        out=[]
        for h in range(p,len(w)+1):
            A=a[h]-a[p]
            for i in range((z[j]-A)%C,I-b+1,C):
                g=(A+i-z[j])//C
                if g<0 or f+g>F:continue
                u=(j+1,h,b+i,f+g)
                if u==end or u[0]<len(z) and nexts(u):out.append(u)
        return tuple(out)
    return begin,end,nexts


def compatible(w,z,C):
    """Return (certificate, boundary order, explored states), or None.
    Each certificate row is a tuple of (p,h,incoming,outgoing,goal).
    """
    k=len(w);assert k>1 and len(z)==k and C>=2 and any(w) and any(z)
    if sum(map(len,z))>sum(map(len,w)):return None
    assert all(1<=x<C for row in w+z for x in row)
    F=quotas(w,z,C)
    if F is None:return None
    automata=[lane_automaton(w[r],z[r],C,F[(r-1)%k],F[r]) for r in range(k)]
    starts=tuple((a,a) for a,b,nx in automata)
    ends=tuple((b,b) for a,b,nx in automata)
    if any(not nx(a) for a,b,nx in automata):return None
    def valid(state):
        for r,(u,v) in enumerate(state):
            U,V=state[(r+1)%k]
            if u[3]>V[2] or U[2]>v[3]:return False
        return True
    todo=[starts];previous={starts:None}
    for s in todo:
        if s==ends:
            chain=[];cur=s
            while previous[cur] is not None:
                old,r=previous[cur];chain.append((r,cur[r]));cur=old
            chain.reverse();cert=[[] for _ in range(k)];order=[]
            for r,(u,v) in chain:
                order.append((r,u[0]))
                if u!=v:
                    goal=(z[r] or (0,))[u[0]]
                    cert[r].append((u[1],v[1],v[2]-u[2],v[3]-u[3],goal))
            return tuple(map(tuple,cert)),tuple(order),len(previous)
        for r,(u,v) in enumerate(s):
            a,b,nx=automata[r]
            if (u,v)==(b,b):continue
            choices=((b,b),) if v==b else tuple((v,h) for h in nx(v))
            for h in choices:
                t=s[:r]+(h,)+s[r+1:]
                if t not in previous and valid(t):previous[t]=(s,r);todo.append(t)
    return None


@lru_cache(None)
def all_lane(w,z,C,I,F):
    # Independent exhaustive enumeration; no use of lane_automaton.
    z=z or (0,)
    def go(j,p,Ileft,Fleft):
        if j==len(z):
            if p==len(w) and Ileft==Fleft==0:yield ()
            return
        for h in range(p,len(w)+1):
            A=sum(w[p:h])
            for i in range(Ileft+1):
                f,d=divmod(A+i-z[j],C)
                if d or not 0<=f<=Fleft:continue
                for tail in go(j+1,h,Ileft-i,Fleft-f):
                    yield ((p,h,i,f,z[j]),)+tail
    return tuple(go(0,0,I,F))


def matched_edges(cert):
    k=len(cert);E=[]
    for r,row in enumerate(cert):
        a=[i for i,g in enumerate(row) for _ in range(g[3])]
        b=[j for j,g in enumerate(cert[(r+1)%k]) for _ in range(g[2])]
        assert len(a)==len(b)
        E.extend(((r,i),((r+1)%k,j)) for i,j in zip(a,b))
    return E


def check_order(cert,order=None):
    k=len(cert);vertices=[(r,i) for r,row in enumerate(cert) for i in range(len(row)+1)]
    edges=[((r,i),(r,i+1)) for r,row in enumerate(cert) for i in range(len(row))]
    for (r,i),(s,j) in matched_edges(cert):
        edges.extend([((r,i),(s,j+1)),((s,j),(r,i+1))])
    if order is not None:
        assert sorted(order)==sorted(vertices)
        pos={v:i for i,v in enumerate(order)}
        return all(pos[a]<pos[b] for a,b in edges)
    deg=dict.fromkeys(vertices,0);adj={v:[] for v in vertices}
    for a,b in edges:deg[b]+=1;adj[a].append(b)
    q=deque(v for v in vertices if deg[v]==0);n=0
    while q:
        a=q.popleft();n+=1
        for b in adj[a]:
            deg[b]-=1
            if deg[b]==0:q.append(b)
    return n==len(vertices)


def exhaustive(w,z,C):
    F=quotas(w,z,C)
    if F is None:return None
    for cert in product(*(all_lane(w[r],z[r],C,F[(r-1)%len(w)],F[r]) for r in range(len(w)))):
        if check_order(cert):return cert
    return None


def check_cert(w,z,C,cert):
    for r,row in enumerate(cert):
        assert tuple(g[4] for g in row)==(z[r] or (0,))
        p=0
        for a,b,I,f,t in row:
            assert p==a<=b and min(I,f)>=0
            assert sum(w[r][a:b])+I==C*f+t;p=b
        assert p==len(w[r])
        assert sum(g[3] for g in row)==sum(g[2] for g in cert[(r+1)%len(w)])


def unit_source_cert(w,z,C):
    assert all(x==1 for row in w for x in row)
    F=quotas(w,z,C)
    if F is None:return None
    cert=[]
    for r,row in enumerate(z):
        goals=row or (0,);left=F[(r-1)%len(w)];p=0;out=[]
        for j,t in enumerate(goals):
            f=F[r] if j==0 else 0
            I=min(left,C*f+t);A=C*f+t-I;left-=I
            out.append((p,p+A,I,f,t));p+=A
        assert left==0 and p==len(w[r]);cert.append(tuple(out))
    cert=tuple(cert);check_cert(w,z,C,cert);assert check_order(cert)
    return cert


def random_path(w,C,rng):
    k=len(w);w=[list(x) for x in w]
    for _ in range(rng.randrange(1,2*sum(map(len,w))+1)):
        choices=[(r,i) for r,row in enumerate(w) for i in range(len(row)-1)]
        if not choices:break
        r,i=rng.choice(choices);q,d=divmod(sum(w[r][i:i+2]),C)
        w[r][i:i+2]=[d] if d else []
        if q:
            s=(r+1)%k;w[s].insert(rng.randrange(len(w[s])+1),1)
    return tuple(map(tuple,w))


def main():
    rng=Random(17061206);checks=bad=states=unit=0
    for C in range(2,7):
        for k in range(2,5):
            for i in range(60):
                w=tuple(tuple(rng.randrange(1,C) for _ in range(rng.randrange(5))) for _ in range(k))
                if not any(w):continue
                z=random_path(w,C,rng) if i%2 else tuple(tuple(rng.randrange(1,C) for _ in range(rng.randrange(5))) for _ in range(k))
                if not any(z):continue
                a=compatible(w,z,C);b=exhaustive(w,z,C)
                assert bool(a)==bool(b),(C,k,w,z)
                if a:
                    check_cert(w,z,C,a[0]);assert check_order(a[0],a[1]);states+=a[2]
                else:bad+=1
                checks+=1
                if i%4==1:
                    w=tuple((1,)*rng.randrange(7) for _ in range(k))
                    if not any(w):continue
                    z=random_path(w,C,rng);assert unit_source_cert(w,z,C);unit+=1
    for C in range(4,21):
        for k in range(2,6):
            w=((C-1,C-1),)*k;z=((1,C-2),)*k
            assert quotas(w,z,C)==(1,)*k
            assert len(all_lane(w[0],z[0],C,1,1))==1
            assert compatible(w,z,C) is None and exhaustive(w,z,C) is None
    for k in range(2,6):
        w=((2,1,2,2),)*k;z=((1,2,1,1),)*k
        assert quotas(w,z,3)==(1,)*k
        assert len(all_lane(w[0],z[0],3,1,1))==1
        assert compatible(w,z,3) is None and exhaustive(w,z,3) is None
    print(dict(comparisons=checks,negative=bad,states_explored_successes=states,unit_sources=unit,obstruction_families=72))

if __name__=='__main__':main()
