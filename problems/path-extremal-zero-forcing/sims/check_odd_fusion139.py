#!/usr/bin/env python3
"""Exact regression checks for the odd-cycle fusion lemma (Agent139).
The proof in the accompanying manuscript, not these finite tests, is all-order.
"""
from itertools import product
from math import comb
from random import Random
from functools import reduce


def mul(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): z[i+j]+=x*y
    return z

def add(a,b):
    return [(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0)
            for i in range(max(len(a),len(b)))]

def scale(a,s): return [s*x for x in a]
def ge(a,b): return all((a[i] if i<len(a) else 0)>=x for i,x in enumerate(b))
def prod(ps): return reduce(mul,ps,[1])
def P(n): return [comb(n-k+1,k) for k in range((n+1)//2+1)]
def C(n):
    return [1]+[n*comb(n-k-1,k-1)//k for k in range(1,n//2+1)]

def independent(n,mask):
    return not (mask & (((mask<<1)|(mask>>(n-1)))&((1<<n)-1)))

def rotate(n,mask,x=1):
    x%=n
    return ((mask<<x)|(mask>>(n-x)))&((1<<n)-1)

def patterns(n):
    # Exactly one selected cycle edge, with clockwise endpoints 0,1.
    return [s for s in range(1<<n) if (s&3)==3 and
            (s&rotate(n,s)).bit_count()==1]

def check_local(n,matching,external_white):
    s=sum(y>=n for y in matching)
    w=sum(y>=n and y in external_white for y in matching)
    if 2*w<=s: return 0
    count=0
    for pat in patterns(n):
        valid=0
        for x in range(n):
            sel=rotate(n,pat,x)
            def white(y): return (not ((sel>>y)&1)) if y<n else y in external_white
            if white(matching[x]) and white(matching[(x+1)%n]): valid+=1
        assert valid>=2*w-s,(n,matching,external_white,pat,valid,2*w-s)
        count+=1
    return count

def make_matching(n,rng):
    # A legitimate matching on the odd cycle, with remaining vertices matched
    # to distinct vertices of other cycles (represented by fresh labels).
    m=[n+i for i in range(n)]
    order=list(range(n)); rng.shuffle(order)
    for i in range(0,n-1,2):
        a,b=order[i:i+2]
        if (a-b)%n not in (1,n-1) and rng.randrange(3): m[a]=b;m[b]=a
    return m

def check_partition(lengths,status):
    # Each odd cycle good in exactly one of two complementary states;
    # the proof permits additional good cycles by monotonicity.
    a=prod(P(n) if g else C(n) for n,g in zip(lengths,status))
    b=prod(C(n) if g else P(n) for n,g in zip(lengths,status))
    assert ge(add(a,b),scale(C(sum(lengths)),2)),(lengths,status)

def explicit_graph(lengths,seed):
    rng=Random(seed)
    N=sum(lengths); offset=0; cycles=[]
    for n in lengths: cycles.append(list(range(offset,offset+n)));offset+=n
    odd=[v for c in cycles if len(c)%2 for v in c]
    even=[v for c in cycles if len(c)%2==0 for v in c]
    assert len(odd)<=len(even)
    adj=[set() for _ in range(N)]
    for c in cycles:
        for x,y in zip(c,c[1:]+c[:1]): adj[x].add(y);adj[y].add(x)
    for tries in range(1000):
        rng.shuffle(even); ed=list(zip(odd,even));rest=even[len(odd):]
        ed+=list(zip(rest[::2],rest[1::2]))
        if all(y not in adj[x] for x,y in ed):break
    else: raise AssertionError('could not construct matching')
    mate={x:y for a,b in ed for x,y in ((a,b),(b,a))}
    for x,y in ed:adj[x].add(y);adj[y].add(x)
    assert all(len(a)==3 for a in adj)
    # Enumerate core independent choices and calculate the certified local product.
    cores=[c for c in cycles if len(c)%2==0]
    odds=[c for c in cycles if len(c)%2]
    choices=[[m for m in range(1<<len(c)) if independent(len(c),m)] for c in cores]
    total=[0]
    for masks in product(*choices):
        X={v for c,m in zip(cores,masks) for i,v in enumerate(c) if (m>>i)&1}
        local=prod(P(len(c)) if sum(mate[v] not in X for v in c)*2>len(c)
                   else C(len(c)) for c in odds)
        total=add(total,[0]*len(X)+local)
    assert ge(total,C(N)),(lengths,seed,total,C(N))
    # Independent exhaustive dissociation count in the small graphs.
    if N<=20:
        am=[sum(1<<y for y in a) for a in adj];d=[0]*(N+1)
        for S in range(1<<N):
            if all((am[v]&S).bit_count()<=1 for v in range(N) if S>>v&1): d[S.bit_count()]+=1
        assert ge(d,total),(lengths,seed,d,total)
    return 1

if __name__=='__main__':
    count=0
    for a,b in product(range(3,62,2),repeat=2):
        assert ge(mul(P(a),C(b)),C(a+b));count+=1
    print('ordered odd-pair inequalities:',count)
    count=0
    for m in (2,4):
        for lengths in product((3,5,7),repeat=m):
            for status in product((0,1),repeat=m):
                check_partition(lengths,status);count+=1
    rng=Random(139)
    for _ in range(500):
        m=rng.choice((6,8,10));lengths=[rng.randrange(3,20,2) for _ in range(m)]
        check_partition(lengths,[rng.randrange(2) for _ in range(m)]);count+=1
    print('complementary-state polynomial inequalities:',count)
    count=0
    for n in range(3,16,2):
        for _ in range(50):
            m=make_matching(n,rng);white={y for y in m if y>=n and rng.randrange(2)}
            count+=check_local(n,m,white)
    print('pattern-specific majority-rotation inequalities:',count)
    count=0
    for ls in ((3,3,6),(3,5,8),(3,3,4,4),(5,5,10),(3,3,3,3,6,6)):
        for seed in range(3): count+=explicit_graph(ls,seed)
    print('explicit cubic factor/core enumerations:',count)
