#!/usr/bin/env python3
"""Exact signed certificate and grouped symbolic absorber replay.
Standard library only. Does not enumerate the enormous final prime modulus."""
from collections import Counter, defaultdict
from itertools import product, permutations
from math import comb

V=[v for v in product((-1,0,1), repeat=3) if any(v) and next(t for t in v if t)==1]
H8=((1,1,0),(-5,-4,-4),(-5,0,-4),(-1,1,-1),(0,-5,-4),(-5,-4,5),(-5,1,-4),(-5,1,4))
H6=((-5,-4,0),(2,-1,-1),(1,0,1),(-1,-1,1),(-1,1,2),(0,-5,-4))
L3=[((1,2,5),1),((1,3,2),1),((1,4,3),-1)]
L7=[((1,2,0),-1),((1,2,2),1),((1,3,0),1),((1,3,6),-1),((1,4,4),-1),((1,4,6),1),((1,5,3),1)]

def dot(x,y):
    return sum(a*b for a,b in zip(x,y))

def norm(x):
    u=pow(next(a for a in x if a),-1,7)
    return tuple(a*u%7 for a in x)

def verify_low(w):
    for v in V:
        c=Counter()
        for u,sgn in w.items():c[dot(v,u)%7]+=sgn
        assert all(c[r]==1 for r in range(7)),(v,c)

def verify_orbit_certificate():
    table={(0,0,1):(3,(2,1,0),1),(0,1,1):(6,(2,1,3),1),(0,1,2):(12,(4,0,0),0),
           (1,1,1):(4,(0,2,0),1),(1,1,2):(12,(0,2,3),1),(1,1,3):(12,(0,2,0),-1),
           (1,2,3):(8,(0,0,2),-1)}
    dirs={norm(x) for x in product(range(7),repeat=3) if any(x)}
    assert len(dirs)==57
    w={(0,0,0):-23}
    for r,(n,counts,weight) in table.items():
        orbit={norm(tuple(a*b%7 for a,b in zip(s,p))) for s in product((-1,1),repeat=3) for p in permutations(r)}
        assert len(orbit)==n and orbit<=dirs
        assert tuple(sum(dot(v,u)%7==0 for u in orbit) for v in ((1,0,0),(1,1,0),(1,1,1)))==counts
        dirs-=orbit
        for u in orbit:
            for t in range(1,7):w[tuple(t*a%7 for a in u)]=weight
    assert not dirs
    verify_low(w)
    assert sum(abs(a) for a in w.values())==293

def from_lines(lines,mass):
    w=Counter()
    for l,sgn in lines:
        for t in range(7):w[tuple(t*a%7 for a in l)]+=sgn
    w={u:s for u,s in w.items() if s}
    verify_low(w)
    assert sum(abs(s) for s in w.values())==mass
    return w

def absorber(w,H):
    g=len(H)
    groups=[tuple(i for i,v in enumerate(V) if dot(v,h)==0) for h in H]
    assert sorted(i for G in groups for i in G)==list(range(len(V)))
    assert max(abs(dot(v,h)) for v in V for h in H)<100
    group_of=[next(j for j,G in enumerate(groups) if i in G) for i in range(len(V))]
    copies=[(u,sgn) for u,wt in sorted(w.items()) for sgn in [1 if wt>0 else -1] for _ in range(abs(wt))]
    group_masks=[0]*g
    nblocks=0
    def new(j):
        nonlocal nblocks
        b=1<<nblocks;nblocks+=1;group_masks[j]|=b
        return b
    base=[[new(j) for j in range(g)] for _ in copies]
    pairs=[];removed=set()
    for j,G in enumerate(groups):
        pos=defaultdict(list);neg=defaultdict(list)
        for i,(u,sgn) in enumerate(copies):
            key=tuple(dot(V[v],u)%7 for v in G)
            (pos if sgn>0 else neg)[key].append(i)
        assert all(len(pos[k])>=len(neg[k]) for k in neg)
        for k,pl in pos.items():
            for i,i2 in zip(pl,neg[k]):
                pairs.append((j,i,i2));removed.update(((i,j),(i2,j)))
    edges=[]
    for i,(u,sgn) in enumerate(copies):
        for sub in range(1,1<<g):
            js=[j for j in range(g) if sub>>j&1]
            if len(js)==1 and (i,js[0]) in removed:continue
            edges.append((u,sum(base[i][j] for j in js),sgn*(-1)**(len(js)+1)))
    for j,i,i2 in pairs:
        js=[k for k in range(g) if k!=j]
        b=[new(k) for k in js]
        for sub in range(1,1<<len(js)):
            bits=sum(b[k] for k in range(len(js)) if sub>>k&1)
            sgn=(-1)**(sub.bit_count()+1)
            for ii,ss in ((i,sgn),(i2,-sgn)):
                edges.append((copies[ii][0],base[ii][j]|bits,ss))
    p=sum(s>0 for _,_,s in edges);n=len(edges)-p
    assert p-n==7
    collision_count=0;Nlow=Counter(u for u,_,s in edges if s<0)
    for vi,v in enumerate(V):
        Gmask=group_masks[group_of[vi]]
        pos=Counter();neg=Counter()
        for u,mask,sgn in edges:
            key=(dot(v,u)%7,mask&~Gmask)
            (pos if sgn>0 else neg)[key]+=1
        assert max(pos.values())==max(neg.values())==1
        assert all(mask for _,mask in neg)
        assert set(pos)==set(neg)|{(r,0) for r in range(7)}
        assert len({mask for _,mask in neg})==n
        nr=Counter(r for r,_ in neg)
        collision_count+=sum(comb(x,2) for x in nr.values())
    C=max(max(Nlow.values()),2*collision_count//49+1)
    k=49*C
    assert k>2*collision_count
    # Sequential coset prescription needs 1,3,9 forms and avoids <=100 roots.
    qbound=(20*k**9)**2
    assert qbound>2*len(V)*n
    print('groups',groups,'blocks',nblocks,'pairs',len(pairs),'P',p,'N',n)
    print('same-low-fiber collisions',collision_count,'max Nlow',max(Nlow.values()),'k',k,'q bound digits',len(str(qbound)))
    return n,k,qbound

if __name__=='__main__':
    verify_orbit_certificate()
    assert absorber(from_lines(L3,19),H8)[:2]==(8467,207635491)
    n,k,q=absorber(from_lines(L7,43),H6)
    assert (n,k)==(4591,45386985)
    print('Explicit sufficient q bound',q)
