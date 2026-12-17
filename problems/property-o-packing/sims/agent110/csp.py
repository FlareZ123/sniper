#!/usr/bin/env python3
"""Independent exact orientation CSP, after the six-vertex reduction."""
import itertools as I

W3=[(0,1,2),(1,3,0),(2,0,3),(3,2,1)]
W4=[tuple(map(int,s)) for s in "0123 5432 5341 5213 4231 3540 3052 2451 1450 1204 1025 0314".split()]

def witness(es,n):
    assert len({frozenset(e) for e in es})==len(es)
    for o in I.permutations(range(n)):
        pos={x:i for i,x in enumerate(o)}
        assert sum(all(pos[a]<pos[b] for a,b in zip(e,e[1:])) for e in es)<=1

def run():
    witness(W3,4); witness(W4,6)
    n=6
    V=set(range(n)); orders=list(I.permutations(range(n)))
    es=list(I.permutations(range(n),4)); idx={e:i for i,e in enumerate(es)}
    mask=[0]*len(es); allpos=list(I.combinations(range(n),4))
    for i,order in enumerate(orders):
        for p in allpos:
            mask[idx[tuple(order[j] for j in p)]] |= 1<<i
    for missing in [((0,1),(0,2)),((0,1),(2,3))]:
        supports=[tuple(sorted(V-set(p))) for p in I.combinations(range(n),2) if p not in missing]
        domains=[[idx[e] for e in I.permutations(s)] for s in supports]
        A=[]
        for i,di in enumerate(domains):
            A.append([[sum(1<<l for l,b in enumerate(dj) if not mask[a]&mask[b]) for dj in domains] for a in di])
        nodes=0; fail=0; arc=0
        def bits(p):
            while p:
                b=p&-p;yield b.bit_length()-1;p^=b
        def search(D):
            nonlocal nodes,fail,arc
            nodes+=1
            queue=[(i,j) for i in range(13) for j in range(13) if i!=j]
            while queue:
                i,j=queue.pop()
                new=sum(1<<a for a in bits(D[i]) if A[i][a][j]&D[j])
                if new!=D[i]:
                    if not new:fail+=1;return False
                    D[i]=new;arc+=1
                    queue.extend((k,i) for k in range(13) if k!=i and k!=j)
            cand=[(d.bit_count(),i) for i,d in enumerate(D) if d.bit_count()>1]
            if not cand:return True
            _,i=min(cand)
            for a in bits(D[i]):
                E=D.copy();E[i]=1<<a
                if search(E):return True
            return False
        bad=search([(1<<24)-1]*13)
        print(missing,nodes,fail,arc,bad)
        assert not bad
if __name__=='__main__':run()
