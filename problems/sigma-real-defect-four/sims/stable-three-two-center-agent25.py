import sys
import sympy as sp
from sympy.polys.polytools import intervals
from functools import lru_cache
x=sp.Symbol('x')
@lru_cache(None)
def poly(a):return sp.Poly.from_list([(-1)**i*v for i,v in enumerate(a)],x,domain=sp.ZZ)
@lru_cache(None)
def safe(D,A,q):
 if D.is_zero:return True
 # All distinct positive roots of the three polynomials, with multiplicities.
 signs=[sp.sign(f.LC()) for f in [D,A,q]]
 if signs[0]<0 and signs[1]*signs[2]>0:return False
 for (a,b),m in reversed(intervals([D,A,q],inf=0)):
  if a==b==0:break
  for i,k in m.items():
   if k%2:signs[i]=-signs[i]
  if signs[0]<0 and signs[1]*signs[2]>0:return False
 return True
@lru_cache(None)
def interlace(A,q):
 # Exact signed residue matrix, h=-A q' mod q. All minors >0 iff strict.
 assert q.discriminant()>0
 assert all((-1)**i*v>0 for i,v in enumerate(q.all_coeffs()))
 h=(-A*q.diff()).rem(q)
 c=q.all_coeffs();s=[3]
 for k in range(1,7):s.append(-sum(c[j]*s[k-j] for j in range(1,min(k-1,3)+1))-(k*c[k] if k<=3 else 0))
 h=[h.nth(i) for i in range(3)]
 T=sp.Matrix(3,3,lambda i,j:sum(h[k]*s[i+j+k] for k in range(3)))
 assert all(T[:k,:k].det()>0 for k in range(1,4)),(A,q)
 assert all((-1)**i*v>0 for i,v in enumerate(A.all_coeffs()))
 return True
counts=[0,0,0];fails=[]
for line in sys.stdin:
 r=list(map(int,line.split()));q=poly(tuple(r[:4]));A=poly(tuple(r[6:11]));B=poly(tuple(r[12:17]));P=poly(tuple(r[18:24]));d=r[27];D=A*B-P*q
 if A==sp.Poly(x,x)*q and B==sp.Poly(x,x)*q:
  assert P==(sp.Poly(x*x-d*x,x))*q
  counts[2]+=1;continue
 if A!=sp.Poly(x,x)*q:
  interlace(A,q)
  if safe(D,A,q):counts[0]+=1;continue
 if B!=sp.Poly(x,x)*q:
  interlace(B,q)
  if safe(D,B,q):counts[1]+=1;continue
 fails.append(r)
 if len(fails)<=3:print('FAIL',r,flush=True)
print('counts',counts,'failures',len(fails),'interlace cache',interlace.cache_info(),'safe cache',safe.cache_info())
assert not fails
