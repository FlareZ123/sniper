#!/usr/bin/env python3
"""Independent exact regression for symmetric subcubic stopping matrix.
Run: python sparse_zf_agent41.py. Uses only Python standard library.
Exhausts all minimum-size column sets for connected unlabeled H of order 2..4.
This supports, but is not a substitute for, the all-order proof.
"""
from collections import deque
from itertools import combinations, permutations


def matrix(n, edges):
    neighbors = [set() for _ in range(n)]
    for v, u in edges:
        neighbors[v].add(u); neighbors[u].add(v)
    neighbors = [sorted(a) for a in neighbors]
    nodes = []; links = []
    for v in range(n):
        for k in 'abc':
            h = (v,k,'h'); nodes.append(h)
            if k == 'c': continue
            prev = h
            for u in neighbors[v]:
                s,t,p,z = [(v,k,c,u) for c in 'stpz']
                nodes.extend((s,t,p,z))
                links.extend(((prev,p),(p,s),(s,z),(z,t)))
                prev = s
        a,b,c = [(v,k,'h') for k in 'abc']
        links.extend(((a,a),(a,c),(b,c)))
    for v,u in edges:
        for k in 'ab':
            for l in 'ab': links.append(((v,k,'t',u),(u,l,'t',v)))
    idx = {x:i for i,x in enumerate(nodes)}
    adj = [set() for _ in nodes]
    for v,u in links:
        i,j = idx[v],idx[u]; adj[i].add(j); adj[j].add(i)
    adj = [tuple(sorted(a)) for a in adj]
    assert all(2 <= len(a) <= 3 for a in adj)
    assert len(nodes) == 3*n+16*len(edges)
    # Primal and transpose use same map.
    project = [v if (k in 'ab' and c in 'hst') or (k=='a' and c in 'pz') else -1
               for v,k,c,*_ in nodes]
    canonical = [idx[(v,'a','h')] for v in range(n)]
    edge_stops = []; alternate_stops = []
    for v,u in edges:
        w = {i for i,(a,k,c,*_) in enumerate(nodes) if a in (v,u) and k in 'ab' and c in 'hst'}
        for a,b in [(v,u),(u,v)]:
            for j in neighbors[a]:
                w.add(idx[(a,'a','p',j)])
                if j==b:
                    w.add(idx[(a,'a','z',j)]); break
        assert all(len(set(row)&w)!=1 for row in adj)
        assert {project[i] for i in w} == {v,u}
        edge_stops.append(w)
        z = {i for i,(a,k,c,*_) in enumerate(nodes) if a in (v,u) and k in 'ab' and c in 'hst'}
        for a,b in [(v,u),(u,v)]:
            z.add(idx[(a,'c','h')])
            for j in neighbors[a]:
                z.add(idx[(a,'b','p',j)])
                if j==b:
                    z.add(idx[(a,'b','z',j)]); break
        assert all(len(set(row)&z)!=1 for row in adj)
        alternate_stops.append(z)
    return nodes,adj,project,canonical,edge_stops,alternate_stops


def peel(adj, seed):
    # A matrix seed hits every stop iff this lazy row-singleton peel succeeds.
    N=len(adj); white=[True]*N
    count=[len(a) for a in adj]
    for v in seed:
        white[v]=False
        for i in adj[v]: count[i]-=1
    q=deque(i for i,c in enumerate(count) if c==1)
    left=N-len(seed)
    while q:
        r=q.popleft()
        if count[r]!=1: continue
        v=next(v for v in adj[r] if white[v])
        white[v]=False; left-=1
        for i in adj[v]:
            count[i]-=1
            if count[i]==1: q.append(i)
    return left==0


def ordinary(adj, mode):
    N=len(adj); out=[set() for _ in range((2 if mode=='direct' else 3)*N)]
    def link(i,j):
        assert i!=j
        out[i].add(j); out[j].add(i)
    if mode=='direct':
        for i,row in enumerate(adj):
            for j in row:
                if j==i: link(2*i,2*i+1)
                elif j>i:
                    for a in (0,1):
                        for b in (0,1): link(2*i+a,2*j+b)
    else:
        for i,row in enumerate(adj):
            for j in row:
                for a in (0,1): link(2*i+a,2*N+j)
    assert max(map(len,out))<=6
    return [tuple(x) for x in out]


