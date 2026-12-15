from one_descent import *
from itertools import groupby
from collections import defaultdict

def runs(w):return tuple((a,len(list(g))) for a,g in groupby(w))
def cap(w,k):return ''.join(a*min(i,k) for a,i in runs(w))
def gen_cap(k):
 # enumerate allowed words whose runs have length <=k, via automata
 out=[]
 def rec(w,i,j,l):
  if w and not mono(w):out.append(w)
  for x in '01':
   if l==k and w[-1:]==x:continue
   a=i+(x=='111000'[i]);b=j+(x=='110100'[j]);
   if a<6 and b<6:rec(w+x,a,b,l+1 if w[-1:]==x else 1)
 rec('',0,0,0)
 return sorted(out,key=lambda w:(len(w),w))

class Local:
 def __init__(self,w,k=4):
  self.w=w;self.R=runs(w);self.n=len(self.R);self.k=k
  self.val=[x[1] for x in self.R];self.long=sum(1<<i for i,v in enumerate(self.val) if v==k)
  self.sums=[sum(self.val[i] for i in range(self.n) if m>>i&1) for m in range(1<<self.n)]
  self.zero=(0,)*self.n
  self.ones=[self.dec(self.zero,i) for i in range(self.n)]
  self.co=self.getco(self.zero);self.children=[self.getco(D) for D in self.co]
 def dec(self,D,i):return D[:i]+(D[i]+1,)+D[i+1:]
 def word(self,D):return norm(''.join(a*(l-D[i]) for i,(a,l) in enumerate(self.R)))
 def getco(self,D):
  d={}
  for i in range(self.n):
   if self.val[i]>D[i]:
    E=self.dec(D,i);d.setdefault(self.word(E),E)
  return list(d.values())
 @lru_cache(None)
 def delta(self,D):
  # n-LIS = min #1 before cut + #0 after
  return min(sum(l-D[i] for i,(a,l) in enumerate(self.R) if (i<j and a=='1')or(i>=j and a=='0')) for j in range(self.n+1))
 @lru_cache(None)
 def variants(self):
  idx=[i for i in range(self.n) if self.long>>i&1]
  return tuple(tuple(v+(bool(mask>>idx.index(i)&1) if i in idx else 0) for i,v in enumerate(self.val)) for mask in range(1<<len(idx)))
 @lru_cache(None)
 def deltaV(self,D,V):
  return min(sum(V[i]-D[i] for i,(a,l) in enumerate(self.R) if (i<j and a=='1')or(i>=j and a=='0')) for j in range(self.n+1))
 @lru_cache(None)
 def rects(self,D):
  ret=defaultdict(set)
  live=sum(1<<i for i in range(self.n) if self.val[i]>D[i]);x=live
  while x:
   a=[];m=[]
   for i in range(self.n):
    if x>>i&1:
     c=self.R[i][0]
     if a and a[-1]==c:m[-1]|=1<<i
     else:a.append(c);m.append(1<<i)
   s=''.join(a)
   if not mono(s):ret[s].add(tuple(m))
   x=(x-1)&live
  # prune masks coordinatewise contained in another
  ret={s:tuple(M for M in A if not any(M!=N and all(a&~b==0 for a,b in zip(M,N)) for N in A)) for s,A in ret.items()}
  return ret
 @lru_cache(None)
 def capacities(self,D,M):return tuple((m,self.sums[m]-sum(D[i] for i in range(self.n) if m>>i&1)) for m in M)
 def le(self,A,B):return not (A[0]&~B[0]&self.long) and A[1]<=B[1]
 @lru_cache(None)
 def rectcap(self,D):return {s:tuple(self.capacities(D,M) for M in L) for s,L in self.rects(D).items()}
 @lru_cache(None)
 def checks(self,j,i):
  # requirements (finite rectangle intersections) + monotone max common length
  A=self.rectcap(self.co[i]);B=self.rectcap(self.co[j]);req=[]
  for s in A.keys()&B.keys():
   for a in A[s]:
    for b in B[s]:
     req.append((s,a,b))
  return req,min(len(self.w)-1-self.delta(self.co[i]),len(self.w)-1-self.delta(self.co[j]))
 @lru_cache(None)
 def covermask(self,j,i):
  # Return masks of children that uniformly cover each requirement.
  req,L=self.checks(j,i);cl=self.children[j];r=[]
  for s,a,b in req:
   M=0
   for h,D in enumerate(cl):
    for c in self.rectcap(D).get(s,()):
     if all(self.le(x,z) or self.le(y,z) for x,y,z in zip(a,b,c)):
      M|=1<<h;break
   r.append(M)
  # Exact monotone-chain overlap for every type capped at five.
  # The permitted words have deletion distance <=3, also after further deletions.
  # A variable length >=5 remains >=3 after two deletions.  Hence any cut
  # whose cost changes has cost >=3; min cut costs are unchanged by capping.
  for V in self.variants():
   t=max(self.deltaV(self.co[i],V),self.deltaV(self.co[j],V))
   r.append(sum(1<<h for h,D in enumerate(cl) if self.deltaV(D,V)+1<=t))
  # each req must intersect old children; prune supersets
  rr=set(r)
  return tuple(x for x in rr if not any(y!=x and y&~x==0 for y in rr))
 def graph(self):
  c=self.co;n=len(c);N=1<<n
  # child order exactly co() of actual capped child, which may have merged runs.
  C=[tuple(self.word(D) for D in L) for L in self.children]
  # verify child order identities
  for j,D in enumerate(c):
   assert C[j]==co(self.word(D)),(self.w,D,C[j],co(self.word(D)))
  oldpair=[[0]*n for _ in range(n)]
  covpair=[[None]*n for _ in range(n)]
  G=[good(cap(self.word(D),3)) for D in c]
  for j,D in enumerate(c):
   for i,E in enumerate(c):
    if i==j:continue
    oldpair[j][i]=sum(1<<h for h,z in enumerate(C[j]) if z in down(self.word(E)))
    covpair[j][i]=self.covermask(j,i)
  edge=[0]*N
  for j in range(n):
   for S in range(N):
    if S>>j&1:continue
    old=0;ss=S
    while ss:
     b=ss&-ss;i=b.bit_length()-1;ss^=b;old|=oldpair[j][i]
    if old not in G[j]:continue
    if all(all(old&M for M in covpair[j][i]) for i in range(n) if S>>i&1):edge[S]|=1<<j
  reach=[False]*N;reach[0]=True
  for S in range(N):
   if reach[S]:
    x=edge[S]
    while x: b=x&-x;reach[S|b]=True;x^=b
  finish=[False]*N;finish[-1]=True
  for S in range(N-2,-1,-1):
   x=edge[S]
   while x:
    b=x&-x;x^=b
    if finish[S|b]:finish[S]=True;break
  return frozenset(S for S in range(N) if reach[S] and finish[S]),edge,oldpair,covpair

if __name__=='__main__':
 W=gen_cap(4);sh=int(sys.argv[1]) if len(sys.argv)>1 else 0;ns=int(sys.argv[2]) if len(sys.argv)>2 else 1;W=W[sh::ns];print('types',len(W),'maxlen',max(map(len,W)),flush=True);start=time.time();num=bad=0;fail=[]
 for w in W:
  if len(w)<=3:continue
  L=Local(w);G,edge,o,c=L.graph();target=good(cap(w,3));assert target,(w,"empty representative");num+=1
  if not target<=G:
   bad+=1;fail.append((w,len(target),len(G),len(target-G)))
   if bad<=20:print('BAD',fail[-1],flush=True)
  for name in ('delta','variants','deltaV','rects','capacities','rectcap','checks','covermask'):
   getattr(Local,name).cache_clear()
  if num%100==0:print('progress',num,bad,round(time.time()-start,2),flush=True)
 print('done',num,bad,fail[:50],flush=True);assert bad==0
