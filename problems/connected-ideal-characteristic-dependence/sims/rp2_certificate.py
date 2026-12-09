"""Exact combinatorial construction and checks for a flag-no-square RP2."""
from itertools import combinations
from collections import defaultdict, deque, Counter

def pair(a,b):
    return tuple(sorted((a,b)))

def graph():
    a=lambda i:2+i%5
    b=lambda i:7+i%5
    edge=set()
    for i in range(5):
        edge.update([pair(0,a(i)),pair(1,b(i)),pair(a(i),a(i+1)),pair(b(i),b(i+1)),pair(a(i),b(i)),pair(a(i),b(i+1))])
    base_tri=[T for T in combinations(range(12),3) if all(e in edge for e in combinations(T,2))]
    assert len(edge)==30 and len(base_tri)==20
    old=[(v,) for v in range(12)]
    sub=set()
    for u,v in edge:
        sub.update([pair((u,),(u,v)),pair((v,),(u,v))])
    for T in base_tri:
        sub.update(pair(e,f) for e,f in combinations(list(combinations(T,2)),2))
    def opp(v):
        if v<2: return 1-v
        if v<7: return b(v-2+3)
        return a(v-7-3)
    def rep(s): return min(s,tuple(sorted(opp(v) for v in s)))
    vs=sorted(set(rep(s) for s in old+sorted(edge)))
    assert len(vs)==21
    ix={s:i for i,s in enumerate(vs)}
    E={pair(ix[rep(e)],ix[rep(f)]) for e,f in sub}
    assert all(u!=v for u,v in E)
    N=[set() for v in vs]
    for u,v in E: N[u].add(v); N[v].add(u)
    return N,vs

def connected(N,V):
    V=set(V)
    if not V:return True
    seen={min(V)}; q=deque(seen)
    while q:
        for w in N[q.popleft()]&V-seen:
            seen.add(w);q.append(w)
    return seen==V

def main():
    N,vs=graph();n=len(N)
    E=[(a,b) for a,b in combinations(range(n),2) if b in N[a]]
    T=[(a,b,c) for a,b,c in combinations(range(n),3) if b in N[a] and c in N[a]&N[b]]
    assert connected(N,range(n))
    # Induced squares have nonadjacent opposite vertices with nonadjacent common neighbors.
    for a,b in combinations(range(n),2):
        if b not in N[a]: assert all(y in N[x] for x,y in combinations(N[a]&N[b],2))
    # Every link is a single cycle of length >=5. In particular no tetrahedra.
    for v in range(n):
        assert len(N[v])>=5 and connected(N,N[v])
        assert all(len(N[v]&N[w])==2 for w in N[v])
    # Closed surface; check signed propagation in the triangle dual graph.
    B=defaultdict(list)
    for i,t in enumerate(T):
        for j in range(3): B[t[:j]+t[j+1:]].append((i,(-1)**j))
    assert set(B)==set(E) and all(len(z)==2 for z in B.values())
    D=[[] for _ in T]
    for (i,s),(j,t) in B.values(): D[i].append((j,-s*t));D[j].append((i,-s*t))
    signs={0:1};q=deque([0]);contr=[]
    while q:
        i=q.popleft()
        for j,s in D[i]:
            x=s*signs[i]
            if j in signs:
                if signs[j]!=x:contr.append((i,j))
            else: signs[j]=x;q.append(j)
    assert len(signs)==len(T) and contr
    # Thus rank boundary_2 over any characteristic !=2 is |T|, while over F2 it is |T|-1.
    assert (n,len(E),len(T))==(21,60,40)
    print('PASS:',(n,len(E),len(T)),'degrees',Counter(map(len,N)),'orientation contradictions',len(contr))
    for i,(s,adj) in enumerate(zip(vs,N)): print(i,s,sorted(adj))
if __name__=='__main__':main()
