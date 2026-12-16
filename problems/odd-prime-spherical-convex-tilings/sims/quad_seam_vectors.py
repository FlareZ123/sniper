"""Finite necessary seam and parity relations; no numerical dependencies."""
from math import gcd

def vectors(N,k):
    """All primitive mixed-sign integer vectors of L1<=N, with h[k] positive odd."""
    def rec(a,left):
        if len(a)==4:
            if a[k]%2 and a[k]>0 and min(a)<0 and gcd(*a)==1:
                yield a
            return
        for n in range(-left,left+1):
            if len(a)==k and (n<=0 or n%2==0):continue
            yield from rec(a+(n,),left-abs(n))
    yield from rec((),N)

def b_relations(Tmax,uv):
    """All candidate chains facing the side b nonincident to adjacent T corners.
    Discard chains using all other types by the strict polygon inequality.
    """
    sides=[{i,(i+1)%4} for i in range(4)]
    a,c=uv;b=next(i for i,s in enumerate(sides) if not s.intersection(uv))
    tr={i:set() for i in range(4)}
    for i in range(4):
        for j in range(4):
            if a in sides[i] and c in sides[j]:tr[i].add(j);tr[j].add(i)
    states={(i,tuple(int(i==j) for j in range(4))) for i in range(4) if i!=b};out=set()
    for n in range(2,Tmax+2):
        ns=set()
        for i,s in states:
            for j in tr[i]:
                z=list(s);z[j]+=1;ns.add((j,tuple(z)))
        states=ns
        for i,s in states:
            if all(s[j] for j in range(4) if j!=b):continue
            h=list(s);h[b]=-1;out.add(tuple(h))
    return b,sorted(out,key=lambda h:(sum(abs(x) for x in h),h))
