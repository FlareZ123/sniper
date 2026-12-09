"""Independent exact prime-field check of radius-five scalar classes.

Enumerates normalized three-spaces (one representative of every scalar
class contains 1), then exhausts all rank-one syndromes for T=V^perp.
The companion proof excludes all other T.  Coefficient-of-1 pairing is
nondegenerate and differs from trace by a fixed scalar, harmless here.
Run python check_radius_agent50.py 2 (also 3 or 5).
"""
import itertools,collections,sys
p=int(sys.argv[1]) if len(sys.argv)>1 else 3
q=p;n=6;Q=q**n
vecs=[tuple((x//q**i)%q for i in range(n)) for x in range(Q)]
encode=lambda v:sum((x%q)*q**i for i,x in enumerate(v))
add=lambda x,y:encode(a+b for a,b in zip(vecs[x],vecs[y]))
neg=lambda x:encode(-a for a in vecs[x])
sc=lambda x,a:encode(a*b for b in vecs[x])
# irreducible test via x^q^i-x gcd or primitive generator (primitive polynomial has every nonzero power)
# find monic poly x^6 + ... with constant nonzero and x primitive
def primitive_poly():
 for poly in range(1,Q):
  if poly%q==0:continue
  # multiplication by x
  def shift(a):
   vs=vecs[a]; return encode(([0]+list(vs[:5]))[i]-vs[5]*vecs[poly][i] for i in range(6))
  x=1;seen=set()
  while x and x not in seen:
   seen.add(x);x=shift(x)
  if len(seen)==Q-1 and x==1:return poly
 raise RuntimeError
poly=primitive_poly();print('poly',vecs[poly],flush=True)
def shift(a):
 vs=vecs[a];return encode(([0]+list(vs[:5]))[i]-vs[5]*vecs[poly][i] for i in range(6))
exp=[1]
for _ in range(Q-2):exp.append(shift(exp[-1]))
log={x:i for i,x in enumerate(exp)}
assert len(log)==Q-1 and shift(exp[-1])==1 and 0 not in log
def mul(x,y):return exp[(log[x]+log[y])%(Q-1)] if x and y else 0
def inv(x):return exp[-log[x]%(Q-1)]
def span(xs):
 s={0}
 for x in xs:
  if x not in s:s={add(y,sc(x,a)) for y in s for a in range(q)}
 return frozenset(s)
def basis(s):
 out=[];ss={0}
 for x in sorted(s):
  if x not in ss:out.append(x);ss=span(out)
 return out

def nullspace(A,ncol):
 a=[list(r) for r in A]; piv=[];k=0
 for j in range(ncol):
  t=next((t for t in range(k,len(a)) if a[t][j]),None)
  if t is None:continue
  a[k],a[t]=a[t],a[k];x=pow(a[k][j],-1,p);a[k]=[(z*x)%p for z in a[k]]
  for i in range(len(a)):
   if i!=k and a[i][j]:
    z=a[i][j];a[i]=[(u-z*v)%p for u,v in zip(a[i],a[k])]
  piv.append(j);k+=1
  if k==len(a):break
 res=[]
 for j in range(ncol):
  if j not in piv:
   v=[0]*ncol;v[j]=1
   for i,t in enumerate(piv):v[t]=(-a[i][j])%p
   res.append(v)
 return res
# construct normalized 3-spaces by RREF of quotient F^6/F1.
Vs=set()
for i,j in itertools.combinations(range(1,6),2):
 coords=[(k,l) for k,h in enumerate((i,j)) for l in range(h+1,6) if l not in (i,j)]
 for vals in itertools.product(range(q),repeat=len(coords)):
  B=[[0]*6 for _ in range(2)];B[0][i]=1;B[1][j]=1
  for (k,l),v in zip(coords,vals):B[k][l]=v
  Vs.add(span([1,encode(B[0]),encode(B[1])]))
assert len(Vs)==(q**5-1)*(q**4-1)//((q*q-1)*(q-1))
print('normalized',len(Vs),flush=True)
proj=[x for x in itertools.product(range(q),repeat=3) if next((a for a in x if a),0)==1];ys=list(itertools.product(range(q),repeat=3))
res=collections.Counter();records=[]
while Vs:
 V=min(Vs,key=lambda s:tuple(sorted(s)));orbit={frozenset(mul(v,inv(x)) for v in V) for x in V if x};Vs-=orbit
 vb=basis(V);assert vb[0]==1
 prod=[mul(a,b) for a in vb for b in vb];r=len(span(prod));r=next(i for i in range(7) if r==q**i)
 # T annihilator for coefficient of x^0
 tb=[encode(v) for v in nullspace([[vecs[mul(a,q**i)][0] for i in range(6)] for a in vb],6)]
 P=[mul(t,v) for t in tb for v in vb]
 S=nullspace([[vecs[x][i] for x in P] for i in range(6)],9)
 synd=set()
 for x in proj:
  z=[[sum(x[i]*s[3*i+j] for i in range(3))%q for j in range(3)] for s in S]
  for y in ys:synd.add(tuple(sum(u*v for u,v in zip(z0,y))%q for z0 in z))
 miss=q**len(S)-len(synd)
 # product quadratic relation split / nonsingular by count of rational projective zeros
 kind='sidon' if r==6 else ('subfield' if r==3 else 'unknown')
 if r==5:
  mons=[mul(vb[i],vb[j]) for i in range(3) for j in range(i,3)]
  rel=nullspace([[vecs[x][i] for x in mons] for i in range(6)],6)[0]
  cnt=sum(sum(c*x[i]*x[j] for c,(i,j) in zip(rel,[(i,j) for i in range(3) for j in range(i,3)]))%q==0 for x in proj)
  kind='conic' if cnt==q+1 else 'quadratic'
 scattered=all((log[mul(a,inv(b))]%(q**3+1)!=0) or (log[mul(a,inv(b))]%((Q-1)//(q-1))==0) for a in V if a for b in V if b)
 assert r in (3,5,6)
 assert bool(miss)==(kind=='subfield' or (r==6 and scattered)), (V,r,miss,scattered)
 res[(kind, bool(miss),scattered)]+=1
 records.append((kind,miss,vb,tuple(sorted(V)),S))
print('counts',res,flush=True)
print('miss dist',collections.Counter((a,b) for a,b,*_ in records),flush=True)


assert sum(n for (_,r5,_),n in res.items() if r5)==q**4-2*q**3+(2 if q%2 else 1)
print("PASS: classification and exact scalar count", flush=True)
