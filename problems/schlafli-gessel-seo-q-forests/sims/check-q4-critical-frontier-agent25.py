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
# At d=cq, the positive reference scales from the third wedge have
# precisely the following q powers after clamping c to 1.
X=lambda n:z+q**n
Dref=[R.one,R.one,q**6*X(5),q**21*X(5)**2*X(6),q**48*X(5)**2*X(6)*X(7)**3,q**90*X(5)**2*X(6)*X(7)**3*X(9)**4]
Nref=[R.one,X(5),q**7*X(5)**2*X(6),q**24*X(5)**2*X(6)**3*X(7),q**54*X(5)**2*X(6)**3*X(7)*X(8)**4,q**100*X(5)**2*X(6)**3*X(7)*X(8)**4*X(10)**5]
count=0
for name,ds,refs in [('D',D,Dref),('N',N,Nref)]:
 for k in range(2,6):
  p=ds[k]; by={}; refby={}
  for (i,j,l),a in p.items():by.setdefault(l,[]).append((3*i+j,i,a))
  for (i,j,l),a in refs[k].items():
   assert i==0 and a>0
   refby[l]=max(refby.get(l,-1),j)
  for l in refby:
   b=max(v[0] for v in by[l]); top=[a for j,i,a in by[l] if j==b]
   assert b==refby[l] and min(top)>0,(name,k,l,b,refby[l],top)
   count+=1
  # all additional z terms below cap scale, except D5 degree 13
  for l,vals in by.items():
   if l in refby:continue
   b=max(v[0] for v in vals);refdeg=max(refby); margin=refby[refdeg]+10*refdeg-b-10*l
   if name=='D' and k==5 and l==13:
    assert margin==0 and [(i,a) for j,i,a in vals if j==b]==[(5,-1)]
   else:assert margin>=1,(name,k,l,margin)
   count+=1
  print(name,k,'coefficient levels',len(by),'terms',len(p),flush=True)
E=max(3*i+j+10*l for i,j,l in D[5]);assert E==190
assert {(i,l):a for (i,j,l),a in D[5].items() if 3*i+j+10*l==E}=={(5,13):-1,(9,10):5,(10,10):1}
assert count==76,count
print('all',count,'coefficient levels and cubic limiting polynomial passed')
