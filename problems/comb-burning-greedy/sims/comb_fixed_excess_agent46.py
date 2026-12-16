"""Finite-width compression for tooth-dominant comb burning.
A cover is dict radius -> (spine position, depth), with all radii 0..t-1.
The algorithm maps arbitrary valid covers at t=n+s,m=t+k to any width
n2 >= N(s), preserving s,k and all balls' count. No graph-sized arrays.
"""
from collections import defaultdict
from random import Random
from math import isqrt


def params(s):
    R=10*s+10; Q=20*s+20
    H=2*s*(2*Q+1)+4*s+2
    N=2*H+Q+2
    return R,Q,H,N


def covers(n,m,balls):
    t=len(balls)
    assert set(balls)==set(range(t))
    own=[[] for _ in range(n)]
    reach=[-10**30]*n
    for r,(p,d) in balls.items():
        assert 0<=p<n and 0<=d<m
        own[p].append((max(0,d-r),min(m-1,d+r)))
        reach[p]=max(reach[p],r-d+1)
    c=reach[:]
    for i in range(1,n): c[i]=max(c[i],c[i-1]-1)
    for i in range(n-2,-1,-1): c[i]=max(c[i],c[i+1]-1)
    for j in range(n):
        end=max(-1,min(m-1,c[j]-1))
        for a,b in sorted(own[j]):
            if a>end+1: return False
            end=max(end,b)
        if end!=m-1: return False
    return True


def prefix_on(j,r,p,d):
    if r<d: return 0
    return r+d+1 if p==j else max(0,r-d+1-abs(j-p))


def compress(n,s,k,balls,n2):
    R,Q,H,N=params(s); t=n+s;t2=n2+s;m=t+k;m2=t2+k
    assert s>=1 and 1<=k<=4*s and min(n,n2)>=N
    assert covers(n,m,balls)
    groups=defaultdict(list)
    for r,(p,d) in balls.items(): groups[p].append(r)
    assert len(groups)==n
    multi={j for j,g in groups.items() if len(g)>=2}
    low={j for j,g in groups.items() if len(g)==1 and g[0]<=R}
    root=max(balls,key=lambda r:r-balls[r][1])
    z=t-1-root+balls[root][1]
    assert k+z<=4*s
    rootset={root}
    fixed=set()
    cone=[(-10**30,-1)]*n
    ownprefix=[(0,-1)]*n
    for r,(p,d) in balls.items():
        if r>=d:
            cone[p]=max(cone[p],(r-d+1,r))
            ownprefix[p]=max(ownprefix[p],(r+d+1,r))
    for i in range(1,n): cone[i]=max(cone[i],(cone[i-1][0]-1,cone[i-1][1]))
    for i in range(n-2,-1,-1): cone[i]=max(cone[i],(cone[i+1][0]-1,cone[i+1][1]))
    def add_prefix(j):
        r=max(cone[j],ownprefix[j])[1]
        assert r>=t-1-H and balls[r][1]<=H
        rootset.add(r)
    for j in low: add_prefix(j)
    while True:
        todo=[j for j in multi-fixed if not any(r>Q and r not in rootset for r in groups[j])]
        if not todo: break
        for j in todo: add_prefix(j); fixed.add(j)
    assert all(t-1-r+balls[r][1]<=H for r in rootset)
    special=sorted(multi|low|{balls[r][0] for r in rootset})
    q=len(special)
    assert q<=2*R+2*s+3
    i=special.index(balls[root][0])
    left=i<=q-1-i
    shift=n2-q if left else 0
    pos={j:shift+a for a,j in enumerate(special)}
    donor_map={r:t2-1-(t-1-r) for r in rootset}
    assert all(r>Q for r in donor_map.values())
    out={donor_map[r]:(pos[balls[r][0]],balls[r][1]) for r in rootset}
    old_to_new=donor_map.copy()
    large=iter(range(Q+1,t2-1-H))
    for j in special:
        for r in groups[j]:
            if r in rootset: continue
            rr=r if r<=Q else next(large)
            old_to_new[r]=rr
    assert len(set(old_to_new.values()))==len(old_to_new)
    roots=out.copy()
    for j in special:
        p=pos[j]
        end=max([0]+[prefix_on(p,r,*pd) for r,pd in roots.items()])
        for r in groups[j]:
            if r in rootset: continue
            rr=old_to_new[r]
            out[rr]=(p,min(end+rr,m2-1));end+=2*rr+1
        assert end>=m2,(n,s,k,n2,j,groups[j],end,m2)
    rest=sorted(set(range(t2))-set(out))
    assert len(rest)==n2-q and (not rest or rest[0]>R)
    for j,r in enumerate(rest,1):
        p=shift-j if left else q+j-1
        end=max(0,prefix_on(p,donor_map[root],*roots[donor_map[root]]))
        out[r]=(p,min(end+r,m2-1))
        assert end+2*r+1>=m2
    assert covers(n2,m2,out)
    return out, q, len(rootset)


