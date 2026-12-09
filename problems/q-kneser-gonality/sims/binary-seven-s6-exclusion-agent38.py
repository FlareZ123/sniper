#!/usr/bin/env python3
"""Local certificate for the final four dimension-ten s=6 profile exclusions.
Uses the same matrix encoding and normalized high spaces as Agent 12.
"""
from itertools import combinations
from collections import defaultdict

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

def nullbasis(rows,n):
    b=basis(rows);v=[]
    for i in range(n):
        if i not in b:
            x=1<<i
            for j,r in sorted(b.items()):
                if (r&x).bit_count()%2:x^=1<<j
            v.append(x)
    return v

I=273
H=[x for x in range(512) if all((x&l).bit_count()%2==0 for l in (127,155,276))]
assert len(H)==64
V1=frozenset((0,95,171,244,I,334,442,485));V2=frozenset((0,106,157,247,I,379,396,486))
spaces=set()
for a,b,c in combinations(H[1:],3):
    S=span([a,b,c])
    if len(S)==8:spaces.add(S)
Us=[S for S in spaces if all(len({ev(t,x)^j for t in S for j in (0,x)})==8 for x in range(1,8))]
assert len(Us)==226

def affine_flats(V):
    V=sorted(V);out=[]
    for mask in range(1,256):
        S=frozenset(t for j,t in enumerate(V) if mask>>j&1);sz=len(S)
        if sz&(sz-1):continue
        D={x^min(S) for x in S}
        if rank(D)!=sz.bit_length()-1:continue
        out.append((S,D,16//sz))
    return out

def weights(p,a):
    w=dict(zip((95,99,106,157,171,244,247,253),(p,a,16-p-a,16-p,p,p-a,16-p,a)))
    w.update({t^I:v for t,v in list(w.items())});return {t:m for t,m in w.items() if m}

def check(p,a):
    V=V1 if p>8 else V2;v=sorted(V);b=max(p,16-p);w=weights(p,a)
    J=frozenset(t for t in V if w.get(t,0)==b)
    K=frozenset(t for t in V if w.get(t,0)==b-a)
    Z=frozenset((0,I));K0=K|Z
    assert len(J)==4 and len(K)==2 and len(K0)==4 and J==V-K0
    assert K0=={x^min(J) for x in J} and I in K0 and rank(K0)==2
    fs=affine_flats(V);D=defaultdict(set)
    for A,d,m in fs:
        for B,e,n in fs:
            if A&B and m+n>16:continue
            if (rank(d|e)==2 and not A&B) or (rank(d|e)==3 and A&B):
                f=tuple(m*(x in A)+n*(x in B) for x in v)
                D[f].add(frozenset(((m,A),(n,B))))
    if b==12:
        fA=tuple(8 if t in Z else 4 if t in J else 0 for t in v)
        fB=tuple(6 if t in K0 else 2 for t in v)
        fC=(4,)*8
        expected={fA,fB,fC}
    else:
        fA=tuple(6 if t in J else 2 for t in v)
        fB=tuple(10 if t in K else 2 for t in v)
        expected={fA,fB}
    found=defaultdict(int)
    for U in Us:
        if U&V!={0}:continue
        f=tuple(16-sum(w.get(t^u,0) for u in U) for t in v)
        if f in D:found[f]+=1
    assert set(found)==expected and all(n==16 for n in found.values())
    if b==12:
        assert len(D[fA])==2 and frozenset(((4,J),(8,Z))) in D[fA]
        for dec in D[fA]:
            if dec==frozenset(((4,J),(8,Z))):continue
            (m,A),(n,B)=dec
            assert m==n==4 and A&B==Z and A|B==Z|J and len(A&J)==len(B&J)==2
        assert D[fB]=={frozenset(((2,V),(4,K0)))}
        assert len(D[fC])==8
        for dec in D[fC]:
            if dec==frozenset(((2,V),)):continue
            (m,A),(n,B)=dec
            assert m==n==4 and not A&B and A|B==V
    else:
        assert D[fA]=={frozenset(((2,V),(4,J)))}
        assert D[fB]=={frozenset(((2,V),(8,K)))}
    # Two-type high bins supply translations/complements between all heavy
    # hole sets (and complementary-weight isolate sets).
    adj=defaultdict(set);rows=[];ts=sorted(w);binslist=[]
    for x in range(1,8):
        bins=defaultdict(list)
        for t in w:bins[ev(t,x)].append(t)
        for L in bins.values():
            assert sum(w[t] for t in L)==16
            rows.append(sum(1<<ts.index(t) for t in L));binslist.append(L)
            if len(L)==2:
                t,u=L;adj[t].add(u);adj[u].add(t)
    seen={min(J)};todo=list(seen)
    while todo:
        for u in adj[todo.pop()]-seen:seen.add(u);todo.append(u)
    assert J<=seen
    if b==12:
        comp={t for t in w if w[t]==4};tiny={t for t in w if w[t]==2}
        assert seen==J|comp and len(comp)==4 and len(tiny)==6
        # All coordinate sums satisfy bin equations. If heavy sum is zero,
        # all tiny/light sums agree, and all complementary sums are zero.
        N=nullbasis(rows,len(ts));assert len(N)==2
        for z in span(N):
            if all(not(z>>ts.index(t)&1) for t in J):
                assert all(not(z>>ts.index(t)&1) for t in comp)
                assert len({z>>ts.index(t)&1 for t in tiny|K})==1
        assert any(sorted(w[t] for t in L)==[2,2,12] for L in binslist)
        for t in K:assert any(t in L and sorted(w[u] for u in L)==[2,4,10] for L in binslist)
    print('profile',p,a,'admissible kernels',sum(found.values()),'patterns',len(found),'heavy two-bin component size',len(seen))

for p,a in [(4,2),(12,2),(6,4),(10,4)]:check(p,a)
print('PASS: all four remaining local profiles have the required exact decompositions and high-bin relations')
