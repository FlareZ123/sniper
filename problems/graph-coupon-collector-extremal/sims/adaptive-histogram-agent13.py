"""Exact adaptive histogram certificate for ALL horizons, no floating point."""
from functools import lru_cache
from math import lcm, comb, factorial
from fractions import Fraction as F

def comps(n,k):
    if k==1:
        yield (n,);return
    for a in range(n+1):
        for b in comps(n-a,k-1):yield (a,)+b

def poly_add(a,b):
 c=[0]*max(len(a),len(b))
 for i,x in enumerate(a):c[i]+=x
 for i,x in enumerate(b):c[i]+=x
 while c and not c[-1]:c.pop()
 return tuple(c)
def scale(a,c):return tuple(x*c for x in a) if c else ()
def poly_shift(a,T):return tuple(sum(a[j]*comb(j,i)*T**(j-i) for j in range(i,len(a))) for i in range(len(a)))
def ep_add(a,b,c=1):
 out=dict(a)
 for r,p in b.items():
  q=poly_add(out.get(r,()),scale(p,c))
  if q:out[r]=q
  elif r in out:del out[r]
 return out
def ep_shift(a,T):return {r:scale(poly_shift(p,T),r**T) for r,p in a.items() if r**T and p}
def eval_ep(a,t):
 total=0
 for r,p in a.items():
  q=0
  for c in reversed(p):q=q*t+c
  total+=r**t*q
 return total
def ep_sign(a):
 if not a:return 0
 r=max(a);return 1 if a[r][-1]>0 else -1

def pos_cert(a,T):
 # Certify a(T+t)>=0 for every integer t>=0. Only positive bases allowed.
 if not a:return True
 if ep_sign(a)<0:return False
 a=ep_shift(a,T);r=max(a);p=list(a[r]);k=len(p)-1
 if any(x<0 for x in p):return False
 for s,q in a.items():
  if s==r:continue
  for j,c in enumerate(q):
   if c>=0:continue
   if j<=k:p[j]+=c
   else:
    # t^j (s/r)^t <= j!/(1-s/r)^(j+1), also at t=0.
    p[0]+=c*factorial(j)/F(1-F(s,r))**(j+1)
 return all(x>=0 for x in p)

def certify_threshold(a):
 if not a:return 0
 assert ep_sign(a)>0
 T=0
 while not pos_cert(a,T):
  T=1 if T==0 else T*2
 return T

def solve_recurrence(force,i,initial):
 # f(t+1)=i f(t)+force(t), f(0)=initial. Positive bases only;
 # for i=0 formula valid from t>=1; caller represents the single initial transient separately.
 out={}
 for r,p in force.items():
  if r!=i:
   # r Q(t+1)-i Q(t)=P(t), triangular solve.
   q=[F(0)]*len(p)
   for k in range(len(p)-1,-1,-1):q[k]=(p[k]-r*sum(q[j]*comb(j,k) for j in range(k+1,len(q))))/(r-i)
  else:
   q=[F(0)]*(len(p)+1)
   for k in range(len(p)-1,-1,-1):q[k+1]=(p[k]/r-sum(q[j]*comb(j,k) for j in range(k+2,len(q))))/(k+1)
  out[r]=tuple(q)
 if i:
  delta=initial-eval_ep(out,0);out=ep_add(out,{i:(delta,)})
 return out

