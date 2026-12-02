#!/usr/bin/env python3
"""Exact independent certificate for the 11-vertex DP color counterexample."""
from collections import Counter
from itertools import combinations
from math import comb

N=11
ALL=(1<<N)-1
E=[(0,3),(0,4),(0,5),(0,6),(0,7),(0,10),(1,3),(1,4),(1,6),(1,7),(1,8),(1,9),(2,3),(2,5),(2,7),(2,8),(2,9),(2,10),(3,5),(3,6),(3,8),(4,5),(4,8),(4,9),(4,10),(5,9),(6,7),(7,9),(7,10),(8,10)]
TREE=[(0,6),(0,7),(0,10),(1,6),(2,5),(2,8),(3,5),(3,6),(4,10),(5,9)]
T0=(2,10)
ROWS=[((0,3),0,(0,3,6)),((0,4),0,(0,4,10)),((1,3),0,(1,3,6)),((2,3),0,(2,3,5)),((2,9),0,(2,5,9)),((6,7),0,(0,6,7)),((7,10),0,(0,7,10)),((8,10),1,(2,8,10)),((0,5),0,(0,3,5)),((1,7),0,(1,6,7)),((3,8),0,(2,3,8)),((2,7),1,(2,7,10)),((4,8),-1,(4,8,10)),((1,8),0,(1,3,8)),((4,5),0,(0,4,5)),((7,9),-1,(2,7,9)),((4,9),0,(4,5,9)),((1,4),1,(1,4,8)),((1,9),-1,(1,7,9))]
def tes(t):
    i,j,k=t
    return [(i,j),(j,k),(i,k)]
tri=[t for t in combinations(range(N),3) if all(e in E for e in tes(t))]
x={e:0 for e in TREE}; x[T0]=1
err={e:Counter() for e in x}
for e,a,t in ROWS:
    assert e not in x and t in tri
    ee=tes(t); cc=[1,1,-1]; k=ee.index(e)
    assert all(v in x for v in ee if v!=e)
    assert a==-cc[k]*sum(c*x[v] for c,v in zip(cc,ee) if v!=e)
    x[e]=a; err[e]=Counter({t:1})
    for v in ee:
        if v!=e: err[e].update(err[v])
assert set(x)==set(E)
assert set(tri)=={t for e,a,t in ROWS}|{(1,4,9)}
last=Counter({(1,4,9):1})
for v in tes((1,4,9)): last.update(err[v])
assert last==Counter({t:1 for t in tri})
assert x[1,4]+x[4,9]-x[1,9]==2
w={e:{t:err[e][t]+abs(x[e]) for t in tri} for e in E}
assert [sum(w[e][t] for e in E) for t in tri]==[10,11,9,10,10,11,10,9,8,7,9,8,11,10,10,9,10,10,8,9]
sign={e:a%2 for e,a in x.items()}
assert all(sum(sign[e] for e in tes(t))%2==0 for t in tri)
assert sum(sign[tuple(sorted(e))] for e in [(0,3),(3,1),(1,4),(4,0)])%2==1
def cycles(k):
    g={v:{} for v in range(N)}
    for (a,b),s in sign.items():g[a][b]=g[b][a]=s
    counts=[0,0]
    for v in g:
        def dfs(path,s):
            u=path[-1]
            if len(path)==k:
                if v in g[u] and path[1]<u:counts[s^g[u][v]]+=1
                return
            for z,t in g[u].items():
                if z>v and z not in path:dfs(path+[z],s^t)
        dfs([v],0)
    return counts
assert cycles(3)==[20,0] and cycles(4)==[31,26]
def subs(mask):
    s=mask
    while True:
        yield s
        if not s:return
        s=(s-1)&mask
def connected_counts(edges):
    m=[sum((u>>a)&(u>>b)&1 for a,b in edges) for u in range(ALL+1)]
    C=[0]*(ALL+1)
    for u in range(1,ALL+1):
        bit=u&-u
        C[u]=1<<m[u]
        for s in subs(u^bit):
            v=s|bit
            if v!=u:C[u]-=C[v]*(1<<m[u^v])
    return C
def rank_counts(edges):
    C=connected_counts(edges)
    R=[None]*(ALL+1);R[0]=[1]
    for u in range(1,ALL+1):
        p=[0]*(u.bit_count()+1)
        bit=u&-u
        for s in subs(u^bit):
            v=s|bit
            for j,c in enumerate(R[u^v]):p[j+1]+=C[v]*c
        R[u]=p
    return [R[ALL][N-r] for r in range(N)]
rank=rank_counts(E)
assert rank==[1,30,455,4667,36815,243468,1450697,8239567,45599332,230696864,787469928]
assert sum(rank)==2**len(E)
A={}
for e in E:
    z=rank_counts([v for v in E if v!=e])
    A[e]=[a-b for a,b in zip(rank,z)]
    A[e][3]-=comb(29,2)-sum(set(e)<=set(t) for t in tri)
W={r:max(sum(w[e][t]*A[e][r] for e in E) for t in tri) for r in range(3,N)}
assert list(W.values())==[934,58344,503114,3813139,27164114,186096526,1140934670,4553109514]
assert sum(W[r]*1000**(10-r) for r in W)==992850954490356013779514<1000**8

def connected_signed(edges):
    """Signed sum over connected spanning subsets for every vertex mask."""
    neigh=[0]*N
    for a,b in edges:neigh[a]|=1<<b;neigh[b]|=1<<a
    ind=[True]*(ALL+1); A=[0]*(ALL+1)
    for u in range(1,ALL+1):
        bit=u&-u; a=bit.bit_length()-1; rem=u^bit
        ind[u]=ind[rem] and not(neigh[a]&rem)
        v=int(ind[u])
        for s in subs(rem):
            w=s|bit
            if w!=u and ind[u^w]:v-=A[w]
        A[u]=v
    return A
A=connected_signed(E)
B=[0]*(ALL+1)
for z in range(0,ALL+1,2):
    compatible=[(a,b) for (a,b),s in sign.items() if ((z>>a)^(z>>b))&1==s]
    vals=connected_signed(compatible)
    for u,v in enumerate(vals):B[u]+=v
for u in range(1,ALL+1):
    B[u],rem=divmod(B[u],1<<(N-u.bit_count()))
    assert not rem
P=[None]*(ALL+1);P[0]={(0,0):1}
for u in range(1,ALL+1):
    bit=u&-u;p=Counter()
    for s in subs(u^bit):
        v=s|bit
        for (i,j),c in P[u^v].items():
            p[i+1,j]+=c*B[v]
            p[i,j+1]+=c*(A[v]-B[v])
    P[u]={k:v for k,v in p.items() if v}
Q=[0,222504,-576704,681382,-487766,235965,-80961,19981,-3499,415,-30,1]
D=[-136704,282136,-247270,119921,-34932,6141,-606,26]
expected={(i,0):v for i,v in enumerate(Q) if v}
expected.update({(i,1):v for i,v in enumerate(D) if v})
assert P[ALL]==expected
assert [sum(D[j]*comb(j,i)*4**(j-i) for j in range(i,len(D))) for i in range(len(D))]==[64,280,614,849,688,333,122,26]
print("PASS: triangle presentation; H<=11D; 26 unbalanced squares; exact rank certificate q>=1000; exact Q+fB.")
