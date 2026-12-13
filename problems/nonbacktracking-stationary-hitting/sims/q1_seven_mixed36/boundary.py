"""Seven-spoke exact boundary gate. No bound on hidden order."""
from fractions import Fraction as F
from itertools import combinations_with_replacement,permutations,product
from functools import lru_cache
from collections import Counter

@lru_cache(None)
def h(b,r):return 1/(1-F(1,b)-F(1,r))
@lru_cache(None)
def f(b,r):
 c=h(b,r);return c-c*c/(r*h(r,3))
@lru_cache(None)
def f1(b,r):return 1/(1-F(1,b)-F(1,3*(r-1)))
def phi(b):return F(1,b)-F(1,b*b)

def inv(A):
 n=len(A);U=[list(row)+[F(int(i==j)) for j in range(n)] for i,row in enumerate(A)]
 for i in range(n):
  k=next(k for k in range(i,n) if U[k][i]);U[i],U[k]=U[k],U[i];p=U[i][i];U[i]=[x/p for x in U[i]]
  for k in range(n):
   if k==i or not U[k][i]:continue
   p=U[k][i];U[k]=[x-p*y for x,y in zip(U[k],U[i])]
 return [row[n:] for row in U]

def profiles(d):
 a=F(1,d)
 bs=[b for b in range(3,d) if d*(2*b-8)<21*(b-1)]
 for b in combinations_with_replacement(bs,7):
  if b[0]==b[-1]==3 and d>=42:continue
  if b[-1]==4 and b.count(4)==1 and d>=80:continue
  R=[1-a-F(1,x) for x in b];c=[1/x for x in R];C=sum(c)
  if any(a+F(1,x)<=1/(C-ci)+(F(2,3)-F(1,x))/(x-1) for x,ci in zip(b,c)):continue
  diag=[ri*(1-ri)-1/C for ri in R]
  if min(diag)<=0:continue
  kmin=[(1-ci/C)**2/gi-ci+ci*ci/C for ci,gi in zip(c,diag)]
  if any(k>=(x-1)*h(x,3) for k,x in zip(kmin,b)):continue
  z=phi(d)+(1-F(14,d))/C
  if any(phi(x)<=z for x in b):continue
  fmax=[f1(x,3) for x in b]
  ok=True
  for i,x in enumerate(b):
   opts=[fmax[i]]*(x-1)
   for j,y in enumerate(b):
    if i!=j:opts.extend([h(x,y)]*(min(x-1,y-1) if x==y and x!=3 else 1))
   if sum(sorted(opts,reverse=True)[:x-1])<=kmin[i]:ok=False;break
  if ok:yield b,R,c,C,diag,kmin,fmax

