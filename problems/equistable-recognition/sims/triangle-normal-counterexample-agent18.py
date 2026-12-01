"""Pure Python exact certificate: a triangle-condition nonnormal graph."""
from itertools import combinations
from functools import lru_cache

N=21
T=[(0,4,20),(9,13,20),(0,7,18),(6,13,17),(7,12,15),
   (3,11,15),(2,11,20),(8,9,15),(10,12,14),
   (1,5,11),(3,6,18),(2,14,18),(1,14,19),(8,16,17),
   (10,16,20),(4,6,12),(1,4,8),(5,7,13)]
ALL=(1<<N)-1
adj=[0]*N
for t in T:
    for u,v in combinations(t,2):
        adj[u]|=1<<v;adj[v]|=1<<u
assert all(adj)
for u,v in combinations(range(N),2):
    if adj[u]>>v&1:
        assert (adj[u]&adj[v]).bit_count()==1
        assert sum(u in t and v in t for t in T)==1
C=[sum(1<<v for v in t) for t in T]

def bits(x):
    while x:
        b=x&-x;x^=b;yield b.bit_length()-1

# Enumerate each independent subset exactly once, in increasing order.
M=[]
def independent(S,P,dom):
    if dom==ALL:M.append(S);return
    while P:
        b=P&-P;P^=b;v=b.bit_length()-1
        independent(S|b,P&~adj[v],dom|b|adj[v])
independent(0,ALL,0)
assert len(set(M))==len(M)
assert all(all(not (adj[v]&s) for v in bits(s)) and
           all((s>>v&1) or (adj[v]&s) for v in range(N)) for s in M)
M.sort()
hits=[sum(1<<i for i,s in enumerate(M) if c&s) for c in C]
byv=[[i for i,c in enumerate(C) if c>>v&1] for v in range(N)]
@lru_cache(None)
def union(A):
    u=0
    for i in bits(A):u|=M[i]
    return u
counts={'visited':0,'pruned':0,'full':0}
@lru_cache(None)
def dfs(U,A):
    counts['visited']+=1
    if union(A)!=ALL:
        counts['pruned']+=1;return False
    if U==ALL:
        counts['full']+=1;return True
    v=min((v for v in range(N) if not U>>v&1),key=lambda v:len(byv[v]))
    return any(dfs(U|C[i],A&hits[i]) for i in byv[v])
assert not dfs(0,(1<<len(M))-1)
print('vertices',N,'edges',sum(x.bit_count() for x in adj)//2,'triangles',len(C),'MIS',len(M),counts)
print('PASS')
