"""Independent checks of local-order representation for injective MaxMinTaRDiS.
Run Python 3; no dependencies. Enumerate small graphs, orderings, and seed sets.
"""
from itertools import combinations, permutations, product
from random import Random

def closure(adj, starts):
    seen=set(starts); todo=list(seen)
    while todo:
        for v in adj[todo.pop()]:
            if v not in seen: seen.add(v); todo.append(v)
    return seen

def static_min(n, reach):
    full=(1<<n)-1
    costs={0:0}
    for r in reach:
        for s,c in list(costs.items()):
            t=s|r
            costs[t]=min(costs.get(t,n+1),c+1)
    return costs[full]

def chronological(n, E, order):
    # Source masks propagated simultaneously in each single-edge snapshot.
    source=[1<<i for i in range(n)]
    for e in order:
        u,v=E[e]; source[u]=source[v]=source[u]|source[v]
    return tuple(sum(1<<v for v in range(n) if source[v]&(1<<s)) for s in range(n))

def local_reach(n,E,orders):
    m=len(E); C=[set() for _ in E]; indeg=[0]*m
    for order in orders:
        for a,b in zip(order,order[1:]):
            if b not in C[a]: C[a].add(b); indeg[b]+=1
    ready=[e for e in range(m) if indeg[e]==0]; order=[]
    while ready:
        a=ready.pop(); order.append(a)
        for b in C[a]:
            indeg[b]-=1
            if indeg[b]==0: ready.append(b)
    if len(order)!=m: return None
    V=[(v,i) for v in range(n) for i in range(len(orders[v])+1)]
    D={u:set() for u in V}
    for v in range(n):
        for i in range(len(orders[v])): D[v,i].add((v,i+1))
    for e,(u,v) in enumerate(E):
        i=orders[u].index(e)+1; j=orders[v].index(e)+1
        D[u,i-1].add((v,j)); D[v,j-1].add((u,i))
    reach=tuple(sum(1<<v for v in range(n) if (v,len(orders[v])) in closure(D,[(s,0)])) for s in range(n))
    assert reach==chronological(n,E,order), (E,orders,order)
    return reach

def check(n,E):
    inc=[[i for i,e in enumerate(E) if v in e] for v in range(n)]
    a={chronological(n,E,order) for order in permutations(range(len(E)))}
    b=set(); nc=0; yes=0
    for orders in product(*(permutations(x) for x in inc)):
        nc+=1; r=local_reach(n,E,orders)
        if r is not None: yes+=1; b.add(r)
    assert a==b,(n,E,a-b,b-a)
    return len(a),nc,yes,max(static_min(n,r) for r in b)

def main():
    rng=Random(3201683); total=[0]*4; cases=0
    def run(n,E):
        nonlocal cases
        vals=check(n,E); cases+=1
        for i in range(4): total[i]+=vals[i]
    for n in range(1,5):
        E=list(combinations(range(n),2))
        for mask in range(1<<len(E)):
            run(n,[e for i,e in enumerate(E) if mask>>i&1])
    for n in (5,6,7):
        E=list(combinations(range(n),2))
        for _ in range(15):
            run(n,rng.sample(E,rng.randint(n-1,min(7,len(E)))))
    print('PASS graphs=%d distinct_reach_families_sum=%d local_orders=%d consistent=%d optimum_sum=%d'%(cases,*total))
if __name__=='__main__': main()
