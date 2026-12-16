from exponent27_agent4 import *
@lru_cache(None)
def derivedE(M,m,W):
 E=dict(higher(M,m,W));cap=localcaps(M,m,W)
 if cap:
  N,params=cap
  B=0
  for a,g,l in params:
   for t in range(m-a+1):
    Eout=m-a-t
    if Eout<0:continue
    if l and Eout>(0 if not t else g if t<=l else t*g//l):continue
    B=max(B,max(0,a-1)+Eout)
  E[N]=B
 return E

def profile_gen(total,cap,r,s,costmax,E,a,H):
 # descending counts with optimistic cheapest residue costs
 pr=[];pref=[0]
 for c in s:pref.append(pref[-1]+c)
 def rec(rem,cap,i,cost):
  if rem==0:
   if all(sum(max(0,x-H//N) for x in pr)+max(0,a-H//N)<=B for N,B in E.items() if N<=H):yield tuple(pr)
   return
  if not cap or i>=r-1 or rem>cap*(r-1-i):return
  q,x=divmod(rem,cap)
  if cost+cap*(pref[i+q]-pref[i])+(x*s[i+q] if x else 0)>=costmax:return
  for b in range(min(cap,rem),max(1,(rem+r-2-i)//(r-1-i))-1,-1):
   pr.append(b);yield from rec(rem-b,b,i+1,cost+b*s[i]);pr.pop()
 yield from rec(total,cap,0,0)

@lru_cache(None)
def context(M,m,r,W):
 H=M//r;E=derivedE(M,m,W);Ee=dict(higher(M,m,W));A=amax(M,H,m)
 R=3;rs=[]
 while R<H:
  cap=min([R]+[R//N+B for N,B in E.items() if N<=R]);rs.append((R,E.get(R,m),amax(M,R,m),cap));R*=3
 s=3;ps=[]
 while s<r:
  NN=H*s;cap=min([NN]+[NN//N+B for N,B in E.items() if N<=NN]);ps.append((s,amax(M,NN,m),cap));s*=3
 return H,E,A,rs,ps

def contradiction(M,m,r,W,a,pr):
 H,E,A,rs,ps=context(M,m,r,W);T=min(F(m),M);fa=F(a)
 # Try largest full bins, and trim the final selected bin if useful.
 rem=list(pr);g=0
 def check(g,rem,k,chosen):
  B=min(H,fa+g)
  for R,ER,ar,cap in rs:
   growth=max(g-ER,sum((n+R-1)//R-1 for n in chosen),0)
   bo=max((fa+R-1)//R,Q(max(0,a-ar),cap))
   B=min(B,R*(bo+growth))
  B=max(fa,B)
  if r*fa+(B-fa)*r<T:return False
  nz=sorted([x for x in rem if x],reverse=True);n=sum(nz)
  q=1+sum(F(sum(x>=l for x in nz))-1 for l in range(1,max(nz,default=0)+1))
  y=min(r,q)
  for s,ap,cap in ps:
   c=max(0,m-ap-2*k,n-sum(nz[:s-1]));L=min(cap,sum(nz[:s]))
   z=min(r,s*Q(c,max(1,L)));y=min(y,z)
  return r*fa+(B-fa)*y>=T
 if check(0,rem,0,[]):return True
 chosen=[]
 for i,x in enumerate(pr):
  if x<2:break
  rem[i]-=2
  # Any sub-bin size d produces growth d-1, always costs two copies.
  for d in range(x,1,-1):
   if check(g+d-1,rem,i+1,chosen+[d]):return True
  chosen.append(x);g+=x-1
 return False

@lru_cache(None)
def profile_floor(M,m,r,W,t=0):
 H,E,A,rs,ps=context(M,m,r,W);s=e.sorted_nonzero(r,t);costmax=cutoff(M,m)*(2 if t else 1);lowest=costmax;count=0
 cap=min([H]+[H//N+B for N,B in E.items() if N<=H])
 for a in range(A+1):
  for pr in profile_gen(m-a,cap,r,s,costmax,E,a,H):
   cost=sum(x*y for x,y in zip(pr,s))
   if cost>=lowest:continue
   count+=1
   if not contradiction(M,m,r,W,a,pr):lowest=cost
 return lowest


def weak_profiles(D,m):
 M=3**D;T=min(F(m),M);bad=[]
 for a in range(amax(M,3,m)+1):
  B=davenport(D-1)-a
  for n3 in range(min(B//2,(m-a)//3)+1):
   for n2 in range(min(B-2*n3,(m-a-3*n3)//2)+1):
    n1=m-a-3*n3-2*n2
    if n1+n2+n3>M//3-1 or n2+2*n3<=1:continue
    opts=[]
    if n3:opts.append((2,n1+1,n2,n3-1))
    if a and n2:opts.append((2,n1,n2-1,n3))
    if not a and n2>=2:opts.append((4,n1,n2-2,n3))
    if any(lift(M,m,b,a,3) and F(a)*(M//3)+(3-F(a))*min(M//3,1+sum(F(j)-1 for j in (x+y+z,y+z,z)))>=T for b,x,y,z in opts):continue
    bad.append((a,n1,n2,n3))
 return bad

def full9(M,m,b,a,small):
 T=min(F(m),M);N=9
 while N<M:
  A=amax(M,N,m)
  if N==9 and small:A=min(A,2)
  for aa in range(a,A+1):
   z=min(M//N,Q(m-aa-b,N))
   if max(F(a)*(M//9)+(9-F(a))*(N//9)*z,F(aa)*(M//N)+(N-F(aa))*z)<T:return False
  N*=3
 return True

def zero_free():
 def add(a,b):return 3*((a//3+b//3)%9)+(a%3+b%3)%3
 # Coordinatewise negation, not division of the negative encoding.
 def neg(a):return 3*((-(a//3))%9)+(-(a%3))%3
 nodes=0;best=0
 def dfs(start,X,n):
  nonlocal nodes,best
  nodes+=1;best=max(best,n);assert n<7
  for a in range(start,27):
   if neg(a) not in X:dfs(a+1,X|{add(x,a) for x in X},n+1)
 dfs(1,{0},0)
 assert best==6
 print('zero-sum-free C9 x C3: nodes',nodes,'maximum',best)

def weak():
 for D,m in [(5,30),(6,53)]:
  M=3**D;bad=weak_profiles(D,m);print('weak profiles',D,m,bad,flush=True)
  assert all(a==1 and n3>=(8 if D==5 else 14) for a,n1,n2,n3 in bad)
  if D==5:assert all(n2+n3>8 for a,n1,n2,n3 in bad)
  assert all(full9(M,m,2,a,False) for a in range(3,amax(M,9,m)+1))
  assert lift(M,m,2,1,3)
  assert all(full9(M,m,6,a,True) for a in (1,2))
 zero_free()

def certify_row(D,u,v,m):
 M=3**D;W=1;P=2;d=min(F(m)-1,M-1)
 z=test_row(D,M,m,u,v,W,P,True)
 if z!='bad':return z
 ts=types(D,u,v)
 Ls=[max(floor_cost(M,m,r,h,W,P,local=True),profile_floor(M,m,r,W) if r>=9 else 0) for r,h,n in ts]
 if all(e.exp_upper(L)*(M-1)**2<e.V or e.exp_upper(L)*d*(M-1)<e.V*(M-d) for L in Ls):return 'profile-max'
 mass=0
 for (r,h,n),L in zip(ts,Ls):
  units=[t for t in range(1,(r+1)//2) if gcd(t,r)==1]
  PP=[max(2*L,floor_cost(M,m,r,h,W,P,t,True),profile_floor(M,m,r,W,t) if r>=9 else 0) for t in units]
  U=max(2*sum(e.exp_upper(max(x,2*y-x),2*e.S) for y in PP) for x in [2*L]+[y for y in PP if y>=2*L]);mass+=n*U
 assert mass*d<e.V*(M-d),(D,u,v,m,mass*d,e.V*(M-d))
 return 'profile-orbit'

if __name__=='__main__':
 weak()
 residual=[(5,1,1,21),(5,1,1,22),(5,1,0,30),(5,1,1,30),(5,1,1,31),(6,1,1,38),(6,2,0,38),(6,2,0,39),(6,1,0,53),(6,1,1,53),(6,2,0,53)]
 for row in residual:print(row,certify_row(*row),flush=True)
 print('PASS: all eleven residual rows eliminated')
