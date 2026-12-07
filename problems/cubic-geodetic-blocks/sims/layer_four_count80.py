from itertools import combinations
from collections import deque,Counter

def count(h):
    # root height1, two h2, four h3, all children h4
    base=[(0,1),(0,2)]+[(1+i//2,3+i) for i in range(4)]
    if h:base.append((3,5))
    parent=[]
    for i in range(4):
        parent += [3+i]*(1 if h and i in (0,2) else 2)
    n=7+len(parent)
    base+= [(p,7+i) for i,p in enumerate(parent)]
    adj=[set() for _ in range(n)]
    for a,b in base:adj[a].add(b);adj[b].add(a)
    pent=set([0,1,2,3,5]) if h else set()
    def path(a,b,l,seen=None):
        if a==b:return l==0
        if not l:return False
        seen={a} if seen is None else seen
        for x in adj[a]-seen:
            if path(x,b,l-1,seen|{x}):return True
        return False
    def newpent(a,b):
        # return sets of vertices of simple length-four a-b paths
        out=[]
        def go(x,rem,seen):
            if x==b:
                if rem==0:out.append(seen)
                return
            if rem:
                for y in adj[x]-seen:go(y,rem-1,seen|{y})
        go(a,4,{a});return out
    es=list(combinations(range(7,n),2));counts=Counter();example={}
    def go(i,used,pent):
        if i==len(es):
            counts[len(used)]+=1;example[len(used)]=used[:];return
        a,b=es[i]
        go(i+1,used,pent)
        if len(adj[a])>=3 or len(adj[b])>=3:return
        if any(path(a,b,l) for l in (2,3,5)):return
        ps=newpent(a,b)
        if len(ps)>1 or (ps and ps[0]&pent):return
        adj[a].add(b);adj[b].add(a)
        go(i+1,used+[(a,b)],pent|(ps[0] if ps else set()))
        adj[a].remove(b);adj[b].remove(a)
    go(0,[],pent)
    print('h',h,'children',len(parent),'hist',sorted(counts.items()),'max',max(counts),'example',example[max(counts)])
for h in (0,1):count(h)
