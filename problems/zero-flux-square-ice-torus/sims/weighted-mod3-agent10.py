#!/usr/bin/env python3
"""Independent exact arrow-row recurrence for the weighted mod-3 identity.
At a,b>=0 set c_NS=a*a+b*b-a*b, c_EW=1. Every toroidal
orientation has equal NS/EW vertex counts, hence this equals symmetric
c=sqrt(c_NS) weights. Python integers exact. Test small even rectangles.
"""
from collections import defaultdict
from itertools import product

def count(w,h,a,b):
    groups=[[] for _ in range(w+1)]
    for mask in range(1<<w): groups[mask.bit_count()].append(mask)
    total=central=0
    for p,masks in enumerate(groups):
        adj={u:[] for u in masks}
        for u,v in product(masks,repeat=2):
            for s in (0,1):
                l=s; weight=1
                for i in range(w):
                    bot,top=(u>>i)&1,(v>>i)&1
                    r=l+bot-top
                    if r not in (0,1):break
                    if bot!=top:
                        weight*=a*a+b*b-a*b if bot else 1
                    else:
                        weight*=a if bot!=l else b
                    l=r
                else:
                    assert l==s
                    if weight:adj[u].append((v,s,weight))
        for u in masks:
            dp={(u,0):1}
            for _ in range(h):
                next=defaultdict(int)
                for (v,t),n in dp.items():
                    for z,s,weight in adj[v]:next[z,(t+s)%3]+=n*weight
                dp=next
            total+=sum(dp.get((u,t),0) for t in range(3))
            if (2*p-w)%3==0:central+=sum(dp.get((u,t),0) for t in range(3) if (2*t-h)%3==0)
    return total,central

if __name__=='__main__':
    for w,h in [(4,4),(4,6),(4,8),(6,6)]:
        for a,b in [(1,1),(1,2),(2,3),(0,1),(1,4)]:
            Z,Z0=count(w,h,a,b)
            delta=3*Z0-Z
            assert delta==2*(a-b)**(w*h)
            print(w,h,a,b,Z,Z0,delta)
