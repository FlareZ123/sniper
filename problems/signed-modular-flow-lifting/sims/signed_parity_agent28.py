#!/usr/bin/env python3
"""Independent exact checks for the signed-flow torsion imbalance theorem."""
from collections import Counter
from itertools import combinations, product


def info(n, edges):
    adj = [[] for _ in range(n)]
    for i, j, s in edges:
        adj[i].append((j, s))
        adj[j].append((i, s))
    p = [0]*n
    c = u = 0
    for i in range(n):
        if p[i]: continue
        c += 1
        p[i] = 1
        todo = [i]
        bad = False
        while todo:
            v = todo.pop()
            for w,s in adj[v]:
                if p[w]: bad |= p[w] != p[v]*s
                else:
                    p[w] = p[v]*s
                    todo.append(w)
        u += bad
    return c, u


def subgraphs(edges):
    for mask in range(1 << len(edges)):
        yield [e for j,e in enumerate(edges) if mask>>j&1]


def polynomial(n, edges):
    m = len(edges)
    d = Counter()
    for h in subgraphs(edges):
        c,u = info(n,h)
        if not u: d[len(h)-n+c] += (-1)**(m-len(h))
    return {i:a for i,a in d.items() if a}


def check_degree(n, edges):
    m = len(edges)
    if info(n,edges)[0] != 1: return False
    r = m-n+1
    d = polynomial(n,edges)
    bridge = any(info(n,edges[:i]+edges[i+1:])[0] > 1 for i in range(m))
    if bridge: assert not d, (n,edges,d)
    else:
        ell = min(sum(s != p[i]*p[j] for i,j,s in edges)
                  for p in product((-1,1),repeat=n))
        assert max(d)==r-ell, (n,edges,d,ell)
        assert all((-1)**(r-j)*a > 0 for j,a in d.items()), (n,edges,d)
    return True


def check_counts(n, edges,k):
    assert info(n,edges)[0]==1 and k%2==0
    m=len(edges)
    count=Counter()
    for f in product(range(1,k),repeat=m):
        b=[0]*n
        s=0
        for (i,j,sgn),x in zip(edges,f):
            b[i]+=x; b[j]-=sgn*x
            if sgn==-1: s+=x
        if all(x%k==0 for x in b): count[s%k]+=1
    d=polynomial(n,edges)
    pstar=0
    for h in subgraphs(edges):
        c,u=info(n,h)
        if u: pstar+=(-1)**(m-len(h))*2**(u-1)*k**(len(h)-n+c-u)
    assert set(count)<= {0,k//2}
    assert count[k//2]==pstar
    assert count[0]-count[k//2]==sum(a*k**j for j,a in d.items())
    return tuple(count[t] for t in (0,k//2))


def main():
    tested=0
    for n in range(1,5):
        pairs=list(combinations(range(n),2))
        for sig in product((-1,0,1),repeat=len(pairs)):
            edges=[(i,j,s) for (i,j),s in zip(pairs,sig) if s]
            tested+=check_degree(n,edges)
    print('degree/sign/bridge:',tested,'connected signed simple graphs, n<=4')
    cases={
        'K4 all negative':(4,[(i,j,-1) for i,j in combinations(range(4),2)]),
        'negative triangle':(3,[(0,1,1),(1,2,1),(0,2,-1)]),
        'bowtie':(5,[(0,1,1),(1,2,1),(0,2,-1),(0,3,1),(3,4,1),(0,4,-1)]),
        'two loops + bridge':(2,[(0,0,-1),(0,1,1),(1,1,-1)]),
        'two negative parallel edges':(2,[(0,1,-1),(0,1,-1)]),
        'positive and negative loops':(1,[(0,0,1),(0,0,-1),(0,0,-1)]),
    }
    for name,(n,e) in cases.items():
        assert check_degree(n,e)
        print(name, polynomial(n,e), [(k,check_counts(n,e,k)) for k in (2,4,6)])
    print('PASS')


if __name__=='__main__': main()
