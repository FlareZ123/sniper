#!/usr/bin/env python3
"""Signed two-figure decomposition and deletion-only repair obstruction.
Standard-library replay, independent of discovery SAT. Use optional seed 5/6/7.
"""
from collections import Counter, defaultdict, deque
import sys
from verify_overlap_repair_agent14 import matching
from verify_overlap_lift_agent14 import lift, directions


def add(p,v):
    return tuple(a+b for a,b in zip(p,v))


def neg(v):
    return tuple(-a for a in v)


def unit_paths(f,d):
    paths=[]
    starts=sorted(p for p in f if add(p,neg(d)) not in f)
    for p0 in starts:
        p=p0
        m=0
        path=[]
        while p in f:
            a=f[p]-m
            assert 0<=a<=2
            if a==1:
                if not path:
                    path=[p]
                path.append(add(p,d))
            elif path:
                assert len(path)>=2
                paths.append(tuple(path))
                path=[]
            p=add(p,d)
            m=a
        assert m==0 and not path
    for path in paths:
        assert f[path[0]]==f[path[-1]]==1
        assert all(f[p]==2 for p in path[1:-1])
    return paths


def graph(f,D):
    G={p:[] for p in f if f[p]==1}
    for k,d in enumerate(D):
        for path in unit_paths(f,d):
            a,b=path[0],path[-1]
            sign=(len(path)-2)%2
            G[a].append((b,sign,k,path))
            G[b].append((a,sign,k,path[::-1]))
    return G


def colors(G):
    C={}
    for p0 in sorted(G):
        if p0 in C:
            continue
        C[p0]=0
        Q=deque([p0])
        while Q:
            p=Q.popleft()
            for q,s,k,path in G[p]:
                t=C[p]^s
                if q in C:
                    if C[q]!=t:
                        return None
                else:
                    C[q]=t
                    Q.append(q)
    return C


def control():
    A={(x,y,0) for x in (0,1) for y in (0,1)}
    B={add(p,(1,0,0)) for p in A}
    f=Counter(A)+Counter(B)
    D=[(1,0,0),(0,1,0)]
    C=colors(graph(f,D))
    assert C is not None
    for c in (0,1):
        S={p for p in f if f[p]==2 or C[p]==c}
        assert len(S)==4
        for d in D:
            assert len(matching(S,d))==2


def direct_connected(G):
    root=min(G)
    Q=deque([root])
    seen={root}
    while Q:
        p=Q.popleft()
        for q,s,k,path in G[p]:
            if len(path)==2 and q not in seen:
                seen.add(q)
                Q.append(q)
    return len(seen)==len(G)


def cnf(S,D):
    R=sorted(S)
    idx={p:i for i,p in enumerate(R)}
    n=len(R)
    nv=n
    clauses=[]
    for d in D:
        e={}
        for i,p in enumerate(R):
            if add(p,d) in idx:
                nv+=1
                e[i]=nv
        for i,p in enumerate(R):
            x=i+1
            a=e.get(i)
            b=e.get(idx.get(add(p,neg(d))))
            for t in (a,b):
                if t is not None:
                    clauses.append((-t,x))
            clauses.append(tuple([-x]+[t for t in (a,b) if t is not None]))
            if a is not None and b is not None:
                clauses.append((-a,-b))
    return n,nv,clauses


def make_up(cls,nv):
    # Positive and negative literal indices occupy disjoint Python-list slots.
    occ=[[] for _ in range(2*nv+1)]
    for j,c in enumerate(cls):
        for l in c:
            occ[l].append(j)
    units=[c[0] for c in cls if len(c)==1]
    def up(seed):
        val=[0]*(nv+1)
        trail=[]
        for l in units+list(seed):
            a=abs(l)
            s=1 if l>0 else -1
            if val[a]==-s:
                return False
            if not val[a]:
                val[a]=s
                trail.append(l)
        k=0
        while k<len(trail):
            l=trail[k]
            k+=1
            for j in occ[-l]:
                c=cls[j]
                unknown=0
                last=0
                sat=False
                for t in c:
                    v=val[abs(t)]*(1 if t>0 else -1)
                    if v==1:
                        sat=True
                        break
                    if v==0:
                        unknown+=1
                        last=t
                if sat:
                    continue
                if unknown==0:
                    return False
                if unknown==1:
                    a=abs(last)
                    s=1 if last>0 else -1
                    val[a]=s
                    trail.append(last)
        return True
    return up


def eliminate(S,D,edges):
    n,nv,cls=cnf(S,D)
    up=make_up(cls,nv)
    excluded=set()
    counts=[]
    stop=nv if edges else n
    while True:
        new=set()
        seed=[-i for i in sorted(excluded)]
        for i in range(1,stop+1):
            if i not in excluded and not up(seed+[i]):
                new.add(i)
        excluded.update(new)
        counts.append(len(new))
        if not new or all(i in excluded for i in range(1,n+1)):
            break
    assert all(i in excluded for i in range(1,n+1))
    return counts


EXPECT={
    5:{1:(723,[144,130,142,112,120,64,11]),2:(979,[916,1312,1576,927]),
       3:(1162,[468,644,50]),4:(1262,[554,576,132])},
    6:{1:(697,[132,132,156,116,106,50,5]),2:(951,[1286,816,1612,865]),
       3:(1132,[448,640,44]),4:(1230,[540,646,44])},
}
EXPECT[7]=EXPECT[5]


def explicit_cycle(G):
    P=[(-4,-23,-3),(-3,-23,-3),(-3,-22,-3),(-3,-17,-2),
       (-3,-15,-2),(-4,-19,-2),(-3,-19,-2),(-3,-19,-3),(-4,-23,-3)]
    K=[0,1,4,1,3,0,2,3]
    signs=[]
    for a,b,k in zip(P,P[1:],K):
        matches=[(s,path) for q,s,j,path in G[a] if q==b and j==k]
        assert len(matches)==1
        signs.append(matches[0][0])
        if matches[0][0]:
            assert matches[0][1][1:-1]==((-3,-16,-2),)
    assert signs==[0,0,0,1,0,0,0,0]


def run(b):
    labels,_=lift(b)
    for q in (1,2,3,4):
        f=Counter((x,a*q+c,z) for (x,y,z),(a,c) in labels.items())
        D=directions(q)
        if q>=2:
            assert max(f.values())==2
            G=graph(f,D)
            assert colors(G) is None
            if q==4:
                assert sum(n==2 for n in f.values())==18
                assert direct_connected(G)
                assert any(len(path)==3 for E in G.values() for _,_,_,path in E)
                if b==6:
                    explicit_cycle(G)
        rounds=eliminate(set(f),D,edges=(q==2))
        assert (len(f),rounds)==EXPECT[b][q], (b,q,len(f),rounds)
        print(f"seed {b}, target {q}: {len(f)} sites, excluded {rounds}: PASS",flush=True)


if __name__=="__main__":
    control()
    for b in map(int,sys.argv[1:] or ["5","6","7"]):
        run(b)