def build(n,d):
 L=lcm(*range(1,d+1));den=n*L
 patterns=list(comps(d,d));states=[]
 for h in comps(n,d+1):
  t=sum(k*h[k] for k in range(d+1))
  if t%d:continue
  m=t//d
  if any(h[k] for k in range(d+1) if not max(0,d-n+m)<=k<=min(d,m)):continue
  states.append((h,m))
 states.sort(key=lambda hm:hm[1]);ind={h:i for i,(h,m) in enumerate(states)};empty=ind[(n,)+(0,)*d];full=ind[(0,)*d+(n,)]
 trans=[]
 for h,m in states:
  pp=[]
  for p in patterns:
   if any(p[k-1]>h[k] for k in range(1,d+1)):continue
   v=list(h)
   for k,x in enumerate(p,1):v[k]-=x;v[k-1]+=x
   if tuple(v) not in ind:continue
   rate=sum(x*(L//k) for k,x in enumerate(p,1));pp.append((p,ind[tuple(v)],rate))
  target=tuple(k*h[k] for k in range(1,d+1))
  @lru_cache(None)
  def groups(i,left):
   if not any(left):return ((),)
   if i>=len(pp):return ()
   p=pp[i][0];mx=min(left[j]//x for j,x in enumerate(p) if x);out=[]
   for c in range(mx+1):
    rem=tuple(a-c*b for a,b in zip(left,p))
    for g in groups(i+1,rem):out.append(((i,c),)+g if c else g)
   return tuple(out)
  gg=groups(0,target)
  assert gg,(h,m)
  trans.append((h[0]*L,tuple((idx,r) for p,idx,r in pp),gg))
 return den,states,ind,empty,full,trans

def certify(n,d):
 assert 1<=d<=n and n%d==0
 den,states,ind,empty,full,trans=build(n,d)
 # Each state's exact sequence represented by a prefix and an ep in time relative to len(prefix).
 rep=[];total_actions=0;maxT=0
 @lru_cache(None)
 def value(j,t):
  pref,ep=rep[j];return pref[t] if t<len(pref) else eval_ep(ep,t-len(pref))
 for i,(h,m) in enumerate(states):
  if i==empty:rep.append(([],{den:(F(1),)}));continue
  idle,pp,gg=trans[i];assert all(j<i for j,r in pp)
  T=max(len(rep[j][0]) for j,r in pp)
  shifted=[scale_ep(ep_shift(rep[j][1],T-len(rep[j][0])),r) for j,r in pp]
  D=lcm(*(c.denominator for e in shifted for p in e.values() for c in p))
  shifted=[{r:tuple(int(c*D) for c in p) for r,p in e.items()} for e in shifted]
  # Forces for every action at times >=T, select eventual minimum by exact asymptotic ordering.
  forces=[];best=None
  for g in gg:
   a={}
   for k,c in g:a=ep_add(a,shifted[k],c)
   if best is None or ep_sign(ep_add(a,best,-1))<0:best=a
   forces.append(a)
  U=0
  for a in forces:
   U=max(U,certify_threshold(ep_add(a,best,-1)))
  T+=U
  best={r:tuple(F(c,D) for c in p) for r,p in best.items()}
  # Direct exact recurrence through T, and through T+1 if idle=0.
  prefix=[0]
  for t in range(T+int(idle==0)):
   cost=[r*value(j,t) for j,r in pp]
   prefix.append(idle*prefix[-1]+min(sum(c*cost[k] for k,c in g) for g in gg))
  if idle:
   initial=prefix.pop();ep=solve_recurrence(ep_shift(best,U),idle,initial)
  else:
   initial=prefix.pop();ep=ep_shift(solve_recurrence(ep_shift(best,U),0,initial),1)
   assert eval_ep(ep,0)==initial
  rep.append((prefix,ep));total_actions+=len(gg);maxT=max(maxT,len(prefix))
  if i%50==0:print('state',i,'T',len(prefix),'maxT',maxT,flush=True)
 # Compare full relaxed CDF to exact benchmark recurrence (non-adaptive pure blocks).
 block={}
 for i,(h,m) in enumerate(states):
  if any(x%d for x in h):continue
  if i==empty:block[i]=([],{den:(F(1),)});continue
  idle=trans[i][0];force={};T=0
  # At most m initial zero-idle transients, use a common offset n to eliminate all zero bases.
  lower=[]
  for k in range(1,d+1):
   if h[k]:
    v=list(h);v[k]-=d;v[k-1]+=d;j=ind[tuple(v)]
    lower.append((j,h[k]*(den//n)));T=max(T,len(block[j][0]))
  for j,r in lower:force=ep_add(force,ep_shift(block[j][1],T-len(block[j][0])),r)
  prefix=[0]
  for t in range(T+int(idle==0)):
   w=0
   for j,r in lower:
    p,e=block[j];w+=r*(p[t] if t<len(p) else eval_ep(e,t-len(p)))
   prefix.append(idle*prefix[-1]+w)
  initial=prefix.pop();ep=solve_recurrence(force,idle,initial)
  if not idle:ep=ep_shift(ep,1);assert eval_ep(ep,0)==initial
  block[i]=(prefix,ep)
 # Certificate for EVERY block histogram, not merely full.
 comparisons=0;maxV=0
 for i,(bp,be) in block.items():
  p,e=rep[i];T=max(len(p),len(bp));diff=ep_add(ep_shift(e,T-len(p)),ep_shift(be,T-len(bp)),-1)
  if ep_sign(diff)<0:raise AssertionError(('eventual failure',states[i],diff))
  U=certify_threshold(diff);maxV=max(maxV,T+U)
  for t in range(T+U):
   x=value(i,t);y=bp[t] if t<len(bp) else eval_ep(be,t-len(bp))
   if x<y:raise AssertionError(('finite failure',states[i],t,x,y))
  comparisons+=1
 print('ALL HORIZONS PASS',n,d,'states',len(states),'actions',total_actions,'max eventual threshold',maxT,'max comparison threshold',maxV,'block states',comparisons,flush=True)
 return rep,block

def scale_ep(a,r):return {s:scale(p,r) for s,p in a.items()}
if __name__=='__main__':
 import sys
 certify(int(sys.argv[1]),int(sys.argv[2]))
