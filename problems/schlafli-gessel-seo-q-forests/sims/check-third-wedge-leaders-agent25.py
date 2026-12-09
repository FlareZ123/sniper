import sympy as sp
from sympy.polys.rings import ring
from functools import lru_cache
R,r,q,z=ring('r,q,z',sp.ZZ)
h={n:R.one for n in range(1,11)}
for n in h:
 for j in range(1,n):h[n]*=z+r*q**(j+1)+q**n
@lru_cache(None)
def det(rows,cols):
 if not rows:return R.one
 return sum((-1)**i*h[rows[0]+cols[i]]*det(rows[1:],cols[:i]+cols[i+1:]) for i in range(len(rows)))
D=[R.one]+[det(tuple(range(k)),tuple(range(1,k+1))) for k in range(1,6)]
N=[R.one]+[det(tuple(range(1,k+1)),tuple(range(1,k+1))) for k in range(1,6)]
# Each cell: list of (d exponent, q exponent, integer coefficient).
def singles(xs):return [[x] for x in xs]
T={
'D2':singles([(2,9,1),(1,5,1)]),
'D3':singles([(5,32,1),(4,28,1),(4,23,1),(3,18,1),(0,8,-1)]),
'D4':singles([(8,77,1),(7,73,1),(7,68,1),(6,63,1),(6,56,3),(6,49,3),(6,42,1),(3,33,-1),(2,25,-1)]),
'N2':singles([(4,19,1),(3,15,2),(2,11,1),(1,6,1)]),
'N3':singles([(7,52,1),(6,48,2),(5,44,1),(4,39,1),(4,33,2),(4,27,1),(3,21,1),(0,10,-1)]),
'N4':singles([(10,111,1),(9,107,2),(8,103,1),(7,98,1),(7,92,2),(7,86,1),(6,80,1),(6,72,4),(6,64,6),(6,56,4),(6,48,1),(3,38,-1),(2,29,-1)]),
'D5':singles([(11,152,1),(10,148,1),(10,143,1),(9,138,1),(9,131,3),(9,124,3),(9,117,1),(9,108,5)])+[[(5,100,-1),(9,99,10)],[(5,91,-5),(9,90,10)],[(5,82,-10),(9,81,5)],[(5,73,-10),(7,72,-1)]]+singles([(5,64,-5),(5,55,-1),(2,44,1)]),
'N5':singles([(13,204,1),(12,200,2),(11,196,1),(10,191,1),(10,185,2),(10,179,1),(9,173,1),(9,165,4),(9,157,6),(9,149,4),(9,141,1),(9,131,6)])+[[(5,122,-1),(9,121,15)],[(5,112,-6),(9,111,20)],[(5,102,-15),(9,101,15)],[(5,92,-20),(9,91,6)],[(5,82,-15),(7,81,-1)]]+singles([(5,72,-6),(5,62,-1),(2,50,1)])}
nlead=nlow=0
for name,table in T.items():
 p=(D if name[0]=='D' else N)[int(name[1])]
 used=set()
 for (i,j,k),a in p.items():
  b=2*i+j; cells=table[k]
  if (i,b,a) in cells:used.add((k,i,b,a));nlead+=1
  else:
   assert any((i<ii and b<=jj) or (i>=ii and b<jj and i-ii+b-jj<=0) for ii,jj,_ in cells),(name,i,b,k,a,cells)
   nlow+=1
 assert used=={(k,i,b,a) for k,c in enumerate(table) for i,b,a in c}
 print(name,len(p),'passed',flush=True)
print('leaders',nlead,'lower',nlow)
# At fixed d in a compact subset of (0,infinity), prove that the
# dominant q-coefficient has exactly the same sign as the listed leader.
for name in ['D2','D3','D4','N2','N3','N4']:
 p=(D if name[0]=='D' else N)[int(name[1])]
 by={}
 for (i,j,k),a in p.items():by.setdefault(k,[]).append((i,2*i+j,a))
 for k,ts in sorted(by.items()):
  b=max(j for i,j,a in ts);top=[(i,a) for i,j,a in ts if j==b]
  i0,b0,a0=T[name][k][0]
  assert b==b0 and all(a*a0>0 for i,a in top)
e=max(4*i+2*j+17*k for i,j,k in D[4])
assert e==186
assert {(i,k):a for (i,j,k),a in D[4].items() if 4*i+2*j+17*k==e}=={(2,8):-1,(5,6):4,(6,6):1}
assert nlead==85 and nlow==34759
print('critical signs and limiting polynomial passed')
