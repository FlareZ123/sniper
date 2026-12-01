#!/usr/bin/env python3
"""Finite high-bin and projected-pattern certificate for s=5 weights 2/14.
All enumeration is binary exact, with no external packages.
"""
from itertools import combinations
from collections import Counter

def basis(rows):
    b={}
    for r in rows:
        while r:
            j=r.bit_length()-1
            if j in b:r^=b[j]
            else:b[j]=r;break
    return b

def rank(xs):return len(basis(xs))
def ev(a,x):
    r=0
    for i in range(3):
        if x>>i&1:r^=(a>>(3*i))&7
    return r

def span(xs):
    v=[0]
    for x in xs:v += [y^x for y in v]
    return frozenset(v)

def reduce(b,x):
    for j,r in sorted(b.items(),reverse=True):
        if x>>j&1:x^=r
    return x

# Small Cayley-graph independent-set bounds. Enumerate all subsets of 16 points.
mx_folded=mx_mixed=0
for mask in range(1<<16):
    S=[v for v in range(16) if mask>>v&1]
    if any((u^v).bit_count()==1 for u,v in combinations(S,2)):continue
    if len({v.bit_count()%2 for v in S})==2:mx_mixed=max(mx_mixed,len(S))
    if all(u^v!=15 for u,v in combinations(S,2)):mx_folded=max(mx_folded,len(S))
assert mx_folded==mx_mixed==5
print('four-cube mixed independence and folded independence:',mx_mixed,mx_folded)

heavy=[102,156,250,375,397,491];light=[115,142,253,354,415,492]
I=273;Z={0,I};V=frozenset(heavy)|Z;W=frozenset(light)|Z
H=sorted({v^w for v in V for w in W});assert len(H)==32
assert rank(V)==rank(W)==3 and V&W==Z
assert all({ev(t,x) for t in heavy}=={ev(t,x) for t in light}==set(range(8))-{0,x} for x in range(1,8))
edges=[(i,j,x-1) for i,a in enumerate(heavy) for j,b in enumerate(light,6) for x in range(1,8) if ev(a,x)==ev(b,x)]
assert len(edges)==42
adj=[[] for _ in range(12)]
for i,j,x in edges:adj[i].append((j,x));adj[j].append((i,x))
partitions=[[1<<i for i in range(7)]]
for i,j in combinations(range(1,8),2):
    mask=(1<<(i-1))|(1<<(j-1))|(1<<((i^j)-1));p=[mask]+[1<<a for a in range(7) if not(mask>>a&1)]
    if p not in partitions:partitions.append(p)
assert len(partitions)==8
for p in partitions:
    eq=[];ne=[]
    for i,j in combinations(range(7),2):
        z=(1<<i)|(1<<j)
        (eq if any(z&~v==0 for v in p) else ne).append(z)
    sol=[]
    for mask in range(1<<11):
        bits=mask<<1
        vals={0:0};todo=[0];rel=eq[:]
        while todo:
            i=todo.pop()
            for j,x in adj[i]:
                z=vals[i]^((1<<x) if (bits>>i^bits>>j)&1 else 0)
                if j in vals:rel.append(z^vals[j])
                else:vals[j]=z;todo.append(j)
        assert len(vals)==12
        b=basis(rel)
        if any(reduce(b,z)==0 for z in ne):continue
        assert all(r.bit_count()%2==0 for r in b.values())
        sol.append(mask)
    assert sol==[0]
print('all eight nonconstant high-kernel partitions force equal type sums')

weights={a:14 for a in heavy}|{a:2 for a in light}
counts=Counter()
for d in [2,3]:
    spaces={span(C) for C in combinations(H[1:],d) if rank(C)==d}
    Us=[U for U in spaces if all(len({ev(t,x)^j for t in U for j in (0,x)})==8 for x in range(1,8))]
    for U in Us:
        cs={a:min(a^b for b in U) for a in H}
        C=sorted(set(cs.values()));n=len(C).bit_length()-1
        assert len(C)==1<<n
        cap=1<<(7-n)
        rem=tuple(cap-sum(weights.get(a^b,0) for b in U) for a in C)
        if min(rem)<0:continue
        fs=[]
        for mask in range(1,1<<len(C)):
            S=frozenset(a for j,a in enumerate(C) if mask>>j&1);sz=len(S)
            if sz&(sz-1):continue
            ds={cs[a^min(S)] for a in S}
            if any(cs[a^b] not in ds for a in ds for b in ds):continue
            wt=16//sz
            if wt<=cap:fs.append((S,ds,wt))
        dec=[]
        for S,D,m in fs:
            for T,E,l in fs:
                if tuple(m*(a in S)+l*(a in T) for a in C)!=rem:continue
                dim=len({cs[a^b] for a in D for b in E}).bit_length()-1
                if (dim==n and S&T) or (dim==n-1 and not S&T):dec.append((S,m,T,l))
        if not dec:continue
        assert {cs[a] for a in V}==set(C)
        mult={a:(sum(a^b in heavy for b in U),sum(a^b in light for b in U),rem[j]) for j,a in enumerate(C)}
        if d==2:
            assert U<=W and U&V=={0} and I not in U
            assert sorted(mult.values())==[(0,3,10)]*2+[(1,0,2)]*6
            fsmall={a for a in C if mult[a][0]==0};m,l=2,8;counts['two']+=1
        elif U==W:
            assert U&V==Z
            assert sorted(mult.values())==[(0,6,20)]+[(2,0,4)]*3
            fsmall={cs[0]};m,l=4,16;counts['pure']+=1
        else:
            assert len(U&V)==2 and I not in U and len(U&W)==4
            assert sorted(mult.values())==[(1,3,12)]*2+[(2,0,4)]*2
            fsmall={cs[0],cs[I]};m,l=4,8;counts['mixed']+=1
            assert fsmall=={a for a in C if mult[a][0]==1}
        for S,k,T,j in dec:
            if k>j:S,k,T,j=T,j,S,k
            assert (k,j)==(m,l) and S==set(C) and T==fsmall
assert counts=={'two':4,'pure':1,'mixed':24}
print('exact low-kernel patterns:',dict(counts))
print('PASS')
