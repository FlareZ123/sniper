"""Exact finite corroboration for the cut-flow window-variance theorem.
Run with Python 3; standard library only.
"""
from itertools import combinations

def closure(n,edges):
    p=[0]*n
    for i,j in edges:
        p[j]|=1<<i
    for j in range(n):
        for i in range(j):
            if p[j]>>i&1:
                p[j]|=p[i]
    return tuple(p)

def extensions(p,full):
    def go(mask,order):
        if mask==full:
            yield order
            return
        for i in range(len(p)):
            if (full^mask)>>i&1 and not p[i]&full&~mask:
                yield from go(mask|1<<i,order+[i])
    return go(0,[])

def main(n=6):
    edges=list(combinations(range(n),2))
    full=(1<<n)-1
    posets={closure(n,(ed for i,ed in enumerate(edges) if mask>>i&1))
            for mask in range(1<<len(edges))}
    checks=fail12=0
    for p in posets:
        e=0
        s=[0]*n
        t=[0]*n
        w=[0]*n
        for order in extensions(p,full):
            e+=1
            rank=[0]*n
            for i,j in enumerate(order,1):
                rank[j]=i
            for x in range(n):
                r=rank[x]
                s[x]+=r
                t[x]+=r*r
                l=max((rank[y] for y in range(n) if p[x]>>y&1),default=0)
                u=min((rank[y] for y in range(n) if p[y]>>x&1),default=n+1)
                w[x]+=u-l
        for x in range(n):
            q=sum(1 for _ in extensions(p,full^(1<<x)))
            v=e*t[x]-s[x]**2
            assert q*v<=e*max(s[x]-e,n*e-s[x])*(e-q),(p,x,e,q,v)
            assert v<=(n-1)*e*(w[x]-2*e)
            if v*(2*e*(n+1)+w[x])>s[x]*(e*(n+1)-s[x])*(w[x]-2*e):
                fail12+=1
            checks+=1
    print("posets",len(posets),"checks",checks,"PASS; Conj12.8 violations",fail12)
    if n==6:
        assert (len(posets),checks,fail12)==(4824,28944,0)

if __name__=="__main__":
    main()
