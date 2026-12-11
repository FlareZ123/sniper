#!/usr/bin/env python3
"""Literal exact construction for the quadratic Lau threshold; stdlib only."""
from itertools import combinations
from collections import Counter, deque
from math import comb
import random


def params(d,k,H):
    q=d+1; e=comb(k,2); h=H-k+1; M=H+e
    Bmax=max(M,2*e+1)+k-1
    C=(2*M+Bmax+5+2*q-1)//(2*q)
    Qmin=max(2*H+1,4*h+C+1)
    return q,e,h,M,Bmax,C,Qmin


def off(q):
    return sorted({2,3,*range(5,2*q-4),2*q-3,2*q-2})


def pos(q,o):
    if o==2: return (0,1)
    if o==3: return (0,2)
    if o==2*q-3: return (q-3,q-1)
    if o==2*q-2: return (q-2,q-1)
    assert 5<=o<=2*q-5
    return (0,o-1) if o<=q else (q-1,o-q)


def columns(q,Q,M,b,mode):
    """Return the two q-slot lists: slot 0 vertex, slot 1 designated edge."""
    S=2*M+2*q*Q+1; x=M+1+q*b
    def bh(i): return i%4 in (1,2)
    flips={}
    if mode is None:
        perm=list(range(q)); swap=False
    elif mode[0]=='small':
        i,j=(1,2) if mode[1]==1 else (3,0)
        perm=[i,j]+[a for a in range(q) if a not in (i,j)]; swap=True
    else:
        sign,o=mode; i,j=pos(q,o)
        assert i!=j and i+j+1==o and 0<=i<q and 0<=j<q
        flips[i//4]=not bh(i)
        assert j//4 not in flips or flips[j//4]==bh(j)
        flips[j//4]=bh(j)
        assert bh(i)^flips[i//4] and not (bh(j)^flips[j//4])
        if sign==-1: i,j=j,i
        perm=[i,j]+[a for a in range(q) if a not in (i,j)]; swap=True
    one=[S-(x+i) if bh(i)^flips.get(i//4,False) else x+i for i in perm]
    two=[S-z for z in one]
    baseline=one[:]
    if swap: one[0],one[1]=one[1],one[0]
    assert sum(one)==sum(two)==q*S//2
    assert sorted(one+two)==sorted([x+i for i in range(q)]+[S-x-i for i in range(q)])
    for i in range(1,q):
        assert one[i]+two[i]==S+(baseline[0]-baseline[1] if swap and i==1 else 0)
    if mode is not None:
        want=mode[1] if mode[0]=='small' else mode[0]*(2*q*(Q-b)-mode[1])
        assert one[1]+two[1]-S==want
    return one,two


def construct(d,k,H,Q,literal=False):
    q,e,h,M,Bmax,C,Qmin=params(d,k,H)
    assert d>=3 and d%4==3 and 1<=k<=d and d+k-1<=H<=3*d+k-4 and Q>=Qmin
    assert Qmin<=13*d-6
    N=M+2*q*Q; S=N+M+1; W=q*S//2
    # Hub 0..k-2 singleton, k-1..H-1 final group. Clique reps 0..k-1.
    edges=list(combinations(range(k),2)); edges.sort(key=lambda uv:(k-1 not in uv,uv))
    bs=[0]*H
    for v,(i,j) in enumerate(edges,1): bs[i]+=v; bs[j]+=v
    hubs=[0]*H
    for i in range(k-1,H): hubs[i]=e+1+i-(k-1)
    for a,i in enumerate(sorted(range(k-1),key=lambda i:(bs[i],i)),e+h+1): hubs[i]=a
    assert sorted(hubs+list(range(1,e+1)))==list(range(1,M+1))
    bs=[b+l for b,l in zip(bs,hubs)]
    assert len(set(bs[:k-1]))==k-1 and max(bs[k-1:])<=max(M,2*e+1)
    # two pair blocks per cyclic window; extra blocks in last group
    Qextra=Q-2*H
    ms=[2*d]*H
    # exact periodic incidence count from d*Qextra visits
    floor,rem=divmod(d*Qextra,h)
    for j in range(h): ms[k-1+j]+=floor+(j<rem)
    mstar=2*d+floor+(rem>0)
    forbidden={b+S*(2*d-mstar) for b in bs[:k-1]}
    B=next(b for b in range(max(M,2*e+1),Bmax+1) if b not in forbidden)
    used=set(); assigned={}; modes={}; offsets=off(q)
    # Requests are small; literal disjoint pair search. Precompute offset reps.
    od={b-a:(a,b) for a in offsets for b in offsets}
    os={a+b:(a,b) for a in offsets for b in offsets}
    assert set(od)==set(range(4-2*q,2*q-3))
    assert set(os)==set(range(4,4*q-3))
    def reserve(u,a,b,ma,mb):
        assert 0<=a<b<Q and a not in used and b not in used
        used.update((a,b)); assigned[2*u]=a; assigned[2*u+1]=b
        modes[2*u]=ma; modes[2*u+1]=mb
    kinds=Counter()
    for u in range(k-1,H):
        delta=B-bs[u]
        if ms[u]==mstar:
            if delta<=3:
                kinds['small']+=1
                if delta in (1,3): modes[2*u]=('small',delta)
                if delta==2: modes[2*u]=modes[2*u+1]=('small',1)
            else:
                m=max(1,(delta+q)//(2*q)); a,b=od[delta-2*q*m]
                x=next(x for x in range(Q-m) if x not in used and x+m not in used)
                reserve(u,x,x+m,(1,a),(-1,b)); kinds['difference']+=1
        else:
            assert ms[u]+1==mstar
            X=2*M+1+delta; c=(X+3)//(2*q)+1; a,b=os[2*q*c-X]; s=Q-c
            x=next(x for x in range((s+1)//2) if x not in used and s-x not in used)
            reserve(u,x,s-x,(1,a),(1,b)); kinds['sum']+=1
    labelsleft=iter(i for i in range(Q) if i not in used)
    for i in range(Q):
        if i not in assigned: assigned[i]=next(labelsleft)
    assert sorted(assigned.values())==list(range(Q))
    # compressed exact hub targets, without materializing graph slots
    got=[b+S*m for b,m in zip(bs,ms)]
    for block,mode in modes.items():
        assert block<2*H
        inc=mode[1] if mode[0]=='small' else mode[0]*(2*q*(Q-assigned[block])-mode[1])
        got[block//2]+=inc
    assert all(w==B+S*mstar for w in got[k-1:])
    assert len(set(got+[W]))==k+1 and min(got)>W
    mu=e+2*(d-1)*Q-H+1
    if not literal: return mu,kinds,0,None
    blocks=[tuple((u+j)%H for j in range(d)) for u in range(H) for _ in range(2)]
    blocks.extend(tuple(k-1+(d*i+j)%h for j in range(d)) for i in range(Qextra))
    assert len(blocks)==Q and all(len(set(ns))==d for ns in blocks)
    count=Counter(u for ns in blocks for u in ns)
    assert [count[u] for u in range(H)]==ms
    graph=[set() for _ in range(H+2*Q)]
    def edge(a,b):
        assert a!=b and b not in graph[a]; graph[a].add(b); graph[b].add(a)
    for u,v in edges: edge(u,v)
    all_labels=hubs+list(range(1,e+1)); weights=bs[:]+[0]*(2*Q)
    for block,ns in enumerate(blocks):
        cols=columns(q,Q,M,assigned[block],modes.get(block))
        for c,col in enumerate(cols):
            v=H+2*block+c
            weights[v]=sum(col); all_labels+=col
            for u,z in zip(ns,col[1:]): edge(u,v); weights[u]+=z
    assert len(all_labels)==N and sorted(all_labels)==list(range(1,N+1))
    assert weights[:H]==got and weights[H:]==[W]*(2*Q)
    assert all(weights[u]!=weights[v] for u,ns in enumerate(graph) for v in ns)
    assert sum(map(len,graph))//2-len(graph)+1==mu
    clique=list(range(k))+[H]
    assert all(v in graph[u] for u,v in combinations(clique,2))
    def connected(deleted):
        deleted=set(deleted); live=set(range(len(graph)))-deleted
        if not live: return True
        x=next(iter(live)); seen={x}; todo=[x]
        while todo:
            u=todo.pop()
            for v in graph[u]-deleted-seen: seen.add(v); todo.append(v)
        return seen==live
    assert not connected(graph[H])
    return mu,kinds,N,connected


def main():
    rng=random.Random(731226)
    stats=Counter(); cases=0; lit=0; nlabels=0; deletions=0
    for d in (3,7,11,15,23,39,63,103):
        for k in sorted({1,min(2,d),min(3,d),d//2,d-1,d}):
            e=comb(k,2); Hs=list(range(d+k-1,3*d+k-3))
            minq=max(params(d,k,H)[-1] for H in Hs)
            mu0=e+2*(d-1)*minq
            assert mu0<27*d*d
            for mu in range(mu0,mu0+2*(d-1)):
                H0=d+k-1; H=H0+(1+e-mu-H0)%(2*(d-1))
                Q=(mu+H-1-e)//(2*(d-1))
                actual,kinds,_,_=construct(d,k,H,Q,False)
                assert actual==mu; stats.update(kinds); cases+=1
            for H in {Hs[0],Hs[-1],rng.choice(Hs)}:
                Q=params(d,k,H)[-1]+rng.randrange(10)
                actual,kinds,N,connected=construct(d,k,H,Q,True)
                stats.update(kinds); lit+=1; nlabels+=N
                if d==3:
                    V=H+2*Q
                    for n in range(d):
                        for ds in combinations(range(V),n): assert connected(ds); deletions+=1
                elif d<=23:
                    V=H+2*Q
                    for n in range(10):
                        ds=rng.sample(range(V),rng.randrange(d)); assert connected(ds); deletions+=1
    print(f'PASS {cases} compressed all-residue cases; {lit} literal constructions; {nlabels} exact labels; {deletions} vertex-deletion checks; modes {dict(stats)}')

if __name__=='__main__': main()
