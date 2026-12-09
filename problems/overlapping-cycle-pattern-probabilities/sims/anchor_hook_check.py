#!/usr/bin/env python3
"""Independent exact tests for anchor collision and hook deletion formulas."""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from itertools import permutations, product
from math import comb, factorial, prod


def rising(a, n):
    return prod(a+i for i in range(n))


def falling(a, n):
    return prod(a-i for i in range(n))


def gbin(a,n):
    return F(falling(a,n),factorial(n))


@lru_cache(None)
def partitions(n):
    if n == 0:
        return ((),)
    ans=[]
    for p in partitions(n-1):
        ans.append(p+((n-1,),))
        for i,b in enumerate(p):
            ans.append(p[:i]+(b+(n-1,),)+p[i+1:])
    return tuple(ans)


def cycle_partition(p, marks):
    seen=set(); result=[]; cycles=0
    indices={v:i for i,v in enumerate(marks)}
    for i in range(len(p)):
        if i in seen: continue
        b=[]; j=i; cycles+=1
        while j not in seen:
            seen.add(j)
            if j in indices: b.append(indices[j])
            j=p[j]
        if b: result.append(tuple(sorted(b)))
    return tuple(sorted(result)),cycles


@lru_cache(None)
def hooks(sizes):
    k=sum(sizes); a=[1]+[0]*k
    for s in sizes:
        for j in range(k,s-1,-1): a[j]-=(-1)**s*a[j-s]
    b=[1]
    for j in range(1,k): b.append(a[j]-b[-1])
    assert a[k]==b[-1]
    return tuple(b)


def uniform_partition(p):
    return F(prod(factorial(len(b)-1) for b in p),factorial(sum(map(len,p))))


@lru_cache(None)
def projection(m,k,i,j,h):
    l=j-i; n=m-k
    if not 0<=l<=n: return F(0)
    return gbin(h-1-i,l)*F(rising(k+h-i,n-l),factorial(n-l)*comb(m,k))


@lru_cache(None)
def hook_coeff(m,k,d,i,h):
    return sum(F((-1)**(d*j),comb(m-1,j)**(d-1))*projection(m,k,i,j,h)
               for j in range(i,m-k+i+1))


def pure(m,d,p,h=1):
    k=sum(map(len,p)); s=tuple(sorted(map(len,p)))
    if not k: return sum(pure(m,d,((0,),),h) for _ in range(1))
    return uniform_partition(p)*h**len(p)*sum(c*hook_coeff(m,k,d,i,h) for i,c in enumerate(hooks(s)))


def quotient(p,g):
    owner={x:i for i,b in enumerate(p) for x in b}
    q=[[] for b in p]
    for j,b in enumerate(g):
        i=owner[b[0]]
        if any(owner[x]!=i for x in b): return None
        q[i].append(j)
    return tuple(tuple(b) for b in q)


def anchor_weight(m,cells,g):
    R=cells.count(0); c=len(g)
    if c>m or c<R or any(sum(cells[x]==0 for x in b)>1 for b in g): return F(0)
    d=max(cells,default=0)
    w=prod(factorial(sum(cells[x]==i for x in b)) for b in g for i in range(1,d+1))
    return F(falling(m-R,c-R)*w,prod(rising(m,cells.count(i)) for i in range(1,d+1)))


def mixed(m,d,cells,p,h=1):
    ans=F(0)
    for g in partitions(len(cells)):
        q=quotient(p,g)
        if q is None: continue
        w=anchor_weight(m,cells,g)
        if w: ans+=w*pure(m,d,q,h)
    return ans


def orders(support,N):
    for tail in permutations(support[1:]):
        p=list(range(N)); c=(support[0],)+tail
        for x,y in zip(c,c[1:]+c[:1]): p[x]=y
        yield tuple(p)


def direct(m,private,marks):
    N=m+sum(private); supports=[]; off=m
    for n in private:
        supports.append(tuple(range(m))+tuple(range(off,off+n))); off+=n
    count=Counter(); total=0
    for factors in product(*(tuple(orders(s,N)) for s in supports)):
        p=tuple(range(N))
        for f in reversed(factors): p=tuple(f[x] for x in p)
        count[cycle_partition(p,marks)]+=1; total+=1
    return count,total


