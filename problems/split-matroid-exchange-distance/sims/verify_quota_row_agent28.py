#!/usr/bin/env python3
"""Independent exact graph-distance check of the disjoint quota row theorem."""
from collections import deque
from itertools import combinations
import random

def verify(r, k, sizes, caps, limit=None):
    n = r*k
    assert sum(sizes)==n and all(caps[a]+caps[b]>r for a in range(len(caps)) for b in range(a))
    blocks=[]; offset=0
    for s in sizes:
        blocks.append(((1<<s)-1)<<offset); offset+=s
    allmask=(1<<n)-1
    bases=[]
    for inds in combinations(range(n),r):
        b=sum(1<<j for j in inds)
        if all((b&m).bit_count()<=c for m,c in zip(blocks,caps)): bases.append(b)
    bs=set(bases)
    def partitions(rem, left):
        if left==1:
            if rem in bs: yield (rem,)
        else:
            for b in bases:
                if b&rem==b:
                    for tail in partitions(rem^b,left-1): yield (b,)+tail
    states=list(partitions(allmask,k)); ids={s:i for i,s in enumerate(states)}
    adj=[]
    def bits(x):
        while x:
            a=x&-x;yield a;x^=a
    for state in states:
        a=[]
        for i,j in combinations(range(k),2):
            for u in bits(state[i]):
                for v in bits(state[j]):
                    x=state[i]^u^v;y=state[j]^u^v
                    if x in bs and y in bs:
                        nxt=list(state);nxt[i]=x;nxt[j]=y;a.append(ids[tuple(nxt)])
        adj.append(a)
    targets=sorted(set(s[0] for s in states))
    if limit is not None: targets=random.Random(28).sample(targets,min(limit,len(targets)))
    checked=0; positive=0; largest=0
    for target in targets:
        dist=[-1]*len(states); todo=deque()
        for i,s in enumerate(states):
            if s[0]==target: dist[i]=0;todo.append(i)
        while todo:
            u=todo.popleft()
            for v in adj[u]:
                if dist[v]<0:dist[v]=dist[u]+1;todo.append(v)
        for s,actual in zip(states,dist):
            d=(s[0]&~target).bit_count()
            vals=[(s[0]&m&~target).bit_count()+sum(max(0,(b&(m|target)).bit_count()-cap) for b in s[1:]) for m,cap in zip(blocks,caps)]
            pred=max([d]+vals)
            assert actual==pred,(r,k,s,target,actual,pred,vals)
            checked+=1;positive+=pred>d;largest=max(largest,pred-d)
    print(f'r={r} k={k} sizes={sizes} caps={caps}: states={len(states)} targets={len(targets)} exact={checked} extra_positive={positive} max_extra={largest}',flush=True)

if __name__=='__main__':
    verify(3,3,[3,3,3],[2,2,2])
    verify(3,3,[4,3,2],[2,2,3])
    verify(4,3,[4,4,4],[2,3,3],limit=8)
    verify(4,3,[4,4,4],[3,3,3],limit=8)
