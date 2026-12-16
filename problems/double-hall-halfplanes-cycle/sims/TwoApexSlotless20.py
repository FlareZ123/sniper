#!/usr/bin/env python3
"""Exact construction for the two slotless-spare case of P5.3.

Uses matching/reachability/path primitives in TwoApexExposure20.py.
The unbounded proof is separate; these diagnostics exercise the constructions.
"""
from TwoApexExposure20 import (contains, double_hall, matching, reach, trace,
                             inverse, add_links, components, verify, types)
from collections import Counter, deque
from itertools import combinations_with_replacement
import random


def anchor(C,c,m):
    vs=[v for v in range(m) if contains(C[c],v)]
    assert len(vs)<=1
    return vs[0] if vs else None


def single(C,edges,E,M,path,spare,x,p,n):
    """Use spare on x--p, then a chain from the cut color to a p-color."""
    inv=inverse(M);cutset=set(path)
    cuts=[E[inv[c]] for c in path]
    u,v=cuts[0]
    assert x in (u,v)
    current=v if u==x else u
    edges=[e for e in edges if e[2] not in cutset]
    assert contains(C[spare],x,p)
    edges.append((x,p,spare))
    current=add_links(C,edges,current,cuts[1:],path[:-1],n)
    assert contains(C[path[-1]],current,p)
    edges.append((current,p,path[-1]))
    return edges


def bridge_one(C,edges,E,M,path,b,a,x,p,q,n):
    inv=inverse(M);cutset=set(path);cuts=[E[inv[c]] for c in path]
    u,v=cuts[0];assert x in (u,v)
    current=v if x==u else u
    edges=[e for e in edges if e[2] not in cutset]
    assert contains(C[b],x,p) and contains(C[a],p,q)
    edges.extend([(x,p,b),(p,q,a)])
    current=add_links(C,edges,current,cuts[1:],path[:-1],n)
    assert contains(C[path[-1]],current,q)
    edges.append((current,q,path[-1]))
    return edges


def converge(C,E,M,x,y,a,b,p,q,common,n):
    """Two forward chains to common; rotate shared tail; bridge anchors.
    Both cut slots at anchors are oriented outwards in the fixed hull order.
    """
    inv=inverse(M);start,end=M[x],M[y]
    par={common:None};todo=deque([common])
    while todo:
        d=todo.popleft()
        for c in sorted(inv):
            if c not in par and contains(C[c],*E[inv[d]]):
                par[c]=d;todo.append(c)
    def chain(c):
        ret=[c]
        while par[ret[-1]] is not None:ret.append(par[ret[-1]])
        return ret
    A,B=chain(start),chain(end)
    j=next(i for i,c in enumerate(A) if c in B);d=A[j];k=B.index(d)
    tail=A[j:];assert tail==B[k:]
    cutcolors=A[:j+1]+B[:k][::-1]
    assert len(cutcolors)>=2 and len(set(cutcolors))==len(cutcolors)
    link=A[:j]+B[:k][::-1]
    assert len(link)==len(cutcolors)-1
    tailmap={c0:c1 for c0,c1 in zip(tail[1:],tail[:-1])}
    edges=[(*E[e],tailmap.get(c,c)) for e,c in M.items() if c not in cutcolors]
    cuts=[E[inv[c]] for c in cutcolors]
    assert cuts[0][0]==x and cuts[-1][0]==y
    root=components(edges,n);assert root(x)!=root(y)
    assert contains(C[a],x,p) and contains(C[b],y,q) and contains(C[common],p,q)
    edges.extend([(x,p,a),(p,q,common),(q,y,b)])
    current=add_links(C,edges,cuts[0][1],cuts[1:-1],link[:-1],n)
    final=cuts[-1][1]
    assert contains(C[link[-1]],current,final)
    edges.append((current,final,link[-1]))
    return edges,len(tail)>1


