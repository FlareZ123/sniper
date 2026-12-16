#!/usr/bin/env python3
"""All-score donor-path coverage and weighted repairs for square rook graphs.
Arguments: n denominator active-profile-text masked-pair-executable output-base.
Requires floor(maxallow/denominator)=0. Pickles are local intermediate files,
not untrusted repository inputs.
"""
import sys,collections,subprocess,pickle,itertools,time,concurrent.futures
from functools import lru_cache
n=int(sys.argv[1]);den=int(sys.argv[2]);profiles=sys.argv[3];exe=sys.argv[4];outbase=sys.argv[5]
maxallow=(n-1)*(n*n//4);E0=maxallow//den;assert E0==0
NEG=-10**6;INF=10**6
@lru_cache(None)
def bal(w):
 T,b=divmod(w,n);T+=1
 return sum(max(0,T-i+(i>=n-b)) for i in range(n))
@lru_cache(131072)
def U(w,E=E0):
 assert E>=0
 T,b=divmod(w,n);T+=1; q=max(0,min(n,(n*T+b)//(n-1)))
 return max(bal(w)+E//(2*n),*((2*k*(n*T+b)-(n-1)*k*k+E)//(2*n) for k in (q,min(n,q+1))))
@lru_cache(None)
def C(g):
 a,b=divmod(g,n);ts=[max(0,a+(i>=n-b)+1-i) for i in range(n)]
 return sum(t*(t+1)//2 for t in ts)
@lru_cache(None)
def B(d):
 g=(d+n-1)//n;return max(C(g-1),C(g)-(n*g-d))
A={w:U(w)-bal(w) for w in range(n*(n-2)+1) if U(w)>bal(w)}
print('anomalies',collections.Counter(A.values()),flush=True)
class Donor:
 def __init__(self,w,loss):
  T,b=divmod(w,n);T+=1
  lim=[(2*j*b+(2*n-1)*j*(n-j)+E0)//(2*n) for j in range(n+1)]
  def bounds(i,last,tail):
   r=n-i
   return max(-n,-((tail-b)//r)),min(last,lim[i+1]-tail,b-tail+n*(r-1))
  @lru_cache(None)
  def opt(i,last,tail):
   if i==n:return 0 if tail==b else NEG
   lo,hi=bounds(i,last,tail)
   return max((max(0,x-(n-1-i)+T)+opt(i+1,x,tail+x) for x in range(lo,hi+1)),default=NEG)
  self.options=[];self.opmap={};self.nodes=[()]
  def op(s,k,t,m):
   if not k:return -1
   val=(k,s,t,m>=0)
   if val not in self.opmap:self.opmap[val]=len(self.options);self.options.append(val)
   return self.opmap[val]
  @lru_cache(None)
  def build(i,last,tail,k,m,rem):
   if rem<0 or rem>opt(i,last,tail):return -1
   if i==n:return 0 if tail==b and rem==0 else -1
   lo,hi=bounds(i,last,tail);edges=[]
   for x in range(lo,hi+1):
    z=x-(n-1-i)+T;K=k+(z>0);M=min(m,z);S=i+1;t=tail+x
    child=build(S,x,t,K,M,rem-max(0,z))
    if child>=0:edges.append((op(S,K,t,M),child))
   if not edges:return -1
   idx=len(self.nodes);self.nodes.append(tuple(set(edges)));return idx
  assert opt(0,n,0)==U(w),(w,opt(0,n,0),U(w))
  self.root=build(0,n,0,0,2*n,U(w)-loss)
  self.cover_cache={}
  build.cache_clear();opt.cache_clear()
 def guarantee(self,values):
  # Nodes topologically ordered, terminal value 0.
  if self.root<0:return INF
  key=tuple(values)
  if key in self.cover_cache:return self.cover_cache[key]
  v=[0]
  for edges in self.nodes[1:]:v.append(min(max(values[j] if j>=0 else 0,v[k]) for j,k in edges))
  ans=v[self.root];self.cover_cache[key]=ans;return ans
@lru_cache(None)
def donor(w,l):
 assert l<A[w]
 return Donor(w,l)
def S(x,s,t):return (2*n-1)*s*(n-s)+2*s*(x%n)-2*n*t
@lru_cache(None)
def quick(y,k,s,slack,l):
 E=slack+((n-1)*s*(n-s)+maxallow)//den
 if E<0:return INF
 F=U(y)-l
 I=min(s,U(y+s,E)-F,U(y+n)-F)
 if E0==0 and y%n==0 and l==0 and 1<=y//n+1<=n-2:
  I=min(I,max(0,s-(n-(y//n+1)-1)))
 return max(0,k-I)
# Pair DP bad[(y,threshold,s,slack)] indexed by global loss.
bad={}
@lru_cache(32768)
def values(x,l,y,m):
 D=donor(x,l);vals=[]
 for k,s,t,ok in D.options:
  sl=S(x,s,t);g=quick(y,k,s,sl,m)
  for threshold in (k,k-1):
   if threshold<=0:continue
   key=(y,threshold,s,sl)
   if key in bad and not bad[key][m]:g=max(g,k-threshold+1)
  vals.append(g)
 return tuple(vals)
@lru_cache(32768)
def gain(x,l,y,m):
 if x not in A or l>=A[x]:return 0,0
 D=donor(x,l);v=values(x,l,y,m)
 return D.guarantee(v),D.guarantee(tuple(g if op[3] else 0 for g,op in zip(v,D.options)))
# Input excessive profiles and permitted cyclic active runs.
def run_orders(a):
 for last in sorted({x for x in a if x<n}):
  c=collections.Counter(a);c[last]-=1
  def go(p):
   rem=sorted([x for x,v in c.items() if v]+[last],reverse=True)
   if any(x-y>n for x,y in zip(rem,rem[1:])):return
   if len(p)==len(a)-1:
    if not p or last>=p[-1]-n:yield tuple(p)+(last,)
    return
   for x in c:
    if c[x] and (not p or x>=p[-1]-n):
     c[x]-=1;yield from go(p+[x]);c[x]+=1
  yield from go([])

def active_fails(orders):
 fails=collections.defaultdict(list);cnt=0
 for p,e in orders:
  def rec(i,path,cost,dp0,dp1):
   if cost+max(dp0,dp1)>=e:return
   if i==len(p):fails[p,e].append(path);return
   for l in range(min(e-cost,U(p[i])+1)):
    if i:
     ga,gn=gain(p[i-1],path[-1],p[i],l)
     z0=max(dp0,dp1);z1=max(dp0+ga if ga else NEG,dp1+gn if gn else NEG)
    else:z0,z1=dp0,NEG
    rec(i+1,path+(l,),cost+l,z0,z1)
  rec(0,(),0,0,NEG);cnt+=1
  if cnt%50000==0:print('orders processed',cnt,'fail loss assignments',sum(map(len,fails.values())),flush=True)
 return fails

def pair_queries(fails):
 Q={}
 for (p,e),losses in fails.items():
  for l in losses:
   for i,x in enumerate(p[:-1]):
    if x not in A or l[i]>=A[x]:continue
    y,m=p[i+1],l[i+1];D=donor(x,l[i])
    for k,s,t,ok in D.options:
     sl=S(x,s,t)
     if sl>50:continue
     g=quick(y,k,s,sl,m)
     for th in (k,k-1):
      if th<=0 or g>=k-th+1:continue
      key=(y,th,s,sl);Q[key]=Q.get(key,0)|(1<<m)
 return Q

def fill_bad(Q,maxloss):
 if not Q:return
 print('pair queries',len(Q),'requested losses',sum(v.bit_count() for v in Q.values()),'maxloss',maxloss,flush=True)
 qs=sorted(Q.items());N=3
 def one(chunk):
  inp=''.join(' '.join(map(str,(*q,v)))+'\n' for q,v in chunk)
  return subprocess.check_output([exe,'pair',str(n),str(den),str(maxloss)],input=inp,text=True)
 with concurrent.futures.ThreadPoolExecutor(max_workers=N) as pool:
  for raw in pool.map(one,[qs[i::N] for i in range(N)]):
   for line in raw.splitlines():
    y,k,s,sl,v,*a=map(int,line.split());assert U(y)==v
    bad[y,k,s,sl]=tuple(a)
 assert set(bad)==set(Q)
 values.cache_clear();gain.cache_clear()

def refine(fails):
 out=collections.defaultdict(list)
 for (p,e),losses in fails.items():
  for l in losses:
   dp0,dp1=0,NEG
   for i,x in enumerate(p[:-1]):
    ga,gn=gain(x,l[i],p[i+1],l[i+1]);dp0,dp1=max(dp0,dp1),max(dp0+ga if ga else NEG,dp1+gn if gn else NEG)
   if max(dp0,dp1)+sum(l)<e:out[p,e].append(l)
 return out

def negative_multisets(a,d):
 r=n-len(a);target=d-n*n*(n-1)//2-sum(a)
 def go(prev,r,total,p):
  if r==0:
   if total==0:yield p
   return
  for x in range(prev-n,min(prev,-1)+1):
   rem=total-x;k=r-1
   if k*x-n*k*(k+1)//2<=rem<=k*x:yield from go(x,k,rem,p+(x,))
 yield from go(a[-1],r,target,())
def negorders(p,neg):
 c=collections.Counter(neg)
 def go(prev,r,q):
  if not r:
   if p[0]>=prev-n:yield p+q
   return
  for x in c:
   if c[x] and x>=prev-n:
    c[x]-=1;yield from go(x,r-1,q+(x,));c[x]+=1
 yield from go(p[-1],len(neg),())
@lru_cache(32768)
def fire_ub(p,i,s,E):
 ds=[x+n*j+s-(n*s if i==j else 0) for j,x in enumerate(p)]
 while max(ds)-min(ds)>n*n:
  j=ds.index(min(ds));ds=[x-n+(n*n if k==j else 0) for k,x in enumerate(ds)]
 ds.sort();w=[x-n*j for j,x in enumerate(ds)];assert max(w)<=sum(ds)//n
 return sum(U(x,E) for x in w)
@lru_cache(8192)
def firevals(d,p,r,i,l):
 w=p[i];D=donor(w,l);pos=(i-r)%n;delta_num=n*(w+n*pos)-d;v=[]
 for k,s,t,ok in D.options:
  sl=S(w,s,t);mn=min(-2*s*delta_num+n*(n-1)*s*s,2*(n-s)*delta_num+n*(n-1)*(n-s)**2);Gnum=sl*n*den+mn
  if Gnum<0:v.append(INF);continue
  E=(Gnum+n*maxallow)//(n*den)
  v.append(INF if fire_ub(p,i,s,E)<=B(d) else 0)
 return tuple(v)
def weighted_gain(d,p,e,l,r,i):
 x=p[i];y=p[i+1]
 if x not in A or l[i]>=A[x]:return 0,0
 D=donor(x,l[i]);f=firevals(d,p,r,i,l[i]);v=values(x,l[i],y,l[i+1]);
 return D.guarantee(tuple(max(a,b) for a,b in zip(f,v))),D.guarantee(tuple(max(a,b if op[3] else 0) for a,b,op in zip(f,v,D.options)))

def main():
 multisets=collections.defaultdict(list);count=0;ds=set();maxe=0;special=[]
 for line in open(profiles):
  d,e,*a=map(int,line.split());a=tuple(a)
  assert len(a)<n and all(x>=0 for x in a) and sum(U(x) for x in a)==B(d)+e
  if sum(x<n for x in a)!=1:
   special.append((d,e,a))
   if n-len(a)>1:
    # A nonnegative run can end only at a residual x with x-n<=max(negative).
    # If at most one such row exists for every negative completion, there is
    # still exactly one run. Enumerating all small endpoints is conservative.
    assert all(sum(x-n<=max(neg) for x in a)==1 for neg in negative_multisets(a,d)),(d,e,a)
  multisets[a,e].append(d);count+=1;ds.add(d);maxe=max(maxe,e)
 print('profiles',count,'degrees',len(ds),'active types',len(multisets),'max excess',maxe,'special count',len(special),'special examples',special[:5],flush=True)
 orders=set()
 for a,e in multisets:
  for p in run_orders(a):orders.add((p,e))
 print('orders',len(orders),flush=True)
 fails=active_fails(sorted(orders));print('quick fails',len(fails),sum(map(len,fails.values())),flush=True)
 pickle.dump((dict(multisets),dict(fails),maxe),open(outbase+'.quick.pkl','wb'))
 Q=pair_queries(fails);fill_bad(Q,maxe-1)
 fails=refine(fails);print('exact pair fails',len(fails),sum(map(len,fails.values())),flush=True)
 pickle.dump((dict(multisets),dict(fails),bad,maxe),open(outbase+'.pair.pkl','wb'))
 keys={(tuple(sorted(p,reverse=True)),e) for p,e in fails}
 multisets={key:multisets[key] for key in keys}
 del orders
 remain=[];cases=0
 for (p,e),losses in fails.items():
  a=tuple(sorted(p,reverse=True))
  for d in multisets[a,e]:
   for neg in negative_multisets(a,d):
    for full in negorders(p,neg):
     rots=[(sum((x+n*j)**2 for j,x in enumerate(full[r:]+full[:r])),r) for r in range(n)];best=min(z for z,r in rots)
     for _,r in (q for q in rots if q[0]==best):
      for l in losses:
       cases+=1;dp0,dp1=0,NEG
       for i,x in enumerate(p[:-1]):
        ga,gn=weighted_gain(d,full,e,l,r,i);dp0,dp1=max(dp0,dp1),max(dp0+ga if ga else NEG,dp1+gn if gn else NEG)
        if max(dp0,dp1)+sum(l)>=e:break
       if max(dp0,dp1)+sum(l)<e:remain.append((d,full,e,l,r))
       if cases%100000==0:print('weighted cases',cases,'remain',len(remain),flush=True)
 print('weighted cases',cases,'remain',len(remain),'hist',collections.Counter(c[2] for c in remain),flush=True)
 pickle.dump(remain,open(outbase+'.remain.pkl','wb'))
if __name__=='__main__':main()