# Independent Newton-pole representation, used only to cross-check the d=2 companion.
def addpoly(a,b):
    out=Counter(a); out.update(b); return {k:v for k,v in out.items() if v}


def mulpoly(a,b):
    c=Counter()
    for (i,j),x in a.items():
        for (u,v),y in b.items(): c[i+u,j+v]+=x*y
    return {k:v for k,v in c.items() if v}


def pole(w):
    r,p,q=w; s=sum(w); v=[falling(l,r)*rising(l,p)*rising(l,q)//l for l in range(1,s+1)]
    c=Counter()
    for j in range(s):
        for a in range(1,j+2): c[a]+=v[0]*(-1)**(j+1-a)*comb(j+1,a)
        v=[y-x for x,y in zip(v,v[1:])]
    return {(a,0):x for a,x in c.items() if x}|{(0,a):-x for a,x in c.items() if x}


def pole_exact(m,cells,p,h):
    D=falling(m,cells.count(0))*rising(m,cells.count(1))*rising(m,cells.count(2))
    pol={(0,0):1}
    for b in p:
        pol=mulpoly(pol,pole(tuple(sum(cells[x]==i for x in b) for i in range(3))))
    return F(m*h**len(p),D*factorial(m+1))*sum(F(v*(rising(h+i,m+1)+(-1)**m*rising(j-h,m+1)),m+i+j) for (i,j),v in pol.items())


def main():
    scenarios=[(1,(2,2),1),(2,(2,2),2),(3,(1,1),2),(3,(2,1),1),
               (4,(1,1),3),(4,(0,1),4),(5,(0,0),5),(6,(0,0),5),
               (1,(1,2,1),1),(2,(1,1,1),2),(3,(1,1,1),2),
               (3,(0,1,2),2),(4,(0,0,1),4),(4,(0,0,0,0),4)]
    checks=pairs=polechecks=0
    for m,private,r in scenarios:
        # Mark all private letters except the final one when K would exceed six.
        ps=[]; cells=[0]*r; marks=list(range(r)); off=m
        for i,n in enumerate(private,1):
            t=min(n,6-len(cells)); cells.extend([i]*t); marks.extend(range(off,off+t)); off+=n
        cells=tuple(cells); d=len(private); count,total=direct(m,private,marks); pairs+=total
        pats=partitions(len(cells)); assert sum(anchor_weight(m,cells,g) for g in pats)==1
        for p in pats:
            for h in (0,1,2,-1):
                got=mixed(m,d,cells,p,h)
                want=F(sum(n*h**j for (q,j),n in count.items() if q==p),total)
                assert got==want,(m,private,p,h,got,want)
                checks+=1
                if d==2:
                    assert pole_exact(m,cells,p,h)==got,(m,cells,p,h)
                    polechecks+=1
    # Pure-overlap projection identity: independent direct uniform permutations.
    projectchecks=0
    for m in range(2,7):
        for k in range(1,m+1):
            counts=Counter(); vals=Counter()
            for p in permutations(range(m)):
                full,c=cycle_partition(p,range(m)); small,_=cycle_partition(p,range(k))
                counts[small]+=1
                hh=hooks(tuple(sorted(map(len,full))))
                for j,v in enumerate(hh):
                    for h in (1,2): vals[small,j,h]+=v*h**c
            for p,num in counts.items():
                hh=hooks(tuple(sorted(map(len,p))))
                for j in range(m):
                    for h in (1,2):
                        want=F(vals[p,j,h],num)
                        got=h**len(p)*sum(c*projection(m,k,i,j,h) for i,c in enumerate(hh))
                        assert want==got,(m,k,p,j,h,want,got)
                        projectchecks+=1
    tvchecks=0
    for m in range(5,13):
        for k in range(2,min(m,7)+1):
            for d in (2,3,4):
                tv=sum(abs(pure(m,d,p)-uniform_partition(p)) for p in partitions(k))/2
                assert tv<=F(2*k*k,m*(m-1)),(m,k,d,tv)
                tvchecks+=1
    print(f'PASS mixed PGF {checks}, direct tuples {pairs}, pole crosschecks {polechecks}, projection {projectchecks}, TV {tvchecks}')

if __name__=='__main__': main()
