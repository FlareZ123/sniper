from itertools import combinations,product
from math import factorial
from collections import defaultdict, Counter
from functools import lru_cache

@lru_cache(None)
def moves(c):
 n=len(c); q=[]; x=0
 for a in c: x=max(0,x+a-1);q.append(x)
 q += list(range(x-1,-1,-1))
 h=max((i for i,a in enumerate(c) if a==1),default=-1)
 out=[]
 for j,a in enumerate(c):
  if j==h or a==2 and j>h:
   b=next(i for i in range(j,len(q)) if q[i]==0)
   out.append((b-j,j,b,c[:j]+(a-1,)+c[j+1:]))
 return tuple(out)

def paths(c):
 if not any(c): yield (),(),();return
 for d,j,b,nc in moves(c):
  for w,l,ep in paths(nc):yield (d,)+w,(j,)+l,(b,)+ep

def shifted(c):
 q=[];x=0
 for a in c:x=max(0,x+a-1);q.append(x)
 odd=[a==2 or a==1 and q[j]%2 for j,a in enumerate(c)]
 return [a-int(odd[j])+int(odd[j-1] if j else 0) for j,a in enumerate(c)]+[int(odd[-1]) if c else 0]
def profile(c):
 q=[];x=0
 for a in c:x=max(0,x+a-1);q.append(x)
 return q+list(range(x-1,-1,-1))+[0]

@lru_cache(None)
def norm(c):
 for d,j,b,z in reversed(moves(c)):
  if d<2:
   if c[j]==2:z=z[:j]+(0,)+z[j+1:]
   return norm(z)
 return c
@lru_cache(None)
def layouts(c,w):
 c=norm(c)
 if not w:return ((),) if not any(c) else ()
 return tuple(((j,d),)+tail for d,j,b,nc in moves(c) if d==w[0] for tail in layouts(nc,w[1:]))

def count_layout(c,w,H):
 n=len(c);N=len(w)
 B=tuple(j for j,v in enumerate(c) if v==2 and j not in {i for i,d in H}); b=len(B)
 unit=[i for i,d in enumerate(w) if d==1]
 if len(unit)<b:return 0,0,0
 upper=exact=raw=0
 for opening in combinations(unit,b):
  op=set(opening); L=list(c); stack=[(j,None) for j,a in enumerate(c) if a==1]
  hid=0;ok=True;vcount=0
  known=[None]*N; parents=[]; lo=[];hi=[]; Vtime=[]
  for t,d in enumerate(w):
   if d>=2:
    j,dd=H[hid];hid+=1;assert dd==d
    if L[j]==2:
     for k,v in stack:
      if v is None:
       if k>=j:ok=False;break
      else:hi[v]=min(hi[v],j)
     if not ok:break
     L[j]=1;stack.append((j,None));known[t]=j
    elif L[j]==1:
     if not stack or stack[-1]!=(j,None):ok=False;break
     L[j]=0;stack.pop();known[t]=j
    else:ok=False;break
   elif d==1 and t in op:
    lower=max([k for k,v in stack if v is None]+[-1]);anc=[v for k,v in stack if v is not None]
    v=vcount;vcount+=1
    lo.append(lower);hi.append(n);parents.append(sum(1<<p for p in anc));Vtime.append(t)
    stack.append((None,v))
   else:
    if not stack:ok=False;break
    k,v=stack.pop()
    if v is None:
     known[t]=k;L[k]=0
    elif d!=0:ok=False;break
  if not ok or stack or vcount!=b or hid!=len(H):continue
  endpoints={}
  for t,j in enumerate(known):
   if j is None:continue
   d=w[t];end=j+d
   if end in endpoints:ok=False;break
   endpoints[end]=t
  if not ok or any(j in endpoints or j+1 in endpoints for j in B) or any(y==x+1 for x,y in zip(B,B[1:])):continue
  oddtime={j:t for t,j in enumerate(known) if j is not None and w[t]%2}
  R=profile(shifted(c))
  clear=[0 if x==0 else None for x in R]
  for t,j in enumerate(known):
   if j is None:continue
   d=w[t];s=j+(d%2);end=j+d
   if R[end]!=0 or oddtime.get(end,-1)>=t or any(R[k]<=0 for k in range(s,end)):
    ok=False;break
   for k in range(s,end):
    R[k]-=1
    if R[k]==0:clear[k]=t+1
  if not ok or any(R):continue
  releases=[max(clear[j],clear[j+1],oddtime.get(j+1,-1)+1) for j in B]
  allowed=[sum(1<<v for v in range(b) if lo[v]<j<hi[v] and releases[k]<=Vtime[v]) for k,j in enumerate(B)]
  raw+=factorial(b)
  dp={0:1}; dp2={0:1}
  for a in allowed:
   new=defaultdict(int);new2=defaultdict(int)
   for mask,cnt in dp.items():
    av=a&~mask
    while av:
     q=av&-av;av-=q;new[mask|q]+=cnt
   for mask,cnt in dp2.items():
    av=a&~mask
    while av:
     q=av&-av;av-=q;v=q.bit_length()-1
     if parents[v]&~mask==0:new2[mask|q]+=cnt
   dp=new;dp2=new2
  upper+=dp.get((1<<b)-1,0);exact+=dp2.get((1<<b)-1,0)
 return raw,upper,exact

def count(c,w):
 x=[0,0,0]
 for H in layouts(c,tuple(d for d in w if d>=2)):
  y=count_layout(c,w,H)
  for i in range(3):x[i]+=y[i]
 return x

if __name__=='__main__':
 c=(0,2,2,1,0,2,2,0,0,2,2);w=(10,2,1,3,0,2,1,1,0,1,0,1,0)
 assert count(c,w)==[36,36,36]
 assert count((2,0,2,2),(1,2,1,0,1,0))==[4,1,1]
 for n in range(1,8):
  N=0;fail=None
  for c in product(range(3),repeat=n):
   p=sum(c)-profile(c)[n-1];h=(p+1)//2;cap=factorial(h)
   ww=Counter(w for w,_,_ in paths(c))
   for w,f in ww.items():
    a,b,k=count(c,w)
    assert k==f,(c,w,f,a,b,k)
    if b>cap and fail is None:fail=(c,w,a,b,k,cap)
    N+=1
  print(n,N,'permanent-bound fail',fail,flush=True)
  if fail:break
