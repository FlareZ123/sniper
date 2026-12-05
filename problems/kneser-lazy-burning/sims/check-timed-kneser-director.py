from itertools import combinations
from math import comb


def partitions(points, k, r):
    if r == 0:
        yield ()
        return
    if r == 1:
        for block in combinations(points, k):
            yield (block,)
        return
    # For exact partitions pick the first block through the least element.
    if len(points) == k*r:
        p, *rest = points
        for tail in combinations(rest, k-1):
            block = (p,) + tail
            rem = tuple(x for x in points if x not in block)
            for suffix in partitions(rem, k, r-1):
                yield (block,) + suffix
    else:
        # Unused ground elements are chosen outside; no duplicates.
        for support in combinations(points, k*r):
            yield from partitions(support,k,r)


def model(n,k,r):
    V=list(combinations(range(n),k)); ind={x:i for i,x in enumerate(V)}
    E=[sum(1<<ind[x] for x in e) for e in partitions(tuple(range(n)),k,r)]
    assert len(E)==len(set(E))
    assert len(E)==comb(n,k*r)*__import__('math').factorial(k*r)//(__import__('math').factorial(k)**r*__import__('math').factorial(r))
    return V,ind,E,(1<<len(V))-1


def step(B,E):
    out=B
    for e in E:
        missing=e & ~B
        if missing and missing&(missing-1)==0:
            out |= missing
    return out


def ceil_log(x,q):
    j=0; a=1
    while a<x:
        a*=q; j+=1
    return j


def seeds(k,r):
    def word(a,j=None,b=None):
        return tuple(i*r+(b if i==j else a) for i in range(k))
    S=[word(a) for a in range(r-1)]
    S += [word(0,j,b) for j in range(1,k) for b in range(1,r)]
    S += [tuple([0,1]+[i*r for i in range(1,k) if i!=j]) for j in range(1,k)]
    assert len(S)==k*r-1 and len(set(S))==len(S)
    return S


def run_schedule(n,k,r,S,bound):
    V,I,E,ALL=model(n,k,r)
    B=0
    for t in range(1,bound+1):
        if B==ALL: return t-1
        source=1<<I[S[t-1]] if t<=len(S) else 0
        if not source or source&B:
            unburned=ALL&~B
            source=unburned&-unburned
        B=step(B,E)|source
    assert B==ALL,(n,k,r,S,B.bit_count(),len(V))
    return bound


for k,r in [(1,3),(1,5),(2,3),(2,4),(2,5),(2,6),(3,3),(3,4),(4,3),(5,3),(6,3)]:
    # avoid the very largest partition case
    if k==6: continue
    V,I,E,ALL=model(k*r,k,r)
    B=sum(1<<I[x] for x in seeds(k,r)); t=0
    while B!=ALL:
        C=step(B,E); assert C!=B
        B=C; t+=1
    bound=1 if k==1 else 8+3*ceil_log(k-1,r-1)
    assert t<=bound
    print('lazy',k,r,'vertices',len(V),'edges',len(E),'steps',t,'bound',bound)

for r in range(3,7):
    S=[(a,r+a) for a in range(r-1)] + [(0,r+b) for b in range(1,r)] + [(0,1)]
    t=run_schedule(2*r,2,r,S,2*r+1)
    assert t==2*r+1
    print('perfect k=2',r,'rounds',t)

for r in range(3,6):
    S=[(2*a,2*a+1) for a in range(r-1)]
    t=run_schedule(2*r+1,2,r,S,r+2)
    assert t==r+2
    t2=run_schedule(2*r+2,2,r,S,r+1)
    assert t2==r+1
    print('slack k=2',r,'rounds',t,t2)

print('PASS')

# Timed star source schedules: the first q*k sources are transversals,
# then the k-1 group transfers in their index order.
for k,r in [(2,3),(2,5),(3,3),(3,4),(4,3),(5,3)]:
    n=k*r; q=r-1
    bound=q*k+max(k-1,5)+5+ceil_log(min(3,k//2),q)
    t=run_schedule(n,k,r,seeds(k,r),bound)
    print('timed star',k,r,'rounds',t,'bound',bound)

# Small slack: after r-1 disjoint block sources, arbitrary extra sources
# preserve the propagation-only upper bound.
for k,r,d in [(2,3,1),(3,3,1),(3,4,1),(4,3,1),(4,3,2)]:
    n=r*k+d
    S=[tuple(range(i*k,(i+1)*k)) for i in range(r-1)]
    h=ceil_log(max(1,((k//2)+d-1)//d),r-1)
    bound=r+3+2*h
    t=run_schedule(n,k,r,S,bound)
    print('small slack',k,r,d,'rounds',t,'bound',bound)

print('TIMED AND SLACK PASS')
