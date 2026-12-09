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
    yield [[1]+[0]*n,[0]+rows[0],[0]+rows[1]]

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
 def __init__(self,q,m):
  self.q=q;self.m=m;self.Q=q**m;self.N=(self.Q-1)//(q-1);self.base=q**np.arange(m,dtype=np.int64);self.digits=(np.arange(self.Q)[:,None]//self.base)%q
  # Exact primitive polynomial test by modular powering. If X has order Q-1,
  # its powers exhaust the nonzero ring elements, proving the ring is a field.
  fac=prime_factors(self.Q-1)
  def mul_poly(a,b,coeff):
   z=[0]*(2*m-1)
   for i in range(m):
    for j in range(m):z[i+j]+=a[i]*b[j]
   for i in range(2*m-2,m-1,-1):
    h=z[i]%q
    if h:
     for j in range(m):z[i-m+j]-=h*coeff[j]
   return tuple(t%q for t in z[:m])
  one=(1,)+(0,)*(m-1);x=(0,1)+(0,)*(m-2)
  def pow_poly(n,coeff):
   a=x;b=one
   while n:
    if n&1:b=mul_poly(b,a,coeff)
    a=mul_poly(a,a,coeff);n//=2
   return b
  for coeff in it.product(range(q),repeat=m):
   if not coeff[0]:continue
   if pow_poly(self.Q-1,coeff)!=one or any(pow_poly((self.Q-1)//p,coeff)==one for p in fac):continue
   self.coeff=np.array(coeff,dtype=np.int64);a=1;pows=[]
   for _ in range(self.Q-1):
    pows.append(a);d=self.digits[a];z=np.r_[0,d[:-1]]-d[-1]*self.coeff;a=int((z%q)@self.base)
   assert a==1 and len(set(pows))==self.Q-1 and 0 not in pows
   break
  else:raise ValueError('no primitive polynomial')
  self.pows=np.array(pows,dtype=np.int64);self.logs=np.full(self.Q,-1,dtype=np.int64);self.logs[self.pows]=np.arange(self.Q-1);print('field',q,m,'polynomial',coeff,flush=True)
  self.coef=np.array(list(it.product(range(q),repeat=3)),dtype=np.int64);self.proj=self.coef[np.array([any(x) and next(t for t in x if t)==1 for x in self.coef])]
  self.rank1=np.array([np.outer(x,y).flatten() for x in self.proj for y in self.coef],dtype=np.int64)
  self.trvec=np.array([self.trace(q**i) for i in range(m)])
  self.traceMat=np.array([[self.trace(self.mul(q**i,q**j)) for j in range(m)] for i in range(m)])
 def mul(self,a,b):return int(self.pows[(self.logs[a]+self.logs[b])%(self.Q-1)]) if a and b else 0
 def trace(self,a):
  if not a:return 0
  z=self.digits[self.pows[(self.logs[a]*self.q**np.arange(self.m,dtype=np.int64))%(self.Q-1)]].sum(axis=0)%self.q
  assert not np.any(z[1:]);return z[0]
 def dual(self,v):return kernel(v@self.traceMat,self.q)
 def orbit(self,v):
  x=self.logs[((self.proj@v)%self.q)@self.base]%self.N
  return min(tuple(np.sort((x-a)%self.N)) for a in x)
 def spec(self,orb):
  x=np.array(orb);diff=((x[:,None]-x[None,:])%self.N).flatten();return tuple(sorted(co.Counter(diff).items()))
 def prod(self,v,t):
  v=(v@self.base);t=(t@self.base);return np.array([self.digits[self.mul(int(x),int(y))] for x in v for y in t],dtype=np.int64)
 def missed(self,v,t):
  c=kernel(self.prod(v,t).T,self.q);k=len(c)
  codes=((self.rank1@c.T)%self.q)@(self.q**np.arange(k,dtype=np.int64))
  return self.q**k-len(np.unique(codes)),k
 def classify(self):
  q,m=self.q,self.m
  orbits={}
  for v in subspaces2(q,m-1):
   v=np.array(v);o=self.orbit(v)
   if o not in orbits:orbits[o]=v
  # Orbit representatives exhaust all three-spaces up to K* by scaling
  # a nonzero vector to 1; RREF enumeration is over K/F.
  print('orbits',len(orbits),flush=True)
  byspec=co.defaultdict(list)
  for o,v in orbits.items():byspec[self.spec(o)].append((o,v))
  print('profile multiplicities',co.Counter(len(xs) for xs in byspec.values()),flush=True)
  stat=co.Counter()
  def is_subfield(d,o):
   return m%d==0 and all(x%((self.Q-1)//(q**d-1))==0 for x in o)
  for o,v in orbits.items():
   spec=self.spec(o);sidon=max(n for d,n in spec if d!=0)==1
   sub3=is_subfield(3,o);sub4=is_subfield(4,o);sub6=is_subfield(6,o)
   scattered=m%3==0 and len({x%((self.Q-1)//(q**3-1)) for x in o})==len(o)
   typ=3 if sub3 else (4 if sub4 else (6 if sub6 and sidon and scattered else 0))
   actual=[]
   # Exact matching-profile criterion proved in manuscript. No theorem
   # about the shapes of the spaces or the count of missed syndromes is used.
   for ot,t in byspec[spec]:
    n,k=self.missed(v,t)
    if n:actual.append((ot==o,n,k))
   if typ==0:assert not actual,(q,m,o,actual)
   else:
    exp={3:(q**3-1)*(q**3-q**2-q),4:(q-1)*(1+((q+1)*(q-2)//2)*(q*q+1)),6:q-1}[typ]
    assert len(actual)==1 and actual[0][1:]==(exp,9-typ if typ!=6 else 4),(q,m,o,typ,actual,exp)
    if typ!=6:assert actual[0][0]
   stat[typ]+=1
  exp3=int(m%3==0);exp4=int(m%4==0);exp6=int(m%6==0)*(q**4-2*q**3+(q%2))
  assert (stat[3],stat[4],stat[6])==(exp3,exp4,exp6),(stat,exp3,exp4,exp6)
  print('PASS q,m',q,m,'classification',dict(stat),flush=True)

if __name__=='__main__':
 for pair in sys.argv[1:]:
  q,m=map(int,pair.split(','));Field(q,m).classify()