def run(d):
 stats=Counter();survivors=[];a=F(1,d);R3=F(2,3)-a
 for b,R,c,C,diag,kmin,fmax in profiles(d):
  base=[(x-1)*fmax[i] for i,x in enumerate(b)]
  gains=[[h(b[i],b[j])-fmax[i] if i!=j else F(0) for j in range(7)] for i in range(7)]
  allowed_hidden=[r for r in range(3,d) if phi(r)>phi(d)+(1-F(14,d))/C]
  def maxmult(i,j):return 1 if b[i]!=b[j] or b[i]==3 else min(b[i]-1,b[j]-1)
  @lru_cache(None)
  def mu(r,e,s,f0):
   T=F(2,3)-F(1,r);V=F(2,3)-F(1,s)
   return r*(F(1,3)+e*(T+R3)-R3*T*f0/V)
  @lru_cache(None)
  def local_cubic(direct):
   if not direct:return None
   r,e=direct[0]
   if len(direct)==2:
    s,f0=direct[1];u=mu(r,e,s,f0)
    opts=[(s,f0,u)] if u==mu(s,f0,r,e) else []
   else:
    opts=[(s,f0,mu(r,e,s,f0)) for s in allowed_hidden for f0 in ((1,2) if s==3 else (1,))]
   ans=set()
   for s,f0,u in opts:
    if u<=0 or (d*u).denominator!=1 or (7*u).denominator!=1 or 14*u<sum(b)+7:continue
    m=int(d*u);eps=1/F(m)
    if len(direct)==1:
     T=F(2,3)-F(1,s);V=F(2,3)-F(1,r)
     g=R3*(1-R3-eps)+T*(1-R3-T)-eps*T*(1+f0+R3*(f0/T-e/V))
     if g<1/C+1/(s*h(s,3)) or g*(1-F(14,d)+7*eps)>phi(s)-phi(d):continue
    ans.add(m)
   return frozenset(ans)
  def sat_m(i):
   T=sum(arr[i][j]*h(b[i],b[j])*(F(1,b[i])-F(1,b[j])) for j in range(7) if arr[i][j]);L=sum(arr[i][j]*lab[i][j] for j in range(7))
   if T==1:return set()
   u=F(2+L-T,2*(1-T))
   if u<=0 or (d*u).denominator!=1 or (7*u).denominator!=1 or 14*u<sum(b)+7:return set()
   return {int(d*u)}
  def intersect(M,N):return N if M is None else M if N is None else M&N
  def filter_m(M):
   if M is None:return M
   return frozenset(m for m in M if all(R[i]*(1-R[i]-F(1,m))>=1/C+(1-c[i]/C)**2/(c[i]+cap[i]-c[i]*c[i]/C) for i in range(7)))
  uniform_cubic=b[0]==b[-1]==3
  direct_cubic_allowed=not uniform_cubic or d in (14,21)
  arr=[[0]*7 for i in range(7)];lab=[[0]*7 for i in range(7)];left=[x-1 for x in b];cap=base.copy()
  def walk(i,j,M):
   if i==7:
    seen=set()
    for i0 in range(7):
     if i0 in seen:continue
     st=[i0];comp={i0}
     while st:
      x=st.pop()
      for y in range(7):
       if arr[x][y] and y not in comp:comp.add(y);st.append(y)
     seen|=comp
     if len(comp)<7 and all(left[x]==0 for x in comp):return
    lengths=7+sum(arr[i][j]*lab[i][j] for i in range(7) for j in range(i+1,7))+sum(left)
    if M is not None:
     M=frozenset(m for m in M if 7*m>=d*lengths and (sum(left)>0 or 7*m==d*lengths))
     if not M:return
     M=filter_m(M)
     if not M:return
    stats['resid']+=1;survivors.append((b,tuple(tuple(row) for row in arr),tuple(tuple(row) for row in lab),M));return
   if j>=7:
    if cap[i]<=kmin[i]:return
    if b[i]==3:
     direct=tuple(sorted((b[k],lab[i][k]) for k in range(7) if arr[i][k]))
     M=intersect(M,local_cubic(direct))
     if M is not None and not M:return
    if left[i]==0:
     M=intersect(M,sat_m(i))
     if M is not None and not M:return
    if M is not None:
     M=frozenset(m for m in M if R[i]*(1-R[i]-F(1,m))>=1/C+(1-c[i]/C)**2/(c[i]+cap[i]-c[i]*c[i]/C))
     if not M:return
    walk(i+1,i+2,M);return
   gs=[]
   for k in range(j,7):
    n=min(left[i],left[k],maxmult(i,k))
    if gains[i][k]>0:gs.extend([gains[i][k]]*n)
   gs.sort(reverse=True)
   if cap[i]+sum(gs[:left[i]])<=kmin[i]:return
   n=min(left[i],left[j],maxmult(i,j))
   if not direct_cubic_allowed or uniform_cubic and (sum(arr[i]) or sum(arr[j])):n=0
   for w in range(n+1):
    left[i]-=w;left[j]-=w;cap[i]+=w*gains[i][j];cap[j]+=w*gains[j][i];arr[i][j]=arr[j][i]=w
    for e in ((0,) if w==0 else (2,) if w>1 else (1,2) if b[i]==b[j] else (1,)):
     if any(b[k]==b[j] and all((arr[t][k],lab[t][k])==(arr[t][j],lab[t][j]) for t in range(i)) and 3*arr[i][k]+lab[i][k]>3*w+e for k in range(i+1,j)):continue
     if uniform_cubic and w and e!=2:continue
     lab[i][j]=lab[j][i]=e;walk(i,j+1,M)
    left[i]+=w;left[j]+=w;cap[i]-=w*gains[i][j];cap[j]-=w*gains[j][i];arr[i][j]=arr[j][i]=lab[i][j]=lab[j][i]=0
  walk(0,1,None)
 return survivors

