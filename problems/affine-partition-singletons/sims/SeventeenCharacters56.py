"""Exact F17 character lemmas (including zeros)."""
from itertools import product
p=17; sq={x*x%p for x in range(p)}
def vals(poly):return [sum(c*pow(x,i,p) for i,c in enumerate(poly))%p for x in range(p)]
prodmat=[]
for x in range(p):
 row=[]
 for i in range(1,6):
  b=1
  for j in range(1,6):
   if i!=j:b=b*(x-j)*pow(i-j,-1,p)%p
  row.append(b)
 prodmat.append(row)
def inter(v):return [sum(v[i]*prodmat[x][i] for i in range(len(v)))%p for x in range(p)]
sq4={tuple(vals(co)) for a,b,c in product(range(p),repeat=3) for co in [(c*c%p,2*b*c%p,(b*b+2*a*c)%p,2*a*b%p,a*a%p)]}
sq2={tuple(vals((c*c%p,2*b*c%p,b*b%p))) for b,c in product(range(p),repeat=2)}
n=0
for a in product(sorted(sq),repeat=4):
 v=tuple(inter((1,)+a))
 if all(x in sq for x in v[1:]):
  n+=1;assert v in sq4
assert n==289
for s in (1,-1):
 n=0
 for co in product(range(p),repeat=3):
  v=tuple(vals(co))
  if co[0] in sq and all(v[x] in sq for x in range(1,p) if pow(x,8,p)==s%p):
   n+=1;assert v in sq2 or (co[0]==co[2]==0)
 assert n==153
def chi(x):
 x%=p
 return 0 if x==0 else (1 if x in sq else -1)
for a,b in product(range(p),repeat=2):
 if a!=b:assert sum(chi(t+a)==-1 and chi(t+b)==1 for t in range(p))==4
 assert sum(chi(t+a)*chi(t+b) for t in range(p))==(16 if a==b else -1)
print("F17 CHARACTERS PASS: 289 quartics, 306 class quadratics, 272 ordered distinct pairs")
