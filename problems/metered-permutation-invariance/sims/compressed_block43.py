#!/usr/bin/env python3
"""Exact prefix-hole compression for grouped FIFO block transfer."""
from collections import defaultdict
from itertools import combinations, permutations, product
from math import comb
import random

def intervals(caps):
    out=[];a=0
    for c in caps:out.append(tuple(range(a,a+c)));a+=c
    return out

def labels(caps):return tuple(j for j,c in enumerate(caps) for _ in range(c))

def key(caps,H,old):
    b=len(old);g=labels(caps);I=intervals(caps);HH=[tuple(x for x in A if x in H) for A in I]
    h=tuple(map(len,HH));vis=tuple(A[:b] for A in HH);order=tuple(g[x] for x in old)
    early=tuple(x if h[g[x]]<b or x<vis[g[x]][-1] else None for x in old[:-1])
    return h,vis,order,early

def literal(caps,H,old):
    n=sum(caps);g=labels(caps);b=len(old);J=len(caps);row=defaultdict(int)
    def go(H,r,counts,weight):
        if r==b:row[counts]+=weight;return
        for pref in range(n):
            v=[y for y in H if y<=pref]
            if not v:continue
            y=max(v);z=list(counts);z[g[y]]+=1
            go((H-{y})|{old[r]},r+1,tuple(z),weight)
    go(set(H),0,(0,)*J,1);return dict(row)

def compressed(caps,datum):
    h,vis,order,early=datum;b=len(order);n=sum(caps);J=len(caps)
    assert all(len(v)==min(b,c) for v,c in zip(vis,h))
    row=defaultdict(int)
    def go(h,vis,k,counts,w):
        r=b-k
        if not r:row[counts]+=w;return
        assert all(len(v)==min(r,c) for v,c in zip(vis,h)),(h,vis,r)
        nxt=n
        for j in reversed(range(J)):
            if not h[j]:continue
            V=vis[j]
            for i,y in enumerate(V):
                gap=(V[i+1] if i+1<len(V) else nxt)-y
                assert gap>0
                cc=list(counts);cc[j]+=1
                if r==1:go(None,None,k+1,tuple(cc),w*gap);continue
                hh=list(h);vv=list(vis);hh[j]-=1;vv[j]=V[:i]+V[i+1:]
                z=order[k];hh[z]+=1;x=early[k]
                if x is not None:
                    assert x not in vv[z];vv[z]=tuple(sorted((*vv[z],x)))
                for q in range(J):vv[q]=vv[q][:min(r-1,hh[q])]
                go(tuple(hh),tuple(vv),k+1,tuple(cc),w*gap)
            nxt=V[0]
    go(h,vis,0,(0,)*J,1);return dict(row)

def patterns(caps,h,order):
    b=len(order);I=intervals(caps);choices=[]
    if any(order.count(j)>c-hj for j,(c,hj) in enumerate(zip(caps,h))):return
    for j,(A,hj) in enumerate(zip(I,h)):
        o=len(A)-hj;k=min(b,hj);tracked=[i for i in range(b-1) if order[i]==j]
        local=[]
        for Y in combinations(A[:o+k],k):
            if hj<b:
                E=tuple(x for x in A if x not in Y);late=0
            else:
                cutoff=Y[-1];E=tuple(x for x in A if x<cutoff and x not in Y)
                late=o-len(E)
            for X in product((*E,None),repeat=len(tracked)):
                e=[x for x in X if x is not None]
                if len(e)!=len(set(e)) or X.count(None)>late:continue
                local.append((Y,tuple(zip(tracked,X))))
        choices.append(local)
    for pp in product(*choices):
        early=[None]*(b-1)
        for _,xs in pp:
            for i,x in xs:early[i]=x
        yield tuple(h),tuple(Y for Y,_ in pp),tuple(order),tuple(early)

def compositions(n,j):
    if j==1:yield (n,);return
    for c in range(1,n-j+2):
        for s in compositions(n-c,j-1):yield (c,*s)

def check():
    configs=rows=keys=instances=0
    for n in range(2,8):
        for J in range(1,min(3,n)+1):
            for caps in compositions(n,J):
                g=labels(caps)
                for b in range(1,min(3,n-1)+1):
                    seen=defaultdict(set);cache={}
                    for d in range(1,n-b+1):
                        for H in combinations(range(n),d):
                            H=set(H)
                            for old in permutations(set(range(n))-H,b):
                                k=key(caps,H,old);group=(k[0],k[2]);seen[group].add(k)
                                if k not in cache:cache[k]=compressed(caps,k);keys+=1
                                row=literal(caps,H,old);assert row==cache[k],(caps,H,old,k,row,cache[k]);rows+=1
                    for (h,order),S in seen.items():
                        T=set(patterns(caps,h,order));assert S==T,(caps,h,order,S-T,T-S);configs+=1;instances+=len(T)
    print(f'{rows} literal rows; {keys} compressed keys; {configs} exact feasibility classes; {instances} enumerated patterns: PASS')
    rng=random.Random(43);tests=0
    for _ in range(1000):
        b=rng.randrange(1,5);prefix=(1,1,1);o=rng.randrange(b,10);g0=o+b
        h0=tuple(rng.randrange(2) for _ in prefix);occ=[j for j,h in enumerate(h0) if not h]+[3]*o
        order=tuple(rng.sample(occ,b));c0=(*prefix,g0);datum=list(patterns(c0,(*h0,b),order))
        if not datum:continue
        k=rng.choice(datum);vals=[]
        for u in range(b+2):
            caps=(*prefix,g0+u);h=(*h0,b+u);v=compressed(caps,(h,k[1],order,k[3]));vals.append(v)
        supports=set().union(*(set(v) for v in vals))
        for a in supports:
            seq=[v.get(a,0) for v in vals];diff=seq[:];coeff=[]
            for j in range(b+1):coeff.append(diff[0]);diff=[y-x for x,y in zip(diff,diff[1:])]
            assert diff==[0]
            z=rng.randrange(b+2,50);caps=(*prefix,g0+z);h=(*h0,b+z)
            assert sum(c*comb(z,j) for j,c in enumerate(coeff))==compressed(caps,(h,k[1],order,k[3])).get(a,0)
            tests+=1
    print(f'{tests} exact distant polynomial evaluations: PASS')
if __name__=='__main__':check()
