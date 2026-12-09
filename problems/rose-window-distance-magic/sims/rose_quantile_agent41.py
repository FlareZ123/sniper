"""Exact rational certificate of the one-side 24-cell quantile norm bound."""
from fractions import Fraction as F
from itertools import combinations, product

A=(1,1,2,3); B=(0,1,1,1); C=(0,0,1,1); D=(0,0,0,1)
M=(A,B,C,D)
# Coordinates are a=w+x+2y+3z, b=x+y+z, c=y+z, d=z.
# Twice each projection in a>=b+c+d, b>=c>=d>=0.
P=[tuple(2*t for t in V) for V in M]
P += [tuple(A[i]+s*B[i]+t*C[i]+u*D[i] for i in range(4))
      for s,t,u in product((1,-1),repeat=3)]
assert all(x>=0 for p in P for x in p)
R=[]
for k in range(1,7):
    p={tuple(sum(P[j][i] for j in S) for i in range(4))
       for S in combinations(range(12),k)}
    q=sorted(a for a in p if not any(a!=b and all(x<=y for x,y in zip(a,b)) for b in p))
    R.extend((a,2*k*(48-k)) for a in q)
R.extend((tuple(-int(i==j) for i in range(4)),0) for j in range(4))
assert len(R)==12

def solve(rows):
    a=[[F(x) for x in list(r)+[b]] for r,b in rows]
    for i in range(4):
        p=next((j for j in range(i,4) if a[j][i]),None)
        if p is None: return None
        a[i],a[p]=a[p],a[i]
        q=a[i][i]; a[i]=[x/q for x in a[i]]
        for j in range(4):
            if i==j: continue
            q=a[j][i]; a[j]=[x-q*y for x,y in zip(a[j],a[i])]
    return tuple(r[-1] for r in a)

def dot(a,b): return sum(x*y for x,y in zip(a,b))
vertices=set()
for rows in combinations(R,4):
    x=solve(rows)
    if x is not None and all(dot(a,x)<=b for a,b in R):
        vertices.add(tuple(dot(a,x) for a in M))
assert len(vertices)==16
out=sorted((sum(x*x for x in v),v) for v in vertices)
for q,v in out: print(','.join(map(str,v)),str(q))
assert out[-1]==(F(3598),tuple(map(F,(47,37,4,2))))
print('PASS: 12 inequalities, 495 active subsets, 16 vertices, max=3598')
