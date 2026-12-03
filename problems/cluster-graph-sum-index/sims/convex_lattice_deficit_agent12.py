"""Exact convex-lattice missing-midpoint partitions and AP extension."""
from itertools import product, combinations
from math import prod
from random import Random


def floor_root(n,d):
    lo,hi=0,n+1
    while hi-lo>1:
        m=(lo+hi)//2
        if m**d<=n: lo=m
        else: hi=m
    return lo


def convex_partition(D,t,n=None):
    """Return n>=2**D disjoint t-cliques, allowed palette, missing vertices."""
    assert D>=2 and t>=2
    if n is None: n=2**D
    assert n>=2**D
    m=D-1
    k=max(1,floor_root(t//m,D+1))
    qs=list(product(range(k),repeat=m))
    # Lexicographic initial segment is a coordinatewise downset.
    M,delta=divmod(t+sum(sum(q*(q+1) for q in z) for z in qs),len(qs))
    heights={z:M-sum(q*(q+1) for q in z)+(i<delta) for i,z in enumerate(qs)}
    H=min(heights.values()); assert H>=1 and sum(heights.values())==t
    radix=2*k; W=radix**m
    groups=[[] for _ in range(2**D)]
    U=set(); E=set(); vectors=[]
    for x in product(range(1-k,k+1),repeat=m):
        q=tuple(v-1 if v>=1 else -v for v in x)
        h=heights[q]; base=sum(v*radix**j for j,v in enumerate(x))
        xp=sum((v%2)*2**j for j,v in enumerate(x))
        for y in range(1-h,h+1):
            v=base+W*y
            assert v not in U; U.add(v)
            groups[xp+(y%2)*2**m].append(v)
            if y in (1-h,h): E.add(v)
        vectors.append((x,h))
    assert all(len(a)==t for a in groups) and len(U)==2**D*t
    assert len(E)==2**D*k**m
    P=U-E
    # Full-width central box, omitting both extreme rows.
    a=sum((1-k)*radix**j for j in range(m))+W*(2-H)
    b=sum(k*radix**j for j in range(m))+W*(H-1)
    assert b-a+1==2**D*k**m*(H-1)>=t-1
    assert all(v in P for v in range(a,a+t-1))
    # Check every horizontal supporting plane, scaled by a safe denominator.
    # For eta=0, tilt toward center only to separate equality neighbors.
    # eps=1/(4*m*k) is small enough on the whole finite box.
    den=4*m*k
    for x,h in vectors:
        q=tuple(v-1 if v>=1 else -v for v in x)
        eta=h-M+sum(z*(z+1) for z in q)
        w=tuple((-1 if v>=1 else 1) if not eta else 0 for v in x)
        for xx,hh in vectors:
            if x==xx: continue
            tangent=den*(h-sum((2*v-1)*(z-v) for v,z in zip(x,xx)))+sum(s*(z-v) for s,v,z in zip(w,x,xx))
            assert den*hh<tangent
    # Extend palette superset by t-2 per clique. All old labels are parity-pure.
    for i in range(2**D,n):
        groups=[[2*v for v in A] for A in groups]
        groups.append(list(range(2*a-1,2*a+2*t-2,2)))
        P={2*v for v in P}|set(range(2*a,2*a+2*t-3))
        E={2*v for v in E}
        a*=2
        assert len(P)==(i+1)*t-2*(i+1-2**D)-len(E)
        assert not P&E
    return groups,P,E,k


def check(D,t,n):
    A,P,E,k=convex_partition(D,t,n)
    assert len(A)==n and all(len(a)==t and len(set(a))==t for a in A)
    assert len(set(v for a in A for v in a))==n*t
    assert all(len({v%2 for v in a})==1 for a in A)
    count=0
    if t<=220:
        S=set()
        for a in A:
            for x,y in combinations(a,2):
                c=(x+y)//2; assert c in P and c not in E
                S.add(c);count+=1
        assert len(S)<=n*t-2*(n-2**D)-2**D*k**(D-1)
    else:
        rng=Random((D<<40)+t*100+n)
        for a in A:
            for _ in range(2500):
                x,y=rng.sample(a,2);c=(x+y)//2
                assert c in P and c not in E;count+=1
            S=set(a)
            for c in E:
                for x in a:
                    if x>=c: continue
                    assert 2*c-x not in S
                    count+=1
    return k,len(E),count


if __name__=='__main__':
    count=0; incidences=0
    for D,tests in [(2,range(5,180)),(3,range(5,100)),(4,range(5,70)),(5,[5,23,200,256,1000,4000])]:
        for t in tests:
            n=2**D+(t%4)
            k,e,c=check(D,t,n);count+=1;incidences+=c
            if t==tests[-1]: print('D,t,n,k,missing',D,t,n,k,e,flush=True)
    for D,t in [(2,1000),(2,8000),(3,1500),(3,3000),(4,5000)]:
        k,e,c=check(D,t,2**D+1);count+=1;incidences+=c
        print('D,t,n,k,missing',D,t,2**D+1,k,e,flush=True)
    print('PASS partitions',count,'explicit pair/reflection checks',incidences,flush=True)