@lru_cache(None)
def perms(b):
 blocks=[[i for i in range(len(b)) if b[i]==r] for r in sorted(set(b))]
 return [tuple(i for block in p for i in block) for p in product(*(list(permutations(block)) for block in blocks))]
def canonical(b,w,l):
 key=tuple(w[i][j]*3+l[i][j] for i in range(7) for j in range(i+1,7))
 return all(key<=tuple(w[p[i]][p[j]]*3+l[p[i]][p[j]] for i in range(7) for j in range(i+1,7)) for p in perms(b))

def short_gate(d,b,w,l,M):
 a=F(1,d);R=[1-a-F(1,x) for x in b];c=[1/r for r in R]
 left=[b[i]-1-sum(w[i]) for i in range(7)];s=[left[i]*h(b[i],3) for i in range(7)];S=sum(s)
 A=[[F(0)]*7 for _ in range(7)]
 for i in range(7):
  A[i][i]=c[i]+sum(w[i][j]*h(b[i],b[j]) for j in range(7) if w[i][j])+s[i]
  for j in range(7):
   if i!=j and w[i][j]:A[i][j]=-w[i][j]*h(b[i],b[j])
 if S:
  for i in range(7):
   for j in range(7):A[i][j]-=s[i]*s[j]/S
 Q=inv(A)
 lengths=7+sum(w[i][j]*l[i][j] for i in range(7) for j in range(i+1,7))+sum(left)
 emax=F(7,d*lengths)
 for i in range(7):
  emax=min(emax,(R[i]*(1-R[i])-Q[i][i])/R[i])
  for j in range(i+1,7):
   if w[i][j]:
    rij=1-F(1,b[i])-F(1,b[j]);emax=min(emax,(rij*(1-rij)-Q[i][i]-Q[j][j]+2*Q[i][j])/(rij*l[i][j]))
 if emax<=0:return False
 es=[F(1,m) for m in M if F(1,m)<=emax] if M is not None else None
 if es==[]:return False
 def chk(lo,hi):
  for i in range(7):
   di=R[i]*(1-R[i]-lo)-Q[i][i]
   if di<0:return False
   for j in range(i+1,7):
    if not w[i][j]:continue
    dj=R[j]*(1-R[j]-lo)-Q[j][j]
    if dj<0:return False
    rij=1-F(1,b[i])-F(1,b[j]);g=(R[i]*(1-R[i])+R[j]*(1-R[j])-rij*(1-rij))/2-Q[i][j];k=(rij*l[i][j]-R[i]-R[j])/2
    x,y=sorted((g+k*lo,g+k*hi));v=F(0) if x<=0<=y else min(abs(x),abs(y))
    if v*v>di*dj:return False
  return True
 if es is not None:return any(chk(e,e) for e in es)
 return any(chk(emax*k/8,emax*(k+1)/8) for k in range(8))

def boundary(d):
 s=run(d);can=[x for x in s if canonical(*x[:3])];res=[x for x in can if short_gate(d,*x)]
 print('SEVEN',d,len(can),len(res),dict(Counter(x[0] for x in res)),flush=True);return res

if __name__=='__main__':
 import sys
 for d in map(int,sys.argv[1:]):boundary(d)
