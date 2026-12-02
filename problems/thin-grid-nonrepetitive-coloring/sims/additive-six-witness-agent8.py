#!/usr/bin/env python3
"""Exact pair-component certificate of the explicit 11x21 stroll coloring."""
f=list(map(int,'01254301254'));g=list(map(int,'010201210212012102010'))
def comps(S,nb):
 S=set(S)
 while S:
  z=S.pop();q=[z]
  for v in q:
   for w in nb(v):
    if w in S:S.remove(w);q.append(w)
  yield q
assert all((b-a)%2==1 for a,b in zip(f,f[1:]))
assert all(a!=b for a,b in zip(f,f[2:]))
assert all(a!=b for a,b in zip(g,g[1:]))
for h,k,l in ((0,1,5),(2,7,10),(4,5,10)):
 S={(x,y) for x in range(len(f)) for y in range(x+1,len(f)) if (f[y]-f[x])%6==h}
 Q=list(comps(S,lambda z:[(x,y) for x in (z[0]-1,z[0]+1) for y in (z[1]-1,z[1]+1)]))
 assert len(Q)==k and sum(map(len,Q))==l
 assert all(max(x for x,y in q)+1<min(y for x,y in q) for q in Q)
S={(x,y) for x in range(len(g)) for y in range(x+1,len(g)) if g[x]==g[y]}
Q=list(comps(S,lambda z:[(x,y) for x in (z[0]-1,z[0]+1) for y in (z[1]-1,z[1]+1)]))
assert len(Q)==15 and sum(map(len,Q))==64
assert all(max(x for x,y in q)+1<min(y for x,y in q) for q in Q)
m,n=len(f),len(g);C=[(f[r]+2*g[c])%6 for c in range(n) for r in range(m)]
A=[[(c+dc)*m+r+dr for dc,dr in ((1,0),(-1,0),(0,1),(0,-1)) if 0<=c+dc<n and 0<=r+dr<m] for c in range(n) for r in range(m)]
assert all(C[x]!=C[y] for x in range(m*n) for y in A[x])
S={(x,y) for x in range(m*n) for y in range(m*n) if x!=y and C[x]==C[y]}
count=0
for q in comps(S,lambda z:[(x,y) for x in A[z[0]] for y in A[z[1]]]):
 X={x for x,y in q};Y={y for x,y in q};assert not X&Y and not any(y in Y for x in X for y in A[x]);count+=1
assert count==832
print('PASS 11x21',count,'ordered components')
