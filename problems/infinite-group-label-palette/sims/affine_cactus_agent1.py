"""Experimental finite ray-invariant lower tables for robust cactus palettes."""
import itertools as it, collections as co, math, sys

def bits(n):
 while n:
  l=n&-n;yield l.bit_length()-1;n-=l

def sub(F,G):return all(f&~g==0 for f,g in zip(F,G))
def addmin(L,F):
 if any(sub(G,F) for G in L):return False
 L[:]=[G for G in L if not sub(F,G)];L.append(F);return True

def contains(L,F):return any(sub(G,F) for G in L)

def cross(u,v):return (u[1]*v[2]-u[2]*v[1],u[2]*v[0]-u[0]*v[2],u[0]*v[1]-u[1]*v[0])
def dot(u,v):return sum(a*b for a,b in zip(u,v))
def gcdvec(v):return math.gcd(*v)
def primes(n):
 out=[];p=2
 while p*p<=n:
  if n%p==0:
   out.append(p)
   while n%p==0:n//=p
  p+=1
 if n>1:out.append(n)
 return out

def plus(u,v):return tuple(a+b for a,b in zip(u,v))
def minus(u,v):return tuple(a-b for a,b in zip(u,v))

class Inv:
 def __init__(self,K,L,I,D,M):
  self.K=K;self.L=L;self.I=I;self.D=D;self.M=M;self.types=list(range(D+1+M))
  self.edges=[(1,0,0),(0,1,0),(0,0,1)]
  self.rays=[(0,0,0)]+self.edges+[tuple(int(j!=i) for j in range(3)) for i in range(3)]
  self.dirs=[[]]+[[x] for x in self.rays[1:]]+[[self.edges[j] for j in range(3) if j!=i] for i in range(3)]
  self.targets=[] # (degree type, ray index, invariant, representative profile)
  for d in range(D+1):
   for a in range(d+1):
    for b in range(d-a+1):
     p=(a,b,d-a-b);self.targets.append((d,0,p,p))
  for t in range(M):
   typ=D+1+t;d=D+1+(t-(D+1))%M
   for i in range(3):
    j,k=[x for x in range(3) if x!=i]
    for a,b in it.product(range(K+1),repeat=2):
     p=[0]*3;p[j]=a;p[k]=b;p[i]=d-a-b
     self.targets.append((typ,1+i,(a,b),tuple(p)))
    for a in range(K+1):
     for s in range(-L,L+1):
      for b in range(M):
       if (a+2*b-s-d)%M:continue
       p=[0]*3;p[i]=a;p[j]=b;p[k]=b-s
       self.targets.append((typ,4+i,(a,s,b),tuple(p)))
    for a,b in it.product(range(K+1),range(M)):
     p=[0]*3;p[i]=a;p[j]=b;p[k]=d-a-b
     self.targets.append((typ,7+i,(a,b),tuple(p)))
  self.N=len(self.targets)
  self.vals=[[(a,b,c) for a in range(D+1) for b in range(D-a+1) for c in range(D-a-b+1)]]+ [list(it.product(range(K+1),repeat=2))]*3+[list(it.product(range(K+1),range(-I,I+1),range(M)))]*3+[list(it.product(range(K+1),range(M)))]*3
  self.vi=[{v:i for i,v in enumerate(V)} for V in self.vals]
  self.row_masks=[]
  for d,r,q,p in self.targets:
   if r==0 or r<=3:self.row_masks.append(sum(1<<j for j,u in enumerate(self.vals[r]) if all(x<=y for x,y in zip(u,q))))
   else:self.row_masks.append(sum(1<<j for j,u in enumerate(self.vals[r]) if u[0]<=q[0]))
  self.R0=tuple(self.bit(r,(0,)*len(q)) for _,r,q,_ in self.targets)
  self.adj=[sum(1<<j for j,Q in enumerate(self.targets) if self.good(P,Q)) for P in self.targets]
  self.premask={}
  for k in range(3):
   for ports in it.combinations_with_replacement(range(3),k):
    v=tuple(ports.count(i) for i in range(3))
    for h in self.types:self.premask[h,ports]=tuple(self.bit(r,self.subval(r,q,self.proj(r,v))) if d==self.adddeg(h,k) else 0 for d,r,q,p in self.targets)
  self.portmask={(x,y):tuple(self.bit(r,self.proj(r,plus(self.edges[x],self.edges[y]))) for _,r,_,_ in self.targets) for x,y in it.product(range(3),repeat=2)}
  self.edgemask=[tuple(self.bit(r,self.proj(r,v)) for _,r,_,_ in self.targets) for v in self.edges]
  self.A={};self.B={};self.T={};self.C={};self.P={};self.F={};self.S={}
  print('N',self.N,'vals',[len(x) for x in self.vals],flush=True)
 def adddeg(self,d,k):
  if d<=self.D and d+k<=self.D:return d+k
  return self.D+1+((d if d<=self.D else d-self.D-1)+k)%self.M
 def proj(self,r,p):
  if r==0:return p
  i=(r-1)%3;j,k=[x for x in range(3) if x!=i]
  if r<=3:return (p[j],p[k])
  if r<=6:return (p[i],p[j]-p[k],p[j]%self.M)
  return (p[i],p[j]%self.M)
 def subval(self,r,u,v):
  a=minus(u,v)
  return a if r<=3 else (*a[:-1],a[-1]%self.M)
 def addval(self,r,u,v):
  a=plus(u,v)
  return a if r<=3 else (*a[:-1],a[-1]%self.M)
 def good(self,P,Q):
  d,r,_,p=P;e,s,_,q=Q;v=minus(p,q)
  dirs=self.dirs[r]+self.dirs[s]
  if not dirs:return gcdvec(v)==1
  a=dirs[0];n=next((cross(a,b) for b in dirs[1:] if cross(a,b)!=(0,0,0)),None)
  if n is None:z=gcdvec(cross(v,a))
  else:
   if any(dot(n,b) for b in dirs):return False
   z=abs(dot(n,v))
  if z==0:return False
  for l in primes(z):
   if self.M%l:return False
   if all(x%l==0 for x in v):return False
  return True
 def bit(self,r,v):return 1<<self.vi[r][v] if v in self.vi[r] else 0
 def addmask(self,r,m,n):
  k=(r,m,n)
  if k not in self.S:
   v=0
   for i in bits(m):
    s=self.vals[r][i]
    for j in bits(n):v|=self.bit(r,self.addval(r,s,self.vals[r][j]))
   self.S[k]=v
  return self.S[k]
 def add(self,F,G):
  k=(F,G)
  if k not in self.A:self.A[k]=tuple(self.addmask(r,m,n)&mask for (_,r,_,_),m,n,mask in zip(self.targets,F,G,self.row_masks))
  return self.A[k]
 def feasible(self,h,F,ports):
  ports=tuple(sorted(ports));k=(h,F,ports)
  if k not in self.F:self.F[k]=sum(1<<i for i,(m,n) in enumerate(zip(F,self.premask[h,ports])) if m&n)
  return self.F[k]
 def accept(self,h,F):return bool(self.feasible(h,F,()))
 def bridge(self,h,F):
  k=(h,F)
  if k not in self.B:
   L=[self.feasible(h,F,(x,)) for x in range(3)]
   out=[]
   for i,a in enumerate(self.adj):
    m=0
    for j in range(3):
     if a&L[j]:m|=self.edgemask[j][i]
    out.append(m&self.row_masks[i])
   self.B[k]=tuple(out)
  return self.B[k]
 def trans(self,h,F):
  k=(h,F)
  if k not in self.T:
   L={(x,y):self.feasible(h,F,(x,y)) for x,y in it.product(range(3),repeat=2)}
   self.T[k]=tuple(sum((a&L[x,y])<<(y*self.N) for y in range(3)) for x in range(3) for a in self.adj)
  return self.T[k]
 def product(self,A,B):
  # Cache individual Boolean row images for each right factor, not entire products.
  cache=self.P.setdefault(B,{0:0});out=[]
  for row in A:
   v=cache.get(row)
   if v is None:
    v=0
    for j in bits(row):v|=B[j]
    cache[row]=v
   out.append(v)
  return tuple(out)
 def close(self,T):
  if T not in self.C:
   out=[]
   for i,a in enumerate(self.adj):
    m=0
    for x in range(3):
     for y in range(3):
      if T[x*self.N+i]&(a<<(y*self.N)):m|=self.portmask[x,y][i]
    out.append(m&self.row_masks[i])
   self.C[T]=tuple(out)
  return self.C[T]

