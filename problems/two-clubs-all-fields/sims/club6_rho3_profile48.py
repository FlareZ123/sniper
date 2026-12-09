import itertools as it, collections as co, numpy as np, sys

def prime_factors(n):
 out=[];p=2
 while p*p<=n:
  if n%p==0:
   out.append(p)
   while n%p==0:n//=p
  p+=1
 if n>1:out.append(n)
 return out
def subspaces2(q,n=5):
 for i in range(n):
  for j in range(i+1,n):
   free=[(0,k) for k in range(i+1,n) if k!=j]+[(1,k) for k in range(j+1,n)]
   for xs in it.product(range(q),repeat=len(free)):
    rows=[[0]*n for _ in range(2)];rows[0][i]=rows[1][j]=1
    for (r,k),x in zip(free,xs):rows[r][k]=x
    yield [[1,0,0,0,0,0],[0]+rows[0],[0]+rows[1]]

def rref(A,q):
 A=np.array(A,dtype=np.int64)%q;m,n=A.shape;k=0;inds=[]
 for j in range(n):
  p=next((i for i in range(k,m) if A[i,j]),None)
  if p is None:continue
  A[[k,p]]=A[[p,k]];A[k]=A[k]*pow(int(A[k,j]),-1,q)%q
  for i in range(m):
   if i!=k and A[i,j]:A[i]=(A[i]-A[i,j]*A[k])%q
  inds.append(j);k+=1
  if k==m:break
 return A[:k],inds

def kernel(A,q):
 A,piv=rref(A,q);n=A.shape[1];r=[]
 for j in range(n):
  if j in piv:continue
  z=np.zeros(n,dtype=np.int64);z[j]=1
  for i,p in enumerate(piv):z[p]=-A[i,j]%q
  r.append(z)
 return np.array(r,dtype=np.int64).reshape(-1,n)

class Field:
 def __init__(self,q):
  self.q=q;self.Q=q**6;self.N=(self.Q-1)//(q-1);self.base=q**np.arange(6,dtype=np.int64);self.digits=(np.arange(self.Q)[:,None]//self.base)%q
  # Exact primitive polynomial test by modular powering. If X has order Q-1,
  # its powers exhaust the nonzero ring elements, proving the ring is a field.
  fac=prime_factors(self.Q-1)
  def mul_poly(a,b,coeff):
   z=[0]*11
   for i in range(6):
    for j in range(6):z[i+j]+=a[i]*b[j]
   for i in range(10,5,-1):
    h=z[i]%q
    if h:
     for j in range(6):z[i-6+j]-=h*coeff[j]
   return tuple(t%q for t in z[:6])
  one=(1,0,0,0,0,0);x=(0,1,0,0,0,0)
  def pow_poly(n,coeff):
   a=x;b=one
   while n:
    if n&1:b=mul_poly(b,a,coeff)
    a=mul_poly(a,a,coeff);n//=2
   return b
  for coeff in it.product(range(q),repeat=6):
   if not coeff[0]:continue
   if pow_poly(self.Q-1,coeff)!=one or any(pow_poly((self.Q-1)//p,coeff)==one for p in fac):continue
   self.coeff=np.array(coeff,dtype=np.int64);a=1;pows=[]
   for _ in range(self.Q-1):
    pows.append(a);d=self.digits[a];z=np.r_[0,d[:5]]-d[5]*self.coeff;a=int((z%q)@self.base)
   assert a==1 and len(set(pows))==self.Q-1 and 0 not in pows
   break
  else:raise ValueError('no primitive polynomial')
  self.pows=np.array(pows,dtype=np.int64);self.logs=np.full(self.Q,-1,dtype=np.int64);self.logs[self.pows]=np.arange(self.Q-1);print('field',q,'polynomial',coeff,flush=True)
  self.coef=np.array(list(it.product(range(q),repeat=3)),dtype=np.int64);self.proj=self.coef[np.array([any(x) and next(t for t in x if t)==1 for x in self.coef])]
  self.rank1=np.array([np.outer(x,y).flatten() for x in self.proj for y in self.coef],dtype=np.int64)
  self.trvec=np.array([self.trace(q**i) for i in range(6)])
  self.traceMat=np.array([[self.trace(self.mul(q**i,q**j)) for j in range(6)] for i in range(6)])
 def mul(self,a,b):return int(self.pows[(self.logs[a]+self.logs[b])%(self.Q-1)]) if a and b else 0
 def trace(self,a):
  if not a:return 0
  z=self.digits[self.pows[(self.logs[a]*self.q**np.arange(6,dtype=np.int64))%(self.Q-1)]].sum(axis=0)%self.q
  assert not np.any(z[1:]);return z[0]
 def dual(self,v):return kernel(v@self.traceMat,self.q)
 def orbit(self,v):
  x=self.logs[((self.proj@v)%self.q)@self.base]%self.N
  return min(tuple(np.sort((x-a)%self.N)) for a in x)
 def spec(self,orb):
  x=np.array(orb);diff=((x[:,None]-x[None,:])%self.N).flatten();return tuple(sorted(co.Counter(diff).items()))
 def prod(self,v,t):
  v=(v@self.base);t=(t@self.base);return np.array([self.digits[self.mul(int(x),int(y))] for x in v for y in t],dtype=np.int64)
 def covered(self,v,t):
  c=kernel(self.prod(v,t).T,self.q);k=len(c);codes=((self.rank1@c.T)%self.q)@(self.q**np.arange(k,dtype=np.int64));return len(np.unique(codes))==self.q**k,k,c
 def classify(self):
  orbits={}
  for v in subspaces2(self.q):
   v=np.array(v);o=self.orbit(v)
   if o not in orbits:orbits[o]=v
  print('orbits',len(orbits),flush=True)
  byspec=co.defaultdict(list)
  for o,v in orbits.items():byspec[self.spec(o)].append((o,v))
  print('multiplicities',co.Counter(len(xs) for xs in byspec.values()),flush=True)
  stat=co.Counter();details=[];rho5=0
  for i,(o,v) in enumerate(orbits.items()):
   spec=self.spec(o);s=len(rref(self.prod(v,v),self.q)[0]);sidon=max(x[1] for x in spec if x[0])==1
   dual=self.orbit(self.dual(v));out=[]
   for ot,t in byspec[spec]:
    cov,k,c=self.covered(v,t);out.append((ot==o,ot==dual,not cov,k));
   r=any(x[2] for x in out);rho5+=r;stat[(s,sidon,len(out),tuple(sorted((x[0],x[1],x[2],x[3]) for x in out)),r)]+=1
   esc=len({x%(self.q**3+1) for x in o})==len(o)
   assert r==(s==3 or (sidon and esc)), (o,s,sidon,esc,r)
   details.append((o,tuple(map(tuple,v)),s,sidon,dual,out,r))
  print('rho5',rho5,'stats',stat,flush=True)
  import pickle
  pickle.dump(details,open(f'/tmp/a48-club/rho/q{self.q}.pkl','wb'))

if __name__=='__main__':
 for q in map(int,sys.argv[1:]):Field(q).classify()
