from itertools import combinations
blocks=[];v=0
for s in (1,2,2)*3:blocks.append(set(range(v,v+s)));v+=s
V=set(range(v));b={v:i for i,B in enumerate(blocks) for v in B}
H=lambda x,y: x!=y and ((b[x]-b[y])%9 in (0,1,8))
C={frozenset(s) for s in combinations(V,3) if sum(H(x,y) for x,y in combinations(s,2))>=2}
assert len(V)==15 and len(C)==54
for x in V:
 ant=blocks[(b[x]-1)%9]|blocks[(b[x]+1)%9]
 assert len(ant)>=3 and all(H(x,y) for y in ant)
 assert any(frozenset(s) not in C for s in combinations(ant,3))
seq=[]
def remove(x,y):
 e={x,y};I={s for s in C if e<=s}
 if not I:return
 N=set().union(*I)
 assert all(frozenset(t) in C for t in combinations(N,3)),(e,N,C)
 C.difference_update(I);seq.append((x,y))
for x,y in combinations(V,2):
 if not H(x,y):remove(x,y)
assert len(seq)==24 and len(C)==18
for i in range(9):
 for x in sorted(blocks[i]):
  for y in sorted(blocks[(i+1)%9]):remove(x,y)
assert len(seq)==39 and not C
print('PASS: genuine triangle-of-chordal-pieces example, 15 vertices, 54 disconnected triples, 24 nonedge and 15 cross-pair eliminations, no shedding vertex')