def roots(inv,B):
 TMAX=inv.TMAX
 R=co.defaultdict(list);R[0,0,0]=[inv.R0];queue=co.deque([(0,0,0,inv.R0,())]);
 while queue:
  h,s,t,F,path=queue.popleft()
  if F not in R[h,s,t]:continue
  for (e,bs),Gs in B.items():
   hp,sp,tp=inv.adddeg(h,e),min(2,s+bs),t+int(e==2)
   if tp>TMAX:continue
   for i,G in enumerate(Gs):
    H=inv.add(F,G)
    if sp==2 and not inv.accept(hp,H):print('FAIL accept',hp,sp,path+((e,bs,i),),flush=True);return None
    if addmin(R[hp,sp,tp],H):queue.append((hp,sp,tp,H,path+((e,bs,i),)))
 return R

def derive(inv,R):
 B=co.defaultdict(list);T=[]
 for (h,s,t),Fs in R.items():
  for F in Fs:
   addmin(B[1,min(2,s+1)],inv.bridge(h,F))
   if t<inv.TMAX:addmin(T,inv.trans(h,F))
 return dict(B),T

def walks(inv,T,W):
 groups=co.defaultdict(list)
 def end(A):
  for x in A:
   if x:return inv.targets[((x&-x).bit_length()-1)%inv.N][0]
  return -1
 for A in W:addmin(groups[end(A)],A)
 for A in T:
  for B in T:addmin(groups[end(B)],inv.product(A,B))
 queue=co.deque((d,A) for d,L in groups.items() for A in L);seen=set()
 while queue:
  d,A=queue.popleft()
  if A in seen:continue
  seen.add(A)
  if A not in groups[d]:continue
  for B in T:
   G=inv.product(A,B);e=end(B)
   if addmin(groups[e],G):queue.append((e,G))
  if len(seen)%500==0:print("walks",len(seen),sum(map(len,groups.values())),len(queue),flush=True)
 return [A for L in groups.values() for A in L]
