#!/usr/bin/env python3
"""Exact checks supporting the even-bridge surgery proof (not a proof by test)."""
from itertools import product

def ranges(n, edges):
    g=[[] for _ in range(n)]
    for i,j in edges:
        g[i].append(j); g[j].append(i)
    order=[0]; parent={0:None}
    for i in order:
        for j in g[i]:
            if j not in parent:
                parent[j]=i;order.append(j)
    assert len(order)==n
    counts=[0]*n
    for signs in product((-1,1), repeat=n-1):
        h=[0]*n
        for i,s in zip(order[1:],signs): h[i]=h[parent[i]]+s
        if all(abs(h[i]-h[j])==1 for i,j in edges):
            counts[max(h)-min(h)]+=1
    return counts

def cdf(counts,k): return sum(counts[:k+1])

e=[(0,1),(1,2),(2,3),(3,0),(0,4),(1,5),(3,6)]
a=ranges(7,e);b=ranges(7,e+[(2,4)])
assert a==[0,2,20,22,4,0,0] and b==[0,2,20,14,4,0,0],(a,b)
assert sum(a[4:])*sum(b)<sum(b[4:])*sum(a)
print('edge-addition witness:',a,b)

e=[(0,1),(1,2),(1,3),(0,4),(4,5),(4,6)]
a=ranges(7,e); assert cdf(a,3)==46
for u,v,vs in [(1,4,[2,3]),(4,1,[5,6])]:
    ws=[5,6] if u==1 else [2,3]
    for x in vs:
        for y in [z for z in vs+ws if z!=x]:
            ee=[ij for ij in e if set(ij)!={u,x}]+[(y,x)]
            c=cdf(ranges(7,ee),3)
            assert c>46,(x,y,c)
print('double-cherry CDF at 3 =',cdf(a,3),'; all terminal moves increase it')

components=[(1,[])]
for n in range(2,5):
    components.append((n,[(i,i+1) for i in range(n-1)]))
    components.append((n,[(0,i) for i in range(1,n)]))
components.append((4,[(0,1),(1,2),(2,3),(3,0)]))
checked=0
for nb,eb in components:
    for nc,ec in components:
        for l in (2,4):
            path=[(i,i+1) for i in range(l)]
            n=l+nb+nc-1
            def attach(e,root,start):
                f=lambda i:root if i==0 else start+i-1
                return [(f(i),f(j)) for i,j in e]
            c=attach(ec,0,l+nb)
            x=ranges(n,path+c+attach(eb,0,l+1))
            y=ranges(n,path+c+attach(eb,l,l+1))
            assert sum(x)==sum(y)
            assert all(cdf(x,k)>=cdf(y,k) for k in range(n))
            checked+=1
print('even-bridge instances checked:',checked)
