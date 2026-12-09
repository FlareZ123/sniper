#!/usr/bin/env python3
"""All-optimal-path coverage by nonnegative donor suffixes and firing bounds.
Arguments: n denominator compiled_checker input_pickle output_pickle.
Pickles are generated locally by the active certificate, never external inputs.
"""
from functools import lru_cache
import sys,pickle,collections,subprocess
class Donor:
 def __init__(self,n,E,w):
  T,b=divmod(w,n);T+=1
  lim=[(2*j*b+(2*n-1)*j*(n-j)+E)//(2*n) for j in range(n+1)]
  NEG=-10**6
  def bounds(i,last,tail):
   r=n-i
   return max(-n,-((tail-b)//r)),min(last,lim[i+1]-tail,b-tail+n*(r-1))
  @lru_cache(None)
  def opt(i,last,tail):
   if i==n:return 0 if tail==b else NEG
   lo,hi=bounds(i,last,tail)
   return max((max(0,x-(n-1-i)+T)+opt(i+1,x,tail+x) for x in range(lo,hi+1)),default=NEG)
  self.options=[];self.opmap={};self.nodes=[]
  def op(s,k,t,m):
   if not k:return -1
   val=(k,s,t,m>=0)
   if val not in self.opmap:self.opmap[val]=len(self.options);self.options.append(val)
   return self.opmap[val]
  @lru_cache(None)
  def build(i,last,tail,k,m):
   if i==n:return 0
   lo,hi=bounds(i,last,tail);v=opt(i,last,tail);edges=[]
   for x in range(lo,hi+1):
    z=x-(n-1-i)+T
    if max(0,z)+opt(i+1,x,tail+x)!=v:continue
    K=k+(z>0);M=min(m,z);S=i+1;t=tail+x
    edges.append((op(S,K,t,M),build(S,x,t,K,M)))
   idx=len(self.nodes);self.nodes.append(tuple(set(edges)));return idx
  self.nodes.append(())
  self.root=build(0,n,0,0,2*n)
  self.cover_cache={}
 def covered(self,mask):
  if mask in self.cover_cache:return self.cover_cache[mask]
  seen={0:False}
  def go(i):
   if i in seen:return seen[i]
   val=all((j>=0 and (mask>>j)&1) or go(k) for j,k in self.nodes[i])
   seen[i]=val;return val
  val=go(self.root);self.cover_cache[mask]=val;return val

n=int(sys.argv[1]);den=int(sys.argv[2]);exe=sys.argv[3]
maxallow=(n-1)*(n*n//4);E0=maxallow//den;assert E0<n+1
R=pickle.load(open(sys.argv[4],'rb'))
tables={}
def row_table(E):
 if E not in tables:
  tab={}
  for line in subprocess.check_output([exe,'row',str(n),str(E)],text=True).splitlines():
   w,g,c,*a=map(int,line.split());assert len(a)==4*c;tab[w]=(g,tuple(tuple(a[i:i+4]) for i in range(0,len(a),4)))
  tables[E]=tab
 return tables[E]
A=row_table(E0)
@lru_cache(None)
def U(w,E=E0):
 T,b=divmod(w,n);T+=1;return sum(max(0,T-i+(i>=n-b)) for i in range(n))+row_table(E).get(w,(0,()))[0]
@lru_cache(None)
def C(g):
 a,b=divmod(g,n);t=[max(0,a+(i>=n-b)+1-i) for i in range(n)];return sum(x*(x+1)//2 for x in t)
@lru_cache(None)
def B(d):
 g=(d+n-1)//n;return max(C(g-1),C(g)-(n*g-d))
@lru_cache(None)
def fire_ub(p,i,s,E):
 ds=[x+n*j+s-(n*s if i==j else 0) for j,x in enumerate(p)]
 while max(ds)-min(ds)>n*n:
  j=ds.index(min(ds));ds=[x-n+(n*n if k==j else 0) for k,x in enumerate(ds)]
 ds.sort();w=[x-n*j for j,x in enumerate(ds)];assert max(w)<=sum(ds)//n
 return sum(U(x,E) for x in w)
def S(x,s,t):return (2*n-1)*s*(n-s)+2*s*(x%n)-2*n*t
pairs={(p[i],p[i+1],l[i+1]) for d,p,e,l,r in R for i in range(len(l)-1) if p[i] in A and l[i]==0}
D={w:Donor(n,E0,w) for w,y,l in pairs}
print('pairs and losses',len(pairs),'donors',len(D),flush=True)
@lru_cache(None)
def quick(y,k,s,slack,l):
 E=slack+((n-1)*s*(n-s)+maxallow)//den
 if E<0 or E>=n+1:return False
 return U(y+s,E)-U(y)+l<k
# The cutoff 50 omits some optional repair tests, never discards cases.
Q={}
for w,y,l in pairs:
 for k,s,t,ok in D[w].options:
  if not ok:continue
  sl=S(w,s,t)
  if quick(y,k,s,sl,l):continue
  if sl>50:continue
  Q[y,k,s,sl]=max(l,Q.get((y,k,s,sl),-1))
print('pair queries',len(Q),flush=True)
bad={}
if Q:
 maxloss=max(Q.values());inp=''.join(' '.join(map(str,q))+'\n' for q in sorted(Q))
 out=subprocess.check_output([exe,'pair',str(n),str(den),str(maxloss)],input=inp,text=True)
 for line in out.splitlines():
  y,k,s,sl,v,*a=map(int,line.split());diff=U(y)-v;assert diff>=0
  bad[y,k,s,sl]=[0 if l<diff else a[l-diff] for l in range(maxloss+1)]
 assert set(bad)==set(Q)
@lru_cache(None)
def masks(w,y,l):
 m=0
 for j,(k,s,t,ok) in enumerate(D[w].options):
  if not ok:continue
  sl=S(w,s,t)
  if quick(y,k,s,sl,l) or ((y,k,s,sl) in bad and not bad[y,k,s,sl][l]):m|=1<<j
 return m
@lru_cache(None)
def fm(d,p,r,i,w):
 pos=(i-r)%n;delta_num=n*(w+n*pos)-d;m=0
 for j,(k,s,t,ok) in enumerate(D[w].options):
  sl=S(w,s,t);mn=min(-2*s*delta_num+n*(n-1)*s*s,2*(n-s)*delta_num+n*(n-1)*(n-s)**2);Gnum=sl*n*den+mn
  if Gnum<0:m|=1<<j;continue
  E=(Gnum+n*maxallow)//(n*den)
  if E<n+1 and fire_ub(p,i,s,E)<=B(d):m|=1<<j
 return m
survive=[];fired=0;repaired=0
for d,p,e,l,r in R:
 repairs=0;solved=False
 for i in range(len(l)-1):
  w,y=p[i:i+2]
  if w not in D or l[i]:continue
  f=fm(d,p,r,i,w)
  if D[w].covered(f):solved=True;fired+=1;break
  if D[w].covered(f|masks(w,y,l[i+1])):repairs+=1
 if not solved:
  if repairs+sum(l)>=e:repaired+=1
  else:survive.append((d,p,e,l,r))
print('short suffix covered',fired,repaired,'remain',len(survive),'excess histogram',collections.Counter(c[2] for c in survive),flush=True)
pickle.dump(survive,open(sys.argv[5],'wb'))
