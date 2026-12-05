#!/usr/bin/env python3
"""Independent literal path-rotation diagnostic for the clique successor/predecessor lemma."""
from itertools import combinations
from random import Random

def rot(path, i):
    return path[:i+1] + path[:i:-1]

def rstart(path, i):
    return path[i-1::-1] + path[i:]

def valid(path, edges):
    return len(set(path)) == len(path) and all(frozenset((a,b)) in edges for a,b in zip(path,path[1:]))

def check(path, selected, edges):
    t=path[-1]; w=path[0]; L=len(path)-1
    assert t in selected and w not in selected and valid(path,edges)
    piv=[i for i in range(1,L) if path[i] in selected]
    counts=[0,0,0,0]
    def adjacent(a,b): return frozenset((a,b)) in edges
    for i,j in combinations(piv,2):
        if adjacent(path[i+1],path[j+1]):
            q=rot(path,i)
            r=rot(q,q.index(path[j+1]))
            assert r[0]==w and r[-1]==path[j] and valid(r,edges) and set(r)==set(path)
            counts[0]+=1
    for i in piv:
        q=rot(path,i)
        for j in piv:
            if j<=i and adjacent(path[i+1],path[j-1]):
                r=rot(q,q.index(path[j-1]))
                assert r[0]==w and r[-1]==path[j] and valid(r,edges) and set(r)==set(path)
                counts[1]+=1
    for k in range(2,L+1):
        x,y=path[k-1:k+1]
        if x in selected or not adjacent(w,y): continue
        q=rstart(path,k)
        assert q[0]==x and q[-1]==t and valid(q,edges)
        old=[i for i in piv if i<k-1]
        for i,j in combinations(old,2):
            if adjacent(path[i-1],path[j-1]):
                qi=q.index(path[j]); r=rot(q,qi); z=rot(r,r.index(path[i-1]))
                assert z[0]==x and z[-1]==path[i] and valid(z,edges) and set(z)==set(path)
                counts[2]+=1
        if y in selected and y!=t:
            for i in piv:
                if i>=k and adjacent(path[i+1],w):
                    qi=q.index(path[i]); r=rot(q,qi); z=rot(r,r.index(w))
                    assert z[0]==x and z[-1]==y and valid(z,edges) and set(z)==set(path)
                    counts[3]+=1
    return counts

def run():
    rng=Random(17051205); total=[0]*4; trials=0
    for n in (3,4,5):
        p=tuple(range(n))
        for k in range(2,n):
            for c in combinations(range(1,n-1),k-1):
                S=set(c)|{n-1}
                base={frozenset(e) for e in zip(p,p[1:])}|{frozenset(e) for e in combinations(S,2)}
                optional=[frozenset(e) for e in combinations(p,2) if frozenset(e) not in base]
                for mask in range(1<<len(optional)):
                    E=base|{e for i,e in enumerate(optional) if mask>>i&1}
                    total=[a+b for a,b in zip(total,check(p,S,E))];trials+=1
    for _ in range(30000):
        n=rng.randrange(6,23); p=list(range(n)); rng.shuffle(p)
        p=tuple(p[:rng.randrange(4,n+1)])
        k=rng.randrange(2,min(6,len(p)-1)+1)
        S=set(rng.sample(p[1:-1],k-1))|{p[-1]}
        S|=set(rng.sample([v for v in range(n) if v not in p],rng.randrange(min(3,n-len(p))+1)))
        E={frozenset(e) for e in zip(p,p[1:])}|{frozenset(e) for e in combinations(S,2)}
        density=rng.random()
        E|={frozenset(e) for e in combinations(range(n),2) if rng.random()<density}
        total=[a+b for a,b in zip(total,check(p,S,E))];trials+=1
    print('PASS',trials,'paths; verified rotation witnesses',total)
if __name__=='__main__': run()
