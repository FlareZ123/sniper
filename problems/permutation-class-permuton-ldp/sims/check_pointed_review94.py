from itertools import permutations, combinations
from collections import Counter

def standardize(seq):
    ranks={x:i+1 for i,x in enumerate(sorted(seq))}
    return tuple(ranks[x] for x in seq)

def avoids(p, pattern):
    return all(standardize(s)!=pattern for s in combinations(p,3))

def atoms(p):
    left=0
    for k in range(1,len(p)+1):
        if max(p[:k])==k:
            yield standardize(p[left:k]);left=k

def pointed(p,s):return avoids(p[:-1], s)

def member(p,s):return all(pointed(a,s) for a in atoms(p))

def path5(p):
    adj=[set() for _ in p]
    for i,j in combinations(range(len(p)),2):
        if p[i]>p[j]:adj[i].add(j);adj[j].add(i)
    if sorted(map(len,adj))!=[1,1,2,2,2]:return False
    stack=[0];seen={0}
    while stack:
        for v in adj[stack.pop()]-seen:seen.add(v);stack.append(v)
    return len(seen)==5

p5=[p for p in permutations(range(1,6)) if path5(p)]
assert p5==[(2,4,1,5,3),(3,1,5,2,4)]
for s,expected in [((2,3,1),['2413','3412','3421','52314']),((2,1,3),['3142','3241','25134','25143','52134','52143'])]:
    basis=[];counts=[]
    for n in range(1,7):
        c=0
        for p in permutations(range(1,n+1)):
            if not member(p,s) and all(member(standardize(p[:i]+p[i+1:]),s) for i in range(n)):
                c+=1;basis.append(''.join(map(str,p)))
        counts.append(c)
    assert basis==expected,(basis,expected)
    print(s,counts,basis)
print('path',p5,'PASS')
