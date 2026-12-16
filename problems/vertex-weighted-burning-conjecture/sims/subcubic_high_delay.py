#!/usr/bin/env python3
"""Constructive checks for the subcubic partial-coverage theorem.
No external packages. Every shape at n<=N is generated as a binary-rooted
(n-1)-vertex tree with an extra leaf root, which covers all subcubic trees.
The checked construction is the pendant-block proof in the companion note.
"""
from functools import lru_cache
from itertools import product
import random
import argparse

def root_data(g, root, V):
    p = {root: None}; order = [root]; ch = {u:[] for u in V}
    for u in order:
        for v in g[u]:
            if v in V and v != p[u]:
                assert v not in p
                p[v]=u; ch[u].append(v); order.append(v)
    assert len(order)==len(V)
    sz={u:1 for u in V}; dep={root:0}
    for u in order[1:]:dep[u]=dep[p[u]]+1
    for u in reversed(order[1:]):sz[p[u]]+=sz[u]
    return p,ch,sz,dep

def descendant(ch,u):
    R={u}; todo=[u]
    for v in todo:
        R.update(ch[v]);todo.extend(ch[v])
    return R

def nb(g,S,V):
    return V & (set(S) | {v for u in S for v in g[u]})

def leaf(g,V):
    return next(u for u in V if len(g[u]&V)<=1)

def p5(g,V,root):
    p,ch,sz,dep=root_data(g,root,V)
    h=max((u for u in V if sz[u]>=3),key=dep.__getitem__)
    assert sz[h]==5 and len(ch[h])==2 and all(sz[v]==2 for v in ch[h])
    return h,p,ch,sz

def block(g,V):
    n=len(V);assert n>=8 and n%2==0
    r=leaf(g,V);p,ch,sz,dep=root_data(g,r,V)
    # Both orientations of every edge, since a small side may contain r.
    for u in V-{r}:
        if sz[u] in (3,4) or n-sz[u] in (3,4):
            X=descendant(ch,u)
            if len(X) not in (3,4):X=V-X
            c=next(v for v in X if len(g[v]&X)>=2)
            if len(X)==3:X.add(leaf(g,V-X))
            return X,{c}
    h,p,ch,sz=p5(g,V,r);a=p[h]
    assert a is not None and a!=r
    X=descendant(ch,a);m=len(X);R=V-X
    assert m in (6,7,8,11)
    if m==6:
        if len(R)==2:return X|R,{h,next(iter(R))}
        q=next(v for v in g[a] if v in R)
        z,_,ch2,_=p5(g,R,q)
        c=ch2[z][0];Y=descendant(ch2,c)
        assert len(Y)==2
        return X|Y,{h,c}
    if m==7:
        if len(R)==1:return X|R,{h,a}
        q=next(v for v in g[a] if v in R)
        z,_,ch2,_=p5(g,R,q)
        Y=descendant(ch2,z)
        return X|Y,{h,*ch2[z]}
    if m==8:
        c=next(v for v in ch[a] if v!=h)
        assert sz[c]==2
        return X,{h,c}
    c=next(v for v in ch[a] if v!=h)
    assert sz[c]==5
    return X|{r},{h,*ch[c]}

def even_cover(g,V):
    n=len(V);assert n%2==0
    if n==0:return set()
    if n==2:return {next(iter(V))}
    if n==4:return {next(u for u in V if len(g[u]&V)>=2)}
    if n==6:
        u=max(V,key=lambda x:len(g[x]&V))
        if len(g[u]&V)==3:
            return {u,next(iter(V-nb(g,{u},V)))}
        # A path: the two middle vertices of its disjoint 3-vertex halves.
        r=leaf(g,V);p,ch,_,_=root_data(g,r,V)
        L=[r]
        while ch[L[-1]]:L.append(ch[L[-1]][0])
        assert len(L)==6
        return {L[1],L[4]}
    X,S=block(g,V);assert len(X)==4*len(S) and len(X)%4==0
    assert len(nb(g,S,X))>=3*len(S)
    R=V-X
    if R:root_data(g,next(iter(R)),R)
    T=even_cover(g,R);assert not S&T
    U=S|T
    assert len(U)==(n+2)//4
    assert len(nb(g,U,V))>=3*(n//4)+(2 if n%4==2 else 0)
    return U

def cover(g,s):
    V=set(g);n=len(V);assert 0<=s<=n
    q=n//4;R=set(V)
    if s<=q or n%4<=1:
        while len(R)>4*q:R.remove(leaf(g,R))
    else:
        while len(R)>4*q+2:R.remove(leaf(g,R))
    S=even_cover(g,R)
    while len(S)>s:
        # Remove the center with the smallest private covered set.
        U=nb(g,S,V)
        x=min(S,key=lambda x:len(U-nb(g,S-{x},V)))
        S.remove(x)
    while len(S)<s:
        S.add(next(iter((V-nb(g,S,V)) or (V-S))))
    assert len(S)==s
    assert len(nb(g,S,V))>=min(3*s,s+n//2,n),(n,s,g,S)
    return S

@lru_cache(None)
def shapes(n):
    if n==1:return ((),)
    out=[(t,) for t in shapes(n-1)]
    for i in range(1,(n-1)//2+1):
        j=n-1-i
        A=shapes(i);B=shapes(j)
        for a,x in enumerate(A):
            for y in B[a:] if i==j else B:out.append((x,y))
    return tuple(out)

def graph(t):
    g={}
    def walk(t,p):
        u=len(g);g[u]=set()
        if p is not None:g[u].add(p);g[p].add(u)
        for c in t:walk(c,u)
    walk(t,None);return g

def random_tree(n,rng):
    g={0:set()};A=[0]
    for i in range(1,n):
        u=rng.choice(A);g[i]={u};g[u].add(i)
        if len(g[u])==3:A.remove(u)
        A.append(i)
    return g

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--max-n',type=int,default=16);ap.add_argument('--random',type=int,default=1000);a=ap.parse_args()
    cases=profiles=0
    for n in range(1,a.max_n+1):
        ts=((),) if n==1 else ((t,) for t in shapes(n-1))
        cnt=0
        for t in ts:
            g=graph(t)
            for s in range(n+1):cover(g,s);profiles+=1
            cases+=1;cnt+=1
        print(f'n={n}: {cnt} rooted shapes',flush=True)
    rng=random.Random(310049)
    for _ in range(a.random):
        n=rng.randrange(2,301);g=random_tree(n,rng)
        for s in {0,n//4,min(n,n//4+1),n//2,rng.randrange(n+1),n}:
            cover(g,s);profiles+=1
        cases+=1
    print(f'PASS {cases} trees, {profiles} cover budgets',flush=True)
if __name__=='__main__':main()
