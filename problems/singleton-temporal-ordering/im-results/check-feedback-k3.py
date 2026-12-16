#!/usr/bin/env python3
"""Horn timing algorithm and independent exhaustive regression on small digraphs."""
from collections import defaultdict, deque
from itertools import permutations
from random import Random

def topo(n,edges):
    out=[[] for _ in range(n)]; deg=[0]*n
    for a,b in edges:out[a].append(b);deg[b]+=1
    q=deque(i for i,d in enumerate(deg) if d==0); ans=[]
    while q:
        a=q.popleft();ans.append(a)
        for b in out[a]:
            deg[b]-=1
            if deg[b]==0:q.append(b)
    return {a:i for i,a in enumerate(ans)} if len(ans)==n else None

def horn(nvar,clauses):
    # Each clause is (required true antecedent set, optional positive head).
    # Iterative scan is intentionally simple; incidence-count implementation
    # gives linear runtime in the formula size.
    true=set()
    while True:
        change=False
        for ant,pos in clauses:
            if ant<=true:
                if pos is None:return None
                if pos not in true:true.add(pos);change=True
        if not change:return true

def solve(n,edges,k=3,f=None):
    edges=list(edges)
    if n==0:return []
    out=[[] for _ in range(n)]
    for i,(a,b) in enumerate(edges):out[a].append(i)
    if any(len(x)>=k for x in out):return None
    t=topo(n,edges)
    if t is not None:return sorted(edges,key=lambda e:-t[e[0]])
    if f is None:
        f=next((i for i in range(len(edges)) if topo(n,[e for j,e in enumerate(edges) if i!=j]) is not None),None)
        if f is None:raise ValueError('outside feedback-one promise')
    t=topo(n,[e for i,e in enumerate(edges) if i!=f]);assert t is not None
    # For each source and endpoint, collect timing conditions for all
    # walks of length 2 or 3 that can increase in normalized block order.
    clauses=set()
    for u in range(n):
        baseline={u}|{edges[i][1] for i in out[u]}
        slack=k-len(baseline)
        witness=defaultdict(set)
        def visit(v,seq):
            if len(seq)>=2 and v not in baseline:
                if f in seq:
                    j=seq.index(f)
                    if j<=1 and len(seq)-j-1<=1:
                        early=seq[0] if j==1 else None
                        late=seq[-1] if j+1<len(seq) else None
                        if early!=late:witness[v].add((early,late))
                elif len(seq)==2:
                    witness[v].add(tuple(seq))
            if len(seq)==3:return
            for i in out[v]:
                if i not in seq:visit(edges[i][1],seq+[i])
        visit(u,[])
        def emit(ws):
            p={a for a,b in ws if a is not None}; ant=frozenset(b for a,b in ws if b is not None)
            if p&ant:return # inconsistent conjunction, clause tautology
            assert len(p)<=1
            clauses.add((ant,next(iter(p)) if p else None))
        if slack==0:
            for ls in witness.values():
                for w in ls:emit([w])
        elif slack==1:
            keys=list(witness)
            for i,a in enumerate(keys):
                for b in keys[i+1:]:
                    for p in witness[a]:
                        for q in witness[b]:emit([p,q])
        else:assert not out[u]
    late=horn(len(edges),clauses)
    if late is None:return None
    early=sorted((edges[i] for i in range(len(edges)) if i!=f and i not in late),key=lambda e:-t[e[0]])
    end=sorted((edges[i] for i in late),key=lambda e:-t[e[0]])
    return early+[edges[f]]+end

def reach(n,order):
    # Separate direct chronological scan for each source.
    ans=[]
    for u in range(n):
        seen={u}
        for a,b in order:
            if a in seen:seen.add(b)
        ans.append(len(seen))
    return max(ans,default=0)

def brute(n,edges,k):
    return any(reach(n,p)<=k for p in permutations(edges))

def main():
    tested=counts=0; yes=0; rng=Random(4503)
    # Every simple loopless digraph through n=4 with outdegree <=2 and
    # feedback arc number <=1, including antiparallel arcs.
    for n in range(1,5):
        avail=[(a,b) for a in range(n) for b in range(n) if a!=b]
        for mask in range(1<<len(avail)):
            edges=[e for i,e in enumerate(avail) if mask>>i&1]
            if any(sum(a==u for a,b in edges)>2 for u in range(n)):continue
            if topo(n,edges) is None and not any(topo(n,edges[:i]+edges[i+1:]) is not None for i in range(len(edges))):continue
            for k in (1,2,3):
                got=solve(n,edges,k); want=brute(n,edges,k) if all(sum(a==u for a,b in edges)<k for u in range(n)) else False
                assert (got is not None)==want,(n,edges,k,got,want)
                if got is not None:assert sorted(got)==sorted(edges) and reach(n,got)<=k;yes+=1
                counts+=1
            tested+=1
    # Larger random DAG plus one arc, compare to all 2^(m-1) normalized
    # block colorings rather than an exhaustive factorial order search.
    extra=0
    for _ in range(500):
        n=rng.randrange(5,11); es=[]
        for a in range(n-1):
            bs=list(range(a+1,n));rng.shuffle(bs)
            es.extend((a,b) for b in bs[:rng.randrange(min(2,len(bs))+1)])
        f=(n-1,0);es.append(f)
        t=topo(n,es[:-1]);assert t is not None
        got=solve(n,es,3,len(es)-1)
        want=False
        for mask in range(1<<(len(es)-1)):
            early=sorted((e for i,e in enumerate(es[:-1]) if not mask>>i&1),key=lambda e:-t[e[0]])
            late=sorted((e for i,e in enumerate(es[:-1]) if mask>>i&1),key=lambda e:-t[e[0]])
            if reach(n,early+[f]+late)<=3:want=True;break
        assert (got is not None)==want
        if got is not None:assert reach(n,got)<=3 and sorted(got)==sorted(es)
        extra+=1
    print(f'PASS small digraphs={tested}; exact decisions={counts}; yes={yes}; random block comparisons={extra}')
if __name__=='__main__':main()
