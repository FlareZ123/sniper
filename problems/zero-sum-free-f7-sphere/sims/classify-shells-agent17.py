#!/usr/bin/env python3
"""Independent exact checking and orthogonal orbit classification of rooted extrema."""
from itertools import product
from collections import Counter
from pathlib import Path
import sys

Q = 7
V = list(product(range(Q), repeat=3))

def norm(v): return sum(x*x for x in v) % Q
def dot(v,w): return sum(x*y for x,y in zip(v,w)) % Q
def add(v,w): return tuple((x+y)%Q for x,y in zip(v,w))
def mul(k,v): return tuple(k*x%Q for x in v)
def image(M,v): return tuple(sum(M[j][i]*v[j] for j in range(3))%Q for i in range(3))

unit = [v for v in V if norm(v)==1]
G = [(u,v,w) for u in unit for v in unit if dot(u,v)==0 for w in unit if dot(u,w)==dot(v,w)==0]
assert len(G)==672

def check(A):
    sums={(0,0,0)}
    for v in sorted(A):
        assert mul(6,v) not in sums
        sums |= {add(x,v) for x in sums}
    return sums

def load(path):
    lines=Path(path).read_text().splitlines()
    root_sets={frozenset(tuple(map(int,v)) for v in line.split()) for line in lines[2:]}
    assert len(root_sets)==len(lines)-2
    return root_sets

for a,k in [(0,12),(1,13),(3,13)]:
    shell=[v for v in V if norm(v)==a and any(v)]
    root=shell[0]
    assert {image(M,root) for M in G}==set(shell)
    R=load(Path(sys.argv[1] if len(sys.argv)>1 else '.')/f'{a}-{k}.txt')
    hist_sums=Counter()
    for A in R:
        assert len(A)==k and root in A and A<=set(shell)
        hist_sums[len(check(A))] += 1
    # One representative per orbit, no reliance on root occurrence multiplicities.
    todo=set(R); all_sets=set(); reps=[]
    while todo:
        A=min(todo,key=lambda A:tuple(sorted(A)))
        orbit={frozenset(image(M,v) for v in A) for M in G}
        in_root={B for B in orbit if root in B}
        assert in_root<=R and not (all_sets & orbit)
        todo-=in_root; all_sets|=orbit
        assert len(orbit)*k==len(in_root)*len(shell)
        reps.append((len(orbit),tuple(sorted(A))))
    assert len(all_sets)*k==len(R)*len(shell)
    print(f'norm {a}: {len(shell)} points, k={k}, rooted={len(R)}, total={len(all_sets)}, orbits={len(reps)}, orbit-size hist={dict(sorted(Counter(z for z,_ in reps).items()))}')
    print('rooted subset-sum image sizes:',dict(sorted(hist_sums.items())))
    for i,(z,A) in enumerate(reps,1):
        print(f'{i:2} orbit={z:3} stabilizer={len(G)//z:2}:', ' '.join(''.join(map(str,v)) for v in A))
    if a==3:
        extension_hist=Counter()
        for _,A in reps:
            D=check(A)
            C=[v for v in V if v not in A and mul(6,v) not in D]
            assert all(len(D|{add(x,v) for x in D})==343 for v in C)
            extension_hist[len(C)]+=1
        print('ambient extension count per orthogonal orbit:',dict(sorted(extension_hist.items())))
    if a==0:
        # Scalar similarities preserve the cone, and -I already belongs to O(3,7).
        todo=set(all_sets); hist=Counter()
        while todo:
            A=next(iter(todo)); orb={frozenset(mul(t,image(M,v)) for v in A) for M in G for t in (1,2,3)}
            assert orb<=all_sets
            hist[len(orb)]+=1;todo-=orb
        print('cone similarity orbit-size hist:',dict(sorted(hist.items())))
