"""Exact bounded scalar exceptions for the arbitrary-offset high-degree factor."""
from itertools import product
fail=[]
for h in range(4,8):
 for m in range(h+1):
  a=1 if 2*m<=h else 3
  k=min(m,h-m)
  for c,p,F in product(range(2), range(h+1),range(2*h+1)):
   z=c+p+F
   C=-p-2*min(p,k)-a*c+3*F
   if C>=-3 or z==0: continue
   if not c:
    E=z*z//4
   else:
    E=max((b+j)*(p-b+F-j)+2*b-p for b in range(p+1) for j in range(F+1))
   L=2*C+h*z-2*E
   if L<=-8:
    fail.append((h,m,c,p,F,L))
print('exceptions',fail)
assert fail == [(4,2,0,4,0,-8),(4,2,1,4,0,-8),(4,3,1,4,0,-8),(5,3,1,5,0,-8)]
for h,m,c,p,F,L in fail:
 if c:
  a=1 if 2*m<=h else 3
  k=min(m,h-m);z=c+p+F; C=-p-2*min(p,k)-a*c+3*F
  bvals=[b for b in range(p+1) if 2*C+h*z-2*(b*(p-b)+2*b-p)<=-8]
  print('side split',h,m,bvals)
  assert bvals==([3] if h==4 else [3,4])
