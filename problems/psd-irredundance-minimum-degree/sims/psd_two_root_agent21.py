"""Diagnostic for two-source ball descent and rank-oracle circuit pivot.
Synthetic graph/matroid checks, not a PSD realizability census.
"""
from collections import deque
from random import Random
from itertools import combinations

def rank(xs, vectors):
    p = {}
    for i in xs:
        v = vectors[i]
        while v:
            h = v.bit_length()-1
            if h in p: v ^= p[h]
            else: p[h] = v; break
    return len(p)

def graph_path(E, B, x, y, R):
    B = set(B); adj = {v: set() for v in E}
    for z in E-B:
        for b in B:
            if R((B-{b})|{z}) == len(B):
                adj[z].add(b); adj[b].add(z)
    q = deque([x]); prev = {x:None}
    while q:
        a = q.popleft()
        for b in adj[a]:
            if b not in prev: prev[b] = a; q.append(b)
    if y not in prev: return None
    path = [y]
    while path[-1] != x: path.append(prev[path[-1]])
    return path[::-1]

def common_circuit(E,x,y,R):
    E=set(E); B={x}
    for e in sorted(E-{x,y}):
        if R(B|{e})>len(B): B.add(e)
    assert len(B)==R(E), 'y must not be a coloop and x must be a nonloop'
    pivots=0
    while True:
        path=graph_path(E,B,x,y,R)
        if path is None: return None,pivots
        if len(path)==2:
            return {y}|{b for b in B if R((B-{b})|{y})==len(B)},pivots
        z,b=path[1:3]; B.remove(b); B.add(z); pivots+=1
        new=graph_path(E,B,x,y,R)
        assert new and len(new)<=len(path)-2

def balls(adj,A,X,d):
    cur=set(X); out=[]
    for _ in range(d):
        cur |= {b for a in cur for b in adj[a] if b in A and {a,b}!=set(X)}
        out.append(frozenset(cur))
    return out

def main():
    rng=Random(210512); graph_cases=0; circuit_cases=0; pivots=0; maxp=0; profiles=0
    for n in range(3,14):
        d=n-2
        for _ in range(1000):
            adj=[set() for _ in range(n+5)]; X={0,1}
            for i,j in combinations(range(n+5),2):
                if rng.randrange(4)==0: adj[i].add(j);adj[j].add(i)
            A=set(range(n)); P={i for i in A-X if rng.randrange(2)}
            if not P: continue
            C=A-P; old=balls(adj,A,X,d)
            k=next((k for k,s in enumerate(old,1) if s&P),None)
            if k is None: continue
            M=old[k-1]&P
            T={i for i in P if rng.randrange(2)}
            if M<=T: continue
            F={i for i in set(range(n+5))-C if not(adj[i]&C) and rng.randrange(2)}
            new=balls(adj,C|T|F,X,d)
            assert all(new[r]<=old[r]&(C|T) for r in range(k))
            assert len(new[k-1])<len(old[k-1]);graph_cases+=1
    for d in range(1,11):
        seen=set()
        # Every nonempty subset of {1,...,d} is the set of positive cumulative layer sizes.
        for mask in range(1,1<<d):
            vals=[j+1 for j in range(d) if mask>>j&1]
            layer=[vals[0]]+[b-a for a,b in zip(vals,vals[1:])]
            X={0,1}; adj=[set() for _ in range(2+vals[-1])]; prev=set(X); pos=2
            for count in layer:
                nex=set(range(pos,pos+count)); pos+=count
                for a in prev:
                    for b in nex: adj[a].add(b);adj[b].add(a)
                prev=nex
            actual=tuple(map(len,balls(adj,set(range(pos)),X,d)))
            expect=tuple(2+x for x in vals+[vals[-1]]*(d-len(vals)))
            assert actual==expect; seen.add(actual)
        assert len(seen)==2**d-1;profiles+=len(seen)
    for _ in range(500):
        d=rng.randrange(2,7); n=rng.randrange(d+1,d+6); E=set(range(n))
        vectors=[rng.randrange(1,1<<d) for _ in E];R=lambda X:rank(X,vectors)
        # Binary circuit: a nonempty zero-XOR subset with rank |S|-1 and no proper circuit.
        cs=[]
        for k in range(2,min(d+1,n)+1):
            for S in combinations(sorted(E),k):
                s=set(S)
                if R(s)==k-1 and all(R(s-{i})==k-1 for i in s):cs.append(s)
        for x,y in combinations(sorted(E),2):
            if R(E-{y})<R(E):continue
            c,p=common_circuit(E,x,y,R); exists=any({x,y}<=s for s in cs)
            assert (c is not None)==exists
            if c is not None:assert c in cs and {x,y}<=c
            circuit_cases+=1;pivots+=p;maxp=max(maxp,p)
    print(f'PASS graph descents={graph_cases}, exact profiles={profiles}, binary common-circuit checks={circuit_cases}, pivots={pivots}, max={maxp}')
if __name__=='__main__':main()
