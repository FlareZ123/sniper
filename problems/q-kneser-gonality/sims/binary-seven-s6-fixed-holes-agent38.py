#!/usr/bin/env python3
"""Local certificate for the fixed-hole exclusions at m=10,s=6.
No sampling. Matrix encodings are column-major as in Agent 12.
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
def ev(a,x,d):
    r=0
    for i in range(d):
        if x>>i&1:r^=(a>>(d*i))&((1<<d)-1)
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
Us=[S for S in spaces if all(len({ev(t,x,3)^j for t in S for j in (0,x)})==8 for x in range(1,8))]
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
    heavy=frozenset(t for t in V if w.get(t,0)==b)
    light=frozenset(t for t in V if w.get(t,0)==b-a)
    assert len(heavy)==4 and rank(t^min(heavy) for t in heavy)==2
    assert len(light)==2
    fs=affine_flats(V);decompositions=defaultdict(set)
    for A,d,m in fs:
        for B,e,n in fs:
            if A&B and m+n>16:continue
            if (rank(d|e)==2 and not A&B) or (rank(d|e)==3 and A&B):
                f=tuple(m*(x in A)+n*(x in B) for x in v)
                decompositions[f].add(tuple(sorted(((m,tuple(sorted(A))),(n,tuple(sorted(B)))))))
    ds=set();num=0
    for U in Us:
        if U&V!={0}:continue
        f=tuple(16-sum(w.get(t^u,0) for u in U) for t in v)
        if f in decompositions:
            num+=1;ds.update(decompositions[f])
            if b==12:assert f==(4,)*8
            else:assert f==tuple(0 if t in (0,I) else 4 if t in heavy else 8 for t in v)
    assert num>0
    if b==12:
        assert {tuple(m for m,S in D) for D in ds}=={(2,2),(4,4)}
        for D in ds:
            (m,A),(n,B)=D
            if m==2:assert set(A)==set(B)==V
            else:assert not set(A)&set(B) and set(A)|set(B)==V
        adj=defaultdict(set)
        for x in range(1,8):
            bins=defaultdict(list)
            for t in w:bins[ev(t,x,3)].append(t)
            for ts in bins.values():
                assert sum(w[t] for t in ts)==16
                if len(ts)==2:
                    t,u=ts;adj[t].add(u);adj[u].add(t)
        seen={min(heavy)};todo=list(seen)
        while todo:
            for u in adj[todo.pop()]-seen:seen.add(u);todo.append(u)
        assert heavy<=seen
    else:
        assert {tuple(m for m,S in D) for D in ds}=={(4,4),(4,8)}
        for D in ds:
            (m,A),(n,B)=D
            if n==8:assert set(B)==light and set(A)==heavy
            else:assert set(A)&set(B)==light and set(A)|set(B)==heavy|light
    print('profile',p,a,'admissible kernels',num,'projected decompositions',len(ds))

for p in (4,12):
    for a in (1,3,4):check(p,a)
for p in (6,10):check(p,2)

# Exact 4x4 local operator-space lemma. A linear space S of endomorphisms
# containing I and of dimension >=3 cannot have dim S(y)=2 for every y!=0.
d=4;q=16;I4=sum(1<<(d*i+i) for i in range(d))
def compose(a,b):return sum(ev(a,(b>>(d*i))&15,d)<<(d*i) for i in range(d))
gens=[I4^(1<<(d*j+i)) for i in range(d) for j in range(d) if i!=j]
seen=set();classes=[]
for a in range(1<<16):
    if a in seen:continue
    orb={a};todo=[a]
    while todo:
        x=todo.pop()
        for g in gens:
            y=compose(g,compose(x,g))
            if y not in orb:orb.add(y);todo.append(y)
    seen.update(orb);classes.append(a)
assert len(seen)==65536 and len(classes)==34
exceptional=[]
for a in classes:
    if a in (0,I4):continue
    rows=[]
    for y in range(1,q):
        ay=ev(a,y,d)
        if ay in (0,y):continue
        for l in range(1,q):
            if (l&y).bit_count()%2==0 and (l&ay).bit_count()%2==0:
                rows.append(sum(l<<(d*c) for c in range(d) if y>>c&1))
    N=nullbasis(rows,16)
    assert len(N)>=2
    if len(N)>2:
        witnesses=[y for y in range(1,q) if all(ev(b,y,d) in (0,y) for b in N)]
        assert witnesses
        exceptional.append((a,len(N),witnesses))
assert len(exceptional)==4
print('LLD 34 classes, exceptional hulls:',exceptional)
print('PASS: eight s=6 profiles excluded by fixed-hole proof and exact local checks')
