from collections import Counter
n=14
E=[(0,1),(0,2),(3,4),(3,5),(6,7),(6,8),(6,9),(10,11),(10,12),(10,13),(1,4),(2,7),(2,11),(5,8),(5,12),(9,13)]
nb=[set() for _ in range(n)]
for u,v in E:
    nb[u].add(v); nb[v].add(u)
def iso(S):
    cov=S|set().union(*(nb[v] for v in S))
    return all(u in cov or v in cov for u,v in E)
def independent(S): return all(not(u in S and v in S) for u,v in E)
counts=Counter(); icounts=Counter()
for mask in range(1<<n):
    S={v for v in range(n) if mask>>v&1}
    if iso(S) and all(not iso(S-{v}) for v in S):
        counts[len(S)]+=1
        if independent(S): icounts[len(S)]+=1
cycles=Counter()
for root in range(n):
    def dfs(P):
        for v in nb[P[-1]]:
            if v==root and len(P)>2 and P[1]<P[-1]:
                cycles[len(P)]+=1
            elif v>root and v not in P:
                dfs(P+[v])
    dfs([root])
seen={0}
while (new:=seen|set().union(*(nb[v] for v in seen)))!=seen: seen=new
assert len(seen)==14
assert min(map(len,nb))==2
assert counts==Counter({4:109})
assert icounts==Counter({4:73})
assert cycles==Counter({7:2,8:1,9:2,12:2})
print('degrees',list(map(len,nb)))
print('all minimal isolators',counts)
print('independent minimal isolators',icounts)
print('cycles',cycles)