def construct(C,m):
    n=m+2;p,q=m,m+1;E=[(i,(i+1)%m) for i in range(m)];cs=set(range(n))
    M=matching(C,E,range(m),cs);assert M is not None
    A=cs-set(M.values());assert len(A)==2
    if len(reach(C,E,M,A))!=2:return None,'not-slotless'
    a,b=sorted(A);R=lambda x:reach(C,E,M,[M[x]])
    edges=[(*E[e],c) for e,c in M.items()]
    common=[c for c in A if contains(C[c],p,q)]
    def finish(ed,case):verify(C,ed,n);return ed,case
    if len(common)==2:
        for d,e in [(a,b),(b,a)]:
            x=anchor(C,d,m)
            if x is None:continue
            par=R(x)
            for k in par:
                for t,s in [(p,q),(q,p)]:
                    if contains(C[k],t):
                        return finish(bridge_one(C,edges,E,M,trace(par,k),d,e,x,s,t,n),'two-common')
        raise AssertionError('no apex reachable from either common anchor')
    if len(common)==1:
        a=common[0];b=next(iter(A-{a}));x=anchor(C,b,m);assert x is not None
        if not contains(C[b],p):p,q=q,p
        assert contains(C[b],p) and not contains(C[b],q)
        X=R(x)
        for d in X:
            if contains(C[d],q):return finish(bridge_one(C,edges,E,M,trace(X,d),b,a,x,p,q,n),'one-common-bridge')
        y=anchor(C,a,m);assert y is not None and y!=x
        Y=R(y);d=next(d for d in X if contains(C[d],p));e=next(e for e in Y if contains(C[e],q))
        path1,path2=trace(X,d),trace(Y,e);assert not(set(path1)&set(path2))
        ed=single(C,edges,E,M,path1,b,x,p,n);ed=single(C,ed,E,M,path2,a,y,q,n)
        return finish(ed,'one-common-separate')
    if not contains(C[a],p):a,b=b,a
    assert contains(C[a],p) and contains(C[b],q)
    x,y=anchor(C,a,m),anchor(C,b,m);assert x is not None and y is not None and x!=y
    X,Y=R(x),R(y)
    I=set(X)&set(Y);K=[c for c in X if c in Y and contains(C[c],p,q)]
    if K:
        ed,tail=converge(C,E,M,x,y,a,b,p,q,K[0],n)
        return finish(ed,'no-common-converge-tail' if tail else 'no-common-converge')
    if not I:
        d=next(d for d in X if contains(C[d],p));e=next(e for e in Y if contains(C[e],q))
    elif any(contains(C[d],p,q) for d in X):
        d=next(d for d in X if contains(C[d],p,q));e=next(e for e in Y if contains(C[e],q))
    else:
        d=next(d for d in X if contains(C[d],p));e=next(e for e in Y if contains(C[e],p,q))
    path1,path2=trace(X,d),trace(Y,e);assert not(set(path1)&set(path2))
    ed=single(C,edges,E,M,path1,a,x,p,n);ed=single(C,ed,E,M,path2,b,y,q,n)
    return finish(ed,'no-common-separate')


def main():
    rng=random.Random(582);counts=Counter();examples={};candidates=0
    for m in range(3,10):
        n=m+2;T=types(m);mask=(1<<m)-1
        A=[c for c in T if (c&mask).bit_count()<=1]
        P=[c for c in T if (c&mask).bit_count()>=2]
        if m==3: trials=combinations_with_replacement(T,n)
        else: trials=(rng.choices(P,weights=[(c&mask).bit_count()**2 for c in P],k=m)+rng.choices(A,k=2) for _ in range(10000))
        for C in trials:
            candidates+=1
            if not double_hall(C,n):continue
            ed,case=construct(C,m);counts[case]+=1
            if ed:examples.setdefault(case,(m,tuple(C),ed))
    print('candidates',candidates,'counts',dict(counts),flush=True)
    for key,value in sorted(examples.items()):print(key,value)
if __name__=='__main__':main()
