#!/usr/bin/env python3
"""Exact certificate for the complete-tripartite Cartesian-power classification.
Standard library only. 0/1 vertex colors; K222 alphabet parts {0,1},{2,3},{4,5}.
"""
from itertools import product, combinations

# A triangle- and C4-free coloring of a K222 line has one all-0,
# one all-1 and one split part. Enumerate without symmetry pruning.
LINES = tuple(x for x in range(64)
              if sorted((x >> (2*p)) & 3 for p in range(3)) in ([0,1,3],[0,2,3]))
assert len(LINES)==12

def independent(m):
    return sum(bool(m & (3 << (2*p))) for p in range(3)) <= 1

def compat(x,y):
    return independent(x&y) and independent((~(x|y))&63)

def transpose(p):
    return tuple(sum(((p[i]>>j)&1)<<i for i in range(6)) for j in range(6))

planes=[]
def gen2(rows=()):
    if len(rows)==6:
        if all(x in LINES for x in transpose(rows)):
            planes.append(rows)
        return
    for x in LINES:
        if all(j//2==len(rows)//2 or compat(x,y) for j,y in enumerate(rows)):
            gen2(rows+(x,))
gen2()
assert len(planes)==168 and len(set(planes))==168
print('valid planes',len(planes),flush=True)

# Enumerate all 3D arrays by stacking six good z-planes. Every cross
# plane with x or y fixed must be good. For each existing prefix of
# a cross plane, store its possible next line. Bitsets make intersection exact.
nextline=[{} for _ in range(6)]
for p in planes:
    for d in range(6):
        nextline[d][p[:d]]=nextline[d].get(p[:d],0)|(1<<p[d])
tr=[transpose(p) for p in planes]
P=[p+t for p,t in zip(planes,tr)]
masks=[[0]*64 for _ in range(12)]
for j,p in enumerate(P):
    for i,x in enumerate(p): masks[i][x]|=1<<j
allp=(1<<len(P))-1
arrays=set()

def gen3(ids=()):
    d=len(ids)
    if d==6:
        a=sum(x<<(6*(6*z+y)) for z,k in enumerate(ids) for y,x in enumerate(planes[k]))
        assert a not in arrays
        arrays.add(a); return
    cand=allp
    for i in range(12):
        allowed=nextline[d].get(tuple(P[j][i] for j in ids),0)
        m=0
        while allowed:
            x=(allowed&-allowed).bit_length()-1
            allowed&=allowed-1
            m|=masks[i][x]
        cand&=m
        if not cand:return
    while cand:
        j=(cand&-cand).bit_length()-1; cand&=cand-1
        gen3(ids+(j,))
gen3()
assert len(arrays)==14448
print('valid 3D arrays',len(arrays),flush=True)

# Generators of Aut(K222)^3, coordinate permutations, global complement.
V=list(product(range(6),repeat=3)) # coordinate order z,y,x
ix={x:i for i,x in enumerate(V)}
perms=[]
for d in range(3):
    for pp in [(1,0,2,3,4,5),(0,1,3,2,4,5),(0,1,2,3,5,4),
               (2,3,0,1,4,5),(0,1,4,5,2,3)]:
        perms.append([ix[x[:d]+(pp[x[d]],)+x[d+1:]] for x in V])
for i,j in [(0,1),(1,2)]:
    perms.append([ix[tuple(x[j] if k==i else x[i] if k==j else x[k] for k in range(3))] for x in V])
T=[[[sum(1<<p[6*k+j] for j in range(6) if a>>j&1) for a in range(64)]
    for k in range(36)] for p in perms]
full=(1<<216)-1
S=set(arrays);reps=[]
while S:
    a=min(S);S.remove(a);Q=[a]
    for b in Q:
        for c in [b^full]+[sum(t[k][(b>>(6*k))&63] for k in range(36)) for t in T]:
            assert c in arrays
            if c in S:S.remove(c);Q.append(c)
    reps.append((a,len(Q)))
assert [n for a,n in reps]==[432,1728,3072,9216]
print('orbit sizes',[n for a,n in reps],flush=True)

# H = subdivision of K3,3, branch vertices L0,L1,L2,R0,R1,R2;
# interior vertices named (i,j,k), zero-based, in row-major order.
lengths=((1,1,4),(2,2,3),(3,3,2))
W=[('L',i) for i in range(3)]+[('R',j) for j in range(3)]+[
    (i,j,k) for i in range(3) for j in range(3) for k in range(lengths[i][j]-1)]
wix={w:i for i,w in enumerate(W)}
E=[]
for i in range(3):
    for j in range(3):
        path=[('L',i)]+[(i,j,k) for k in range(lengths[i][j]-1)]+[('R',j)]
        E.extend((wix[u],wix[v]) for u,v in zip(path,path[1:]))
assert len(W)==18 and len(E)==21
# Compact explicit embeddings, one per orbit, in W order.
# Triples are encoded as zyx digit strings.
embeds=[
 '003 202 323 004 005 420 303 300 400 204 205 222 220 324 024 325 025 423',
 '002 534 523 004 502 103 005 205 203 034 532 134 133 023 024 521 501 123',
 '000 032 011 050 005 512 500 502 542 052 035 232 212 014 010 041 001 511',
 '000 032 011 004 050 512 500 502 542 034 052 232 212 041 001 015 010 511',
]
for (a,size),s in zip(reps,embeds):
    img=[tuple(map(int,x)) for x in s.split()]
    assert len(img)==len(W) and len(set(img))==len(W)
    assert all(not (a>>ix[x]&1) for x in img)
    for u,v in E:
        diff=[(x,y) for x,y in zip(img[u],img[v]) if x!=y]
        assert len(diff)==1 and diff[0][0]//2!=diff[0][1]//2
    print('H embedding checked, orbit',size,flush=True)

# Necessary condition for layeredness: each cube coordinate is a monotone
# bit on the bipartition, and its crossing edges are a matching; all edges
# partition into such cuts. Exhaustively enumerate cuts and exact covers.
adj=[[] for _ in W]
for u,v in E:adj[u].append(v);adj[v].append(u)
part={0:1};Q=[0]
for u in Q:
    for v in adj[u]:
        if v not in part:part[v]=1-part[u];Q.append(v)
        else:assert part[v]!=part[u]
assert len(part)==len(W)
D=[(u,v) if part[u]==0 else (v,u) for u,v in E]
cuts=set()
for bits in range(1<<len(W)):
    used=0;ed=0
    for k,(u,v) in enumerate(D):
        a,b=(bits>>u)&1,(bits>>v)&1
        if a>b:break
        if a!=b:
            uv=(1<<u)|(1<<v)
            if used&uv:break
            used|=uv;ed|=1<<k
    else:
        if ed:cuts.add(ed)
assert len(cuts)==23
byedge=[[z for z in cuts if z>>k&1] for k in range(len(E))]

def covers(rem):
    if not rem:return 1
    k=min((k for k in range(len(E)) if rem>>k&1),
          key=lambda k:sum(z&rem==z for z in byedge[k]))
    return sum(covers(rem^z) for z in byedge[k] if z&rem==z)
assert covers((1<<len(E))-1)==0
print('23 directed matching cuts; no edge partition: H nonlayered',flush=True)

# Explicit H -> L_3(C4). Middle layer of Q5, base nodes are bitmasks
# of weight 2 or 3. Attach a fresh length-3 path to each edge removing
# the maximum set bit from a weight-3 vertex S, with new nodes aS,bS.
A=set()
def edge(u,v):A.add(frozenset((u,v)))
for s in combinations(range(5),3):
    S=sum(1<<i for i in s)
    for i in s:
        t=S^(1<<i);edge(S,t)
        if i==max(s):
            edge(t,('a',S));edge(('a',S),('b',S));edge(('b',S),S)
img=[7,9,19,3,5,26,6,14,10,11,13,25,24,('b',19),('a',19),17,21,18]
assert len(img)==len(W) and len(set(img))==len(W)
assert all(frozenset((img[u],img[v])) in A for u,v in E)
print('H embedding in L_3(C4) verified',flush=True)
