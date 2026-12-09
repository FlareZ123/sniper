"""Independent group closure via reflections, with sharpness and orbit checks."""
from itertools import product, combinations
from collections import deque
from pathlib import Path
import sys
p=7
S=tuple(v for v in product(range(p),repeat=3) if sum(t*t for t in v)%p==1)
idx={v:i for i,v in enumerate(S)}
assert len(S)==42 and S[0]==(0,0,1)
R=[]
for w in product(range(p),repeat=3):
    n=sum(t*t for t in w)%p
    if not n:continue
    f=2*pow(n,-1,p)
    R.append(tuple(idx[tuple((v[j]-f*sum(x*y for x,y in zip(v,w))*w[j])%p for j in range(3))] for v in S))
R=set(R)
assert len(R)==49
I=tuple(range(42)); G={I};todo=deque([I])
while todo:
    g=todo.popleft()
    for r in R:
        h=tuple(r[i] for i in g)
        if h not in G:G.add(h);todo.append(h)
assert len(G)==672
# Orthogonal group order: 42 choices for image of e; 8 unit vectors in the
# perpendicular anisotropic 2-plane; 2 possible unit vectors in the last line.
assert sum((x*x+y*y)%p==1 for x,y in product(range(p),repeat=2))==8
def points(mask):return [v for i,v in enumerate(S) if mask>>i&1]
def mask(A):return sum(1<<idx[v] for v in A)
def zero_subsets(A):
    for k in range(1,len(A)+1):
        for B in combinations(A,k):
            if all(sum(v[j] for v in B)%p==0 for j in range(3)): yield B
def read_run(path):
    s=Path(path).read_text().splitlines();i=next(i for i,l in enumerate(s) if l.startswith('first relaxed leaf '));return int(s[i].split()[-1],16),{int(l,16) for l in s[i+1:]}
_,maxima=read_run(sys.argv[1]);assert len(maxima)==104
W=[(0,0,1),(0,1,0),(0,2,5),(0,5,5),(2,0,2),(2,0,5),(2,2,0),(2,3,3),(2,3,4),(2,4,3),(2,4,4),(2,5,0),(4,3,5)]
assert not list(zero_subsets(W));w=mask(W);assert w in maxima
images=[sum(1<<g[i] for i in range(42) if w>>i&1) for g in G]
assert len(set(images))==336 and images.count(w)==2
assert {a for a in images if a&1}==maxima
print('orthogonal group',len(G),'reflections',len(R),'distinct images',len(set(images)),'stabilizer',images.count(w),'through e exact match',len(maxima))
first,bad=read_run(sys.argv[2]);assert first and not bad
A=points(first);assert len(A)==14
z=next(zero_subsets(A));assert len(z)==6
print('sharp 14-point set',A,'shortest zero-sum length',len(z),'witness',z)