def build(n,s,rng,kind):
    """Diverse explicit source covers, not an optimality oracle."""
    t=n+s
    if kind==0: # one high singleton donor, near-balanced pairs on other teeth
        k=rng.randint(1,max(1,s))
        m=t+k
        anchor=rng.randrange(n)
        order=sorted((j for j in range(n) if j!=anchor),key=lambda j:abs(j-anchor))
        balls={t-1:(anchor,k)}
        groups=[(r,2*s-1-r) for r in range(s)]+[(r,) for r in range(2*s,t-1)]
        assert len(groups)==n-1
        for j,g in zip(order,groups):
            end=max(0,t-k-abs(j-anchor))
            for r in g: balls[r]=(j,min(end+r,m-1));end+=2*r+1
            assert end>=m
    elif kind==1 or s==1: # one root donor, arbitrary near-median shift, shrink m
        h=1; a=s-1; L=t-1
        anchor=rng.randrange(n)
        order=sorted(range(n),key=lambda j:abs(j-anchor))
        root={t-1:(anchor,0)}
        groups=[(r,2*a-1-r) for r in range(a)]+[(r,) for r in range(2*a,L)]
        c=[max(0,t-abs(j-anchor)) for j in order]
        cap=min(p+sum(2*r+1 for r in g) for p,g in zip(c,groups))
        k=rng.randint(1,cap-t);m=t+k
        balls=root.copy()
        for j,g,end in zip(order,groups,c):
            for r in g: balls[r]=(j,min(end+r,m-1));end+=2*r+1
    else: # localized pair zone, several root donors with randomized small depths
        h=rng.randint(1,min(s//2,max(1,isqrt(s))))
        a=s-h;L=t-h
        assert h<=a
        start=rng.randrange(n-a+1)
        root={}
        for i in range(h):
            lo=start+i*a//h;hi=start+(i+1)*a//h-1
            root[t-1-i]=((lo+hi)//2,rng.randint(0,max(0,s//5)))
        order=list(range(start,start+a))
        rng.shuffle(order)
        order+=sorted((j for j in range(n) if not start<=j<start+a),key=lambda j:min(abs(j-start),abs(j-(start+a-1))))
        groups=[(r,2*a-1-r) for r in range(a)]+[(r,) for r in range(2*a,L)]
        c=[max([0]+[prefix_on(j,r,*pd) for r,pd in root.items()]) for j in order]
        cap=min(p+sum(2*r+1 for r in g) for p,g in zip(c,groups))
        if cap<=t: return build(n,s,rng,1)
        k=rng.randint(1,cap-t);m=t+k
        balls=root.copy()
        for j,g,end in zip(order,groups,c):
            for r in g: balls[r]=(j,min(end+r,m-1));end+=2*r+1
    assert covers(n,m,balls)
    return k,balls


if __name__=='__main__':
    rng=Random(20261201); cases=0; maxq=0; maxh=0; shrink=0; grow=0
    for s in range(1,13):
        *_,N=params(s)
        for it in range(12):
            n=N+rng.randint(0,200);n2=N+rng.randint(0,200)
            k,balls=build(n,s,rng,it%3)
            out,q,h=compress(n,s,k,balls,n2)
            cases+=1; maxq=max(maxq,q); maxh=max(maxh,h)
            shrink+=n2<n;grow+=n2>n
    print('PASS',cases,'compression cases; shrink',shrink,'grow',grow,'max skeleton',maxq,'max donors',maxh)