def run(K,L,I,D,M,TMAX):
 inv=Inv(K,L,I,D,M);inv.TMAX=TMAX;B={(1,1):[inv.bridge(0,inv.R0)]};W0=[]
 for i in range(20):
  R=roots(inv,B)
  if R is None:return
  Bnew,T=derive(inv,R)
  print('derive',i,'R',[(k,len(v)) for k,v in R.items()],'B',[(k,len(v)) for k,v in Bnew.items()],'T',len(T),flush=True)
  W0=walks(inv,T,W0);C=[]
  for A in W0:addmin(C,inv.close(A))
  Bnew[2,2]=C
  for k,Fs in B.items():
   for F in Fs:addmin(Bnew.setdefault(k,[]),F)
  print('W',len(W0),'Bnew',[(k,len(v)) for k,v in Bnew.items()],flush=True)
  if all(set(Bnew.get(k,[]))==set(B.get(k,[])) for k in set(B)|set(Bnew)):
   print('CLOSED',flush=True);return inv,Bnew,R,T,W0
  B=Bnew
def verify(inv,B,R,T,W):
 c=co.Counter()
 assert contains(R[0,0,0],inv.R0)
 for (h,s,t),Fs in R.items():
  for F in Fs:
   if s==2:assert inv.accept(h,F);c['accept']+=1
   assert contains(B[1,min(2,s+1)],inv.bridge(h,F));c['bridge']+=1
   if t<inv.TMAX:assert contains(T,inv.trans(h,F));c['transition']+=1
   for (e,bs),Gs in B.items():
    tp=t+int(e==2)
    if tp>inv.TMAX:continue
    hp,sp=inv.adddeg(h,e),min(2,s+bs)
    for G in Gs:
     assert contains(R[hp,sp,tp],inv.add(F,G));c['sum']+=1
 def end(A):
  for x in A:
   if x:return inv.targets[((x&-x).bit_length()-1)%inv.N][0]
  return -1
 groups=co.defaultdict(list)
 for A in W:groups[end(A)].append(A)
 def covered(A):return contains(groups[end(A)],A) or contains(groups[-1],A)
 for A in T:
  for D in T:
   assert covered(inv.product(A,D));c['two-step']+=1
 for A in W:
  assert contains(B[2,2],inv.close(A));c['cycle']+=1
  for D in T:
   assert covered(inv.product(A,D));c['extend']+=1
 print('VERIFIED',dict(c),'R',sum(map(len,R.values())),'B',sum(map(len,B.values())),'T',len(T),'W',len(W),flush=True)
if __name__=='__main__':
 result=run(*map(int,sys.argv[1:]))
 if result:verify(*result)

