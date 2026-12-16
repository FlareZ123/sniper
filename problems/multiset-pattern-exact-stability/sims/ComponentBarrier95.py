#!/usr/bin/env python3
"""Literal exact embedding checks for the component-profile barrier construction."""
from itertools import product
from random import Random

def blocks(p,mask):
    out=[[p[0]]]
    for j,x in enumerate(p[1:]):
        if mask>>j&1:out[-1].append(x)
        else:out.append([x])
    return tuple(map(tuple,out))

def info(bs):
    p=sum(bs,()); a=tuple(p.count(j) for j in range(max(p)+1)); b=min(a)
    H={j for j,x in enumerate(a) if x>b}; L=set(range(len(a)))-H
    gaps=[sum(h<r for h in H) for r in range(len(a))]
    S=list(map(set,bs)); rem=set(L); C=[]
    while rem:
        c={min(rem)}
        while True:
            d=c|set().union(*(s&L for s in S if s&c))
            if c==d:break
            c=d
        C.append(c);rem-=c
    P=[tuple(sum(gaps[r]==g for r in c) for g in range(len(H)+1)) for c in C]
    return a,b,H,L,gaps,S,C,P

def choices(bs):
    a,b,H,L,gaps,S,CC,P=info(bs)
    if not H:return
    for j,c in enumerate(CC):
        if any(j!=l and all(x<=y for x,y in zip(P[l],P[j])) for l in range(len(CC))):continue
        affected=[s for s in S if s&c]; U=set().union(*affected)
        pure=[s for s in S if not s&L]
        if b>1:
            if all(s-U for s in pure):yield c,None
        else:
            for z in H:
                if all(s-(U|{z}) for s in pure):
                    yield c,z;break

def witness(bs,C,z,i):
    a,b,H,L,gaps,S,CC,P=info(bs); k=sum(map(len,bs)); chunks=[]
    for B in bs:
        chunks.extend(tuple((r,t if r in C else 0) for r in B)
                      for t in range(i if set(B)&C else 1))
    w=[]
    for j,ch in enumerate(chunks):
        if j:
            if z is None:w.append((-1,j))
            else:w.extend([(z,0)]*k)
        w.extend(ch)
    order=sorted(set(w)); remap={x:j for j,x in enumerate(order)}
    w=tuple(remap[x] for x in w); mult=tuple(w.count(j) for j in range(len(order)))
    high=tuple(x for x in mult if x>b); low=tuple(x for x in mult if x<=b)
    assert len(high)==len(H)
    required=gaps[min(L)]
    swapped=low+high if required==len(H) else high+low
    assert sorted(swapped)==sorted(mult)
    return w,swapped

def assignments(a,mult):
    def go(j,t,pre):
        if j==len(a):yield tuple(pre);return
        for x in range(t,len(mult)-(len(a)-j)+1):
            if mult[x]>=a[j]:yield from go(j+1,x+1,pre+[x])
    yield from go(0,0,[])

def literal_count(bs,w):
    a,b,*_=info(bs); labs=sorted(set(w)); remap={x:j for j,x in enumerate(labs)}
    w=tuple(remap[x] for x in w); mult=tuple(w.count(j) for j in range(len(labs)))
    result=0
    for ass in assignments(a,mult):
        dp=[1]*(len(w)+1)
        for B in bs:
            x=tuple(ass[r] for r in B); k=len(x); nd=[0]*(len(w)+1)
            for e in range(1,len(w)+1):
                nd[e]=nd[e-1]
                if e>=k and w[e-k:e]==x:nd[e]+=dp[e-k]
            dp=nd
        result+=dp[-1]
    return result

def old_clique_condition(bs,C):
    a,b,H,L,gaps,S,CC,P=info(bs)
    for r in C:
        G=[s for s in L if gaps[s]==gaps[r]]
        if any(u!=v and not any({u,v}<=x for x in S) for u in G for v in G):return False
    return True

def run():
    rng=Random(951210); count=novel=connected=multi=0; ex=None
    def verify(bs):
        nonlocal count,novel,connected,multi,ex
        for C,z in choices(bs):
            for i in (1,2,3,5):
                w,swap=witness(bs,C,z,i)
                n=literal_count(bs,w)
                assert n==i,(bs,C,z,i,n,w)
                assert not list(assignments(info(bs)[0],swap)),(bs,C,i,swap)
                count+=1
                if not old_clique_condition(bs,C):
                    novel+=1
                    if ex is None:ex=(bs,sorted(C),z)
                if len(info(bs)[6])==1:connected+=1
                else:multi+=1
    pats=0
    for k in range(3,6):
        for m in range(2,k+1):
            for p in product(range(m),repeat=k):
                if len(set(p))!=m:continue
                for mask in range(1,(1<<(k-1))-1):
                    verify(blocks(p,mask));pats+=1
    for _ in range(3000):
        k=rng.randrange(6,11); m=rng.randrange(2,k+1)
        p=list(range(m))+[rng.randrange(m) for _ in range(k-m)];rng.shuffle(p)
        verify(blocks(p,rng.randrange(1,(1<<(k-1))-1)));pats+=1
    print('patterns',pats,'exact witnesses',count,'nonclique',novel,'one component',connected,'multiple components',multi,'example',ex)
if __name__=='__main__':run()
