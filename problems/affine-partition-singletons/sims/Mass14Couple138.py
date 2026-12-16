from itertools import combinations,product
from math import comb,prod
p=17
rows=[(4,[15,12,2,9,5,13,10,0,3,16,6,8,11,14,0,7]),(5,[8,2,16,12,9,4,10,0,15,3,6,11,7,14,0,13]),(7,[12,4,0,10,0,15,5,11,8,6,16,3,13,14,2,9]),(13,[15,0,2,6,9,11,10,0,3,16,4,12,8,14,5,7])]
shapes=[frozenset([(0,1),(0,b)]+list(enumerate(y,1))) for b,y in rows]
scaled=lambda S,c:frozenset((c*x%p,c*y%p) for x,y in S)
assert shapes[3] in [scaled(shapes[0],c) for c in range(1,p)]
assert shapes[2] in [scaled(shapes[1],c) for c in range(1,p)]
def moment(S,m):return sum(pow(x,m-1,p)*y for x,y in S)%p
assert [moment(shapes[0],k) for k in (5,7)]==[6,6]
assert [moment(shapes[1],k) for k in (5,6,8)]==[0,6,13]
for m,S in [(5,shapes[0]),(6,shapes[1])]:
 print('m',m,'moments',[(k,moment(S,k)) for k in range(m,16)])
def orbits(n):
 seen=set();reps=[]
 for T in combinations(range(p),n):
  if T in seen:continue
  reps.append(T)
  for a in range(1,p):
   for b in range(p):seen.add(tuple(sorted((a*x+b)%p for x in T)))
 assert len(seen)==comb(p,n)
 return reps
def ev(c,x):
 v=0
 for a in c[::-1]:v=(v*x+a)%p
 return v
def fit(X,Y,d):
 if len(X)<=d+1:return True
 xx=X[:d+1]; yy=Y[:d+1]
 for x,y in zip(X[d+1:],Y[d+1:]):
  s=0
  for i in range(d+1):
   a=yy[i]
   for j in range(d+1):
    if i!=j:a=a*(x-xx[j])*pow((xx[i]-xx[j])%p,-1,p)%p
   s+=a
  if s%p!=y:return False
 return True
# Exact scalar necessary conditions; all nonzero polynomials, not just monic.
for l in (0,1):
 t=14-l
 for m,S in [(5,shapes[0]),(6,shapes[1])]:
  N=0;power=0;surv=[0]*16;bad=[]
  for E in orbits(p-t):
   Z=[x for x in range(p) if x not in E]
   omega={z:pow(prod(z-x for x in Z if x!=z)%p,-1,p) for z in Z}
   for heavy in (Z if l else [None]):
    U=[z for z in Z if z!=heavy]; d=m-3-l
    for C in product(range(p),repeat=d+1):
     if not any(C):continue
     N+=1
     vals={z:omega[z]*ev(C,z)%p for z in U}
     X=[z for z in U if vals[z]]
     if m==6 and any(pow(vals[z],8,p)!=1 for z in X):continue
     power+=1
     passed=True
     for k in range(m+1,16):
      if not moment(S,k):continue
      if m==6 and k%2:continue
      exps=[a for a in range(16) if a*m%16==k%16]
      if not exps:continue
      e=exps[0]
      Y=[pow(vals[z],e,p)*pow(omega[z],-1,p)%p for z in X]
      if not fit(X,Y,k-3-l):passed=False;break
      surv[k]+=1
     if passed:bad.append((E,heavy,C,len(X)))
  print('h',l,'m',m,'tested',N,'powers',power,'passes',surv,'surv',len(bad),'sample',bad[:5],flush=True)
  assert not bad
