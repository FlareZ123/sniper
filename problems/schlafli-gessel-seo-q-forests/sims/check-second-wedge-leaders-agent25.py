import sympy as sp
from sympy.polys.rings import ring
from functools import lru_cache
R,r,q,z=ring('r,q,z',sp.ZZ)
h={n:R.one for n in range(1,10)}
for n in h:
 for j in range(1,n): h[n]*=z+r*q**(j+1)+q**n
@lru_cache(None)
def det(rows,cols):
 if not rows:return R.one
 return sum((-1)**i*h[rows[0]+cols[i]]*det(rows[1:],cols[:i]+cols[i+1:]) for i in range(len(rows)))
A=det((0,1),(1,2));B=h[4]-h[2]*h[3];E=h[5]-h[2]*h[4]
F=det((0,1,2),(1,2,3));P=det((0,1,2),(1,2,4));P4=det((0,1,2),(1,2,5));D4=det((0,1,2,3),(1,2,3,4));C4=det((0,1,2,3),(1,2,3,5))
U=det((1,2),(1,2));V=h[2]*h[5]-h[3]*h[4];W=h[2]*h[6]-h[4]**2
N3=det((1,2,3),(1,2,3));M=det((1,2,3),(1,2,4));N4=det((1,2,3,4),(1,2,3,4))
single={
'A':(A,[(2,7,1),(1,4,1)]),
'B':(B,[(2,13,1),(2,9,1),(1,5,1)]),
'E':(E,[(2,21,1),(2,16,2),(2,11,1),(1,6,1)]),
'F':(F,[(4,28,1),(3,25,1),(3,20,2),(3,15,1),(0,8,-1)]),
'P':(P,[(4,38,1),(3,35,1),(3,29,3),(3,23,3),(3,17,1),(0,9,-2)]),
'P4':(P4,[(4,50,1),(3,47,1),(3,40,4),(3,33,6),(3,26,4),(3,19,1),(0,10,-3)]),
'D4':(D4,[(6,71,1),(5,68,1),(5,63,2),(5,58,1),(5,51,4),(5,44,6),(5,37,4),(3,30,-1),(2,23,-1)]),
'U':(U,[(3,16,1),(2,13,1),(2,9,1),(1,5,1)]),
'V':(V,[(3,24,1),(2,21,1),(2,16,2),(2,11,1),(1,6,1)]),
'W':(W,[(3,34,1),(2,31,1),(2,25,3),(2,19,3),(2,13,1),(1,7,1)]),
'N3':(N3,[(5,47,1),(4,44,1),(4,40,1),(3,36,1),(3,30,3),(3,24,3),(3,18,1),(0,10,-1)]),
'M':(M,[(5,59,1),(4,56,1),(4,52,1),(3,48,1),(3,41,4),(3,34,6),(3,27,4),(3,20,1),(0,11,-2)]),
'N4':(N4,[(7,104,1),(6,101,1),(6,97,1),(5,93,1),(5,87,3),(5,81,3),(5,75,1),(5,67,5),(5,59,10),(5,51,10),(5,43,5),(3,35,-1),(2,27,-1)])}
tables={name:(p,[[lead] for lead in leads]) for name,(p,leads) in single.items()}
tables['C4']=(C4,[[(6,85,1)],[(5,82,1)],[(5,77,2)],[(5,72,1)],[(5,64,5),(2,65,-1)],[(5,56,10),(2,57,-5)],[(5,48,10),(2,49,-10)],[(5,40,5),(2,41,-10)],[(2,33,-5)],[(2,25,-1)]])
def lower(i,j,a,b):return (i<a and j<=b) or (i>=a and j<b and i-a+j-b<=0)
count=leaders=0
for name,(poly,groups) in tables.items():
 by={}
 for (i,j,k),a in poly.items():by.setdefault(k,{})[(i,i+j)]=a
 assert set(by)==set(range(len(groups))),name
 for k,group in enumerate(groups):
  for a,b,d in group: assert by[k][a,b]==d,(name,k,a,b,d)
  for (i,j),d in by[k].items():
   if (i,j) in [(a,b) for a,b,d in group]:continue
   assert any(lower(i,j,a,b) for a,b,d in group),(name,k,i,j,d,group)
   count+=1
  leaders+=len(group)
lead={(28,79,6):4,(28,79,8):-1};seen=set()
for (i,j,k),a in D4.items():
 I,J=2*i+3*k,i+j+7*k
 if (I,J,k) in lead:
  assert a==lead[I,J,k];seen.add((I,J,k))
 else:assert (I<28 and J<=79) or (I>=28 and J<79 and I-28+2*(J-79)<=0),(i,j,k,a)
assert seen==set(lead)
assert V*A-B*U==h[2]*F
assert det((1,2,3,0),(1,2,3,4))==-D4
assert leaders==95 and count==11426
print('Second wedge certificate:',leaders,'leaders,',count,'strictly lower terms, critical limit and two pivot identities.')
