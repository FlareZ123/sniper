#!/usr/bin/env python3
"""Direct witness audit for 616 blocks in AG(5,16); no search needed.
GF(16)=F2[a]/(a^4+a+1), labels binary polynomial coefficients.
"""
from itertools import product
Q=16

def mul(a,b):
    p=0
    for i in range(4):
        if b & (1<<i): p ^= a << i
    for i in range(6,3,-1):
        if p & (1<<i): p ^= 19 << (i-4)
    return p
M=[[mul(a,b) for b in range(Q)] for a in range(Q)]
assert all(M[a][b]==M[b][a] for a,b in product(range(Q),repeat=2))
assert all(any(M[a][b]==1 for b in range(1,Q)) for a in range(1,Q))
def tr(a):
    t=0
    for _ in range(4): t^=a;a=M[a][a]
    return t
W=[a for a in range(Q) if tr(a)==0];O=[a for a in range(Q) if tr(a)==1]
assert W==list(range(8)) and O==list(range(8,16))
# Domain basis (1,0),(0,1),(a,0),(0,a),(a²,0),(0,a²).
# Selected exact witness, not a reliance on search completeness.
def endpoint(a,b):
    # B(a,b)=(a+b+5*(a mod 2)+2*(b mod 2), a+2*(a mod 2)+5*(b mod 2))
    return (a^b^(5 if a&1 else 0)^(2 if b&1 else 0),a^(2 if a&1 else 0)^(5 if b&1 else 0))
def position(t,a,b):
    c,d=endpoint(a,b)
    return (M[1^t][a]^M[t][c],M[1^t][b]^M[t][d])
ends={endpoint(a,b) for a,b in product(W,repeat=2)};assert ends==set(product(W,repeat=2))
rows={}
for t in range(Q):
    P={position(t,a,b) for a,b in product(W,repeat=2)}
    assert len(P)==64
    if t<2:
        assert P==set(product(W,repeat=2));continue
    cand=[]
    for m in range(Q+1):
        I={x if m==Q else y^M[m][x] for x,y in P}
        if len(I)==4:
            full={(x,y) for x,y in product(range(Q),repeat=2) if (x if m==Q else y^M[m][x]) in I}
            assert P==full
            cand.append((m,tuple(sorted(I))))
    assert len(cand)==1
    rows[t]=cand[0]
print('rows',rows)
# Enumerate each block's points, assert each 20-bit point has one owner.
N=Q**5;owner=[-1]*N;origins=[];counts=[];dims=[]
def idx(t,x,y,u,v): return t+16*x+256*y+4096*u+65536*v
def block(points,dim):
    i=len(origins);n=0
    for p in points:
        k=idx(*p)
        assert owner[k]==-1,(i,owner[k],p)
        owner[k]=i
        if n==0:origins.append(k)
        n+=1
    assert n==Q**dim,(i,dim,n)
    counts.append(n);dims.append(dim)
for a,b in product(W,repeat=2):
    block(((t,*position(t,a,b),u,v) for t,u,v in product(range(Q),repeat=3)),3)
for t,(m,I) in rows.items():
    for c in range(Q):
        if c in I:continue
        if m==Q:block(((t,c,y,u,v) for y,u,v in product(range(Q),repeat=3)),3)
        else:block(((t,x,M[m][x]^c,u,v) for x,u,v in product(range(Q),repeat=3)),3)
def point(t,x,y,z,f): return (t,x,y,z,f) if t==0 else (t,x,y,f,z)
for t in [0,1]:
    for a,c in product(O,W):
        block((point(t,a,y,c,f) for y,f in product(range(Q),repeat=2)),2)
        block((point(t,x,x^a,x^c,f) for x,f in product(range(Q),repeat=2)),2)
    for b,c in product(O,O):
        block((point(t,x,b,c,f) for x,f in product(range(Q),repeat=2)),2)
assert -1 not in owner
assert len(counts)==616 and dims.count(3)==232 and dims.count(2)==384
# Translation by direction d fixes every block iff it preserves each representative.
# Since all blocks are affine flats, this is precisely common direction membership.
common=[d for d in range(N) if all(owner[p^d]==i for i,p in enumerate(origins))]
assert common==[0]
print('PASS',{'points':N,'blocks':len(counts),'3-flats':dims.count(3),'planes':dims.count(2),'common_direction_count':len(common)})
