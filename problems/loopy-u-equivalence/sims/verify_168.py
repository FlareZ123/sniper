"""Exact F_11 certificate for Agent50's 168-vertex KNSV example.
Requires Python 3 and NumPy. No floating point arithmetic.
"""
import itertools as I
from math import prod
import numpy as np

P, R, B, DR, DB = 11, 2, 5, 2, 4
D = [(), (3,), (5,), (6,), (3,5), (3,5,6)]
S = (1,2,3,4,7)
arcs = list(I.permutations(range(6), 2))
triples = list(I.permutations(range(6), 3))
aidx = {x:i for i,x in enumerate(arcs)}

def parity(p):
    return sum(x > y for i,x in enumerate(p) for y in p[i+1:]) % 2

def det(M):
    M = [list(r) for r in M]
    n, v = len(M), 1
    for i in range(n):
        a = next((j for j in range(i,n) if M[j][i] % P), None)
        if a is None:
            return 0
        if a != i:
            M[a], M[i] = M[i], M[a]
            v = -v
        x = M[i][i] % P
        v = v*x % P
        inv = pow(x,-1,P)
        for j in range(i+1,n):
            c = M[j][i]*inv % P
            for k in range(i+1,n):
                M[j][k] = (M[j][k]-c*M[i][k]) % P
    return v % P

Ygroups = [{}, {}]
for t in triples:
    rem = tuple(x for x in range(6) if x not in t)
    for side in range(2):
        adj = tuple(sorted(aidx[a] for a in I.permutations(rem,2)
                    if parity(a+t+tuple(x for x in rem if x not in a)) == side))
        Ygroups[side].setdefault(adj,[]).append(t)
assert all(len(groups)==40 for groups in Ygroups)
assert all(len(t)==3 and len(x)==3 for groups in Ygroups for t,x in groups.items())

def check_graph(side):
    adj=[set() for _ in range(168)]
    def edge(u,v):
        assert u!=v and v not in adj[u]
        adj[u].add(v); adj[v].add(u)
    for i,d in enumerate(D):
        for e in d:
            u,v=[3*i+j for j in range(3) if e>>j&1]
            edge(u,v)
    for off,ts,roles in [(18,arcs,S[:2]),(48,triples,S[2:])]:
        for i,t in enumerate(ts):
            for b,mask in zip(t,roles):
                for j in range(3):
                    if mask>>j&1: edge(off+i,3*b+j)
    tidx={t:i for i,t in enumerate(triples)}
    for xs,ys in Ygroups[side].items():
        for x in xs:
            for y in ys: edge(18+x,48+tidx[y])
    assert sum(map(len,adj)) == 2*1148
    seen={0}; stack=[0]
    while stack:
        u=stack.pop()
        for v in adj[u]-seen:
            seen.add(v); stack.append(v)
    assert len(seen)==168

check_graph(0); check_graph(1)

# Deterministic min-fill elimination order on the exact factor scopes.
G={i:set() for i in range(30)}
for t in Ygroups[0]:
    for a,b in I.combinations(t,2):
        G[a].add(b); G[b].add(a)
order=[]; width=0
while G:
    v=min(G,key=lambda v:(sum(b not in G[a] for a,b in I.combinations(G[v],2)),len(G[v]),v))
    order.append(v); width=max(width,len(G[v]))
    for a,b in I.combinations(G[v],2):
        G[a].add(b); G[b].add(a)
    for a in G[v]: G[a].remove(v)
    del G[v]

def contract(fs):
    for v in order:
        hit=[(ix,a) for ix,a in fs if v in ix]
        fs=[(ix,a) for ix,a in fs if v not in ix]
        ix=tuple(sorted(set.union(*(set(ix) for ix,a in hit))))
        a=np.ones((2,)*len(ix),dtype=np.int64)
        for j,b in hit:
            a=(a*b.reshape(tuple(2 if i in j else 1 for i in ix))) % P
        a=a.sum(axis=ix.index(v)) % P
        fs.append((tuple(i for i in ix if i!=v),a))
    assert all(not ix for ix,a in fs)
    return prod(int(a) for ix,a in fs) % P

def weights(t,roles,C):
    deg=sum(x.bit_count() for x in roles)
    nr=sum((C[i]&r).bit_count() for i,r in zip(t,roles))
    return DB*pow(B,deg-nr,P)%P, DR*pow(R,nr,P)%P

base=[[prod(R if c&e==e else B if c&e==0 else 1 for e in d)%P for d in D] for c in range(8)]
counts=np.array([i.bit_count() for i in range(8)]).reshape((2,2,2))
total=0; terms=[]; ndet=0
for C in I.combinations(range(8),6):
    delta=det([base[c] for c in C])
    if delta==0:
        continue
    ndet+=1
    xfs=[((i,),np.array(weights(t,S[:2],C),dtype=np.int64)) for i,t in enumerate(arcs)]
    h=[]
    for side in range(2):
        fs=xfs.copy()
        for adj,ts in Ygroups[side].items():
            f=np.ones((2,2,2),dtype=np.int64)
            for t in ts:
                b,r=weights(t,S[2:],C)
                f=f*np.array([b*pow(B,3-j,P)+r*pow(R,j,P) for j in range(4)])[counts] % P
            fs.append((adj,f))
        h.append(contract(fs))
    k=sum(c.bit_count() for c in C)
    val=pow(DR,k,P)*pow(DB,18-k,P)*delta*(h[0]-h[1])%P
    total=(total+val)%P
    if val: terms.append(val)
    print(C,delta,h,val)
assert ndet==12
assert terms==[6,6,7,7,2,6,2,6]
assert total==9
print("PASS", "order=168", "edges=1148", "width",width,"difference mod 11",total)