def closure(adj, seed):
    blue=set(seed); N=len(adj)
    white_count=[sum(v not in blue for v in a) for a in adj]
    q=deque(i for i in blue if white_count[i]==1)
    while q:
        u=q.popleft()
        if white_count[u]!=1: continue
        v=next(v for v in adj[u] if v not in blue)
        blue.add(v)
        if white_count[v]==1: q.append(v)
        for w in adj[v]:
            white_count[w]-=1
            if white_count[w]==1 and w in blue: q.append(w)
    return len(blue)==N


def connected(adj, deleted=None):
    todo=set(range(len(adj))) - ({deleted} if deleted is not None else set())
    if not todo: return True
    q=[todo.pop()]
    for v in q:
        for u in adj[v]:
            if u in todo: todo.remove(u); q.append(u)
    return not todo


def unlabeled(n):
    pairs=list(combinations(range(n),2)); index={e:i for i,e in enumerate(pairs)}
    covered=set()
    for mask in range(1<<len(pairs)):
        if mask in covered: continue
        es=[e for i,e in enumerate(pairs) if mask>>i&1]
        adj=[set() for _ in range(n)]
        for u,v in es: adj[u].add(v); adj[v].add(u)
        for p in permutations(range(n)):
            covered.add(sum(1<<index[tuple(sorted((p[u],p[v])))] for u,v in es))
        if connected(adj): yield es


def check(n,edges):
    nodes,adj,proj,can,stops,alt=matrix(n,edges); N=len(adj)
    covers=[]
    for t in range(n+1):
        covers=[frozenset(c) for c in combinations(range(n),t)
                if all(u in c or v in c for u,v in edges)]
        if covers: break
    c0=covers[0]; fixed=tuple(can[v] for v in c0)
    d=ordinary(adj,'direct'); b=ordinary(adj,'bipartite')
    quotient=[tuple(j for j in a if j!=i) for i,a in enumerate(adj)]
    incidence=[[] for _ in range(2*N)]
    for i,a in enumerate(adj):
        for j in a: incidence[i].append(N+j); incidence[N+j].append(i)
    assert all(connected(quotient,v) for v in range(N))
    assert all(connected(incidence,v) for v in range(2*N))
    base=set(range(0,2*N,2))
    canon_count=0; examined=0; good=0; noncanon=0; auxseed=0
    for s in combinations(range(N),t):
        examined+=1
        if not all(any(v in W for v in s) for W in stops): continue
        # All other seeds fail because they miss an explicit stop.
        C=frozenset(proj[i] for i in s)
        assert -1 not in C and len(C)==t and C in covers
        predicted=(all(nodes[i][1] in 'ab' and nodes[i][2] in 'hst' for i in s))
        actual=peel(adj,s)
        assert predicted==actual
        assert predicted==all(any(v in W for v in s) for W in alt)
        if not actual: continue
        good+=1
        assert closure(d,base|{2*i+1 for i in s})
        assert closure(b,base|{2*i+1 for i in s}|{2*N+i for i in fixed})
        assert closure(b,base|{2*i+1 for i in fixed}|{2*N+i for i in s})
        current=set(s)
        if current!={can[v] for v in C}: noncanon+=1
        if any(nodes[i][2] in 'pz' for i in s): auxseed+=1
        for i in s:
            j=can[proj[i]]
            if i==j: continue
            assert j not in current
            current.remove(i); current.add(j)
            assert peel(adj,current)
            canon_count+=1
        assert current=={can[v] for v in C}
    for C in covers:
        assert peel(adj,[can[v] for v in C])
    from math import prod
    deg=[sum(v in e for e in edges) for v in range(n)]
    assert good==sum(prod(2*(1+2*deg[v]) for v in C) for C in covers)
    return examined,good,noncanon,auxseed,canon_count


def main():
    total=[0]*5
    for n in range(2,5):
        for e in unlabeled(n):
            r=check(n,e)
            print(n,len(e),r,flush=True)
            total=[a+b for a,b in zip(total,r)]
    print('TOTAL examined, successful, noncanonical, auxiliary-bearing, canonicalizing moves:',total)


if __name__=='__main__': main()
