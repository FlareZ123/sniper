#!/usr/bin/env python3
"""Exact direct horizontal slices, width/support bands and midpoint fallback.
The direct LP never moves a graph. A concave upper-hull chord and convex
lower-hull chord over the uncertainty interval are exact necessary rows.
All exclusions are rational duals; numerical optimization only proposes.
"""
from profile_bands7 import *
import profile_bands7 as bands
import profile_range7 as base

@lru_cache(maxsize=2048)
def chains(g):
 p=sorted(set(g))
 def cr(a,b,c):return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])
 def chain(v):
  out=[]
  for x in v:
   while len(out)>=2 and cr(out[-2],out[-1],x)<=0:out.pop()
   out.append(x)
  return out
 return tuple(chain(p)[::1]),tuple(chain(p[::-1])[::-1])

@lru_cache(maxsize=65536)
def value(g,upper,t):
 p=chains(g)[int(upper)];assert 0<=t<=1
 i=min(len(p)-2,bisect_right([x for x,y in p],t)-1);x,y=p[i];u,v=p[i+1];assert x<=t<=u
 return y+(v-y)*(t-x)/(u-x)

class SupportModel(BandModel):
 def __init__(self,T,lo=None,hi=None,ll=None,lh=None,use_c1=True):
  super().__init__(T,lo,hi,use_c1);self.ll=max(-self.D,ll if ll is not None else -self.D);self.lh=min(F(0),lh if lh is not None else F(0));assert self.ll<=self.lh
  # body support left endpoint l in [ll,lh]; W in [Wlo,1+D].
  self.rlo=max(F(1),self.ll+self.Wlo);self.rhi=self.lh+1+self.D
 def restrict(self,A):
  A=super().restrict(A)
  if A is None:return None
  ans=tuple((g,o,max(a,self.ll),min(b,self.rhi-1)) for g,o,a,b in A)
  return None if any(a>b for g,o,a,b in ans) else ans
 def children(self,A,kind,p):
  C=super().children(A,kind,p)
  # Keep the existing tree encoding; restrictions happen at entry.
  return C

class DirectBox:
 def __init__(self,m,A,dense=False):
  self.mod=m;self.ass=A;self.graphs=[m.anchor]+[m.arrays[g][o] for g,o,a,b in A];self.s=[F(0)]+[(a+b)/2 for g,o,a,b in A]
  self.rad=max([F(0)]+[(b-a)/2 for g,o,a,b in A]);self.rows=[];self.bounds=[];self.impossible=False;self.pairs=pair_bounds(tuple(self.graphs),m.target)
  if self.pairs is None:self.impossible=True;return
  sh=[(F(0),F(0))]+[(a,b) for g,o,a,b in A];Wmin=max(m.Wlo,1+max(a for a,b in sh)-min(b for a,b in sh));
  ll=m.ll if hasattr(m,'ll') else -m.D;lh=m.lh if hasattr(m,'lh') else F(0)
  # Tighten possible support endpoints by selected graph shifts.
  lh=min(lh,min(b for a,b in sh));rlo=max(F(1),ll+Wmin,1+max(a for a,b in sh));rhi=lh+1+m.D;ll=max(ll,rlo-1-m.D)
  if ll>lh or rlo>rhi:self.impossible=True;return
  left=min(lh,min(b for a,b in sh));right=max(rlo,1+max(a for a,b in sh));assert left<=0 and right>=1
  Wmin=max(Wmin,right-left);self.Wmin=Wmin;H=min(2*m.target/Wmin,height_cap(m.target,floor(Wmin*GRID)));self.H=H
  if Wmin>1+m.D or H<F(1,2):self.impossible=True;return
  al=min([H]+[(H-y)/(1-x) for x,y in m.anchor if x<1]);assert al>=0
  # Every sample lies in the true support; include all anchor knots,
  # guaranteed hull-segment endpoints, and optionally midpoint breakpoints.
  X={left,right,F(0),F(1)}|{x for x,y in m.anchor}
  for g,(a,b) in zip(self.graphs[1:],sh[1:]):
   assert b<=1+a
   X|={b,1+a}
   for t,y in set(chains(g)[0]+chains(g)[1]):
    for s in ((a,b,(a+b)/2) if dense else ((a+b)/2,)):
     x=t+s
     if b<=x<=1+a:X.add(x)
  self.X=sorted(X);N=len(self.X);self.N=N
  def var(l,u):
   assert l<=u;i=len(self.bounds);self.bounds.append((F(l),F(u)));return i
  def row(d,b):self.rows.append((tuple(sorted((j,F(v)) for j,v in d.items() if v)),F(b)))
  for j in range(2*N):var(-m.M,m.M)
  # Each graph uses s_i, global intercept v_i and slope z_i. Bounds
  # |v_i|<=M(1+D) follow from |e_i0|,|z_i|<=M and |s_i|<=D.
  I=[None]
  for a,b in sh[1:]:I.append((var(a,b),var(-m.M*(1+m.D),m.M*(1+m.D)),var(-m.M,m.M)))
  ia=var(-al,al);ib=var(-H,0);il=var(ll,lh);ir=var(rlo,rhi)
  row({ir:1,il:-1},1+m.D);row({il:1,ir:-1},-Wmin)
  for i in range(1,len(I)):
   si,vi,zi=I[i];row({il:1,si:-1},0);row({si:1,ir:-1},-1)
  for i,j,l,u in self.pairs:
   d={I[j][2]:1}
   if i:d[I[i][2]]=-1
   row(d,u);row({k:-v for k,v in d.items()},-l)
  self.n=len(self.bounds);self.c=[F(0)]*self.n
  # Trapezoidal area over guaranteed support.
  for j in range(N-1):
   d=(self.X[j+1]-self.X[j])/2;self.c[j]+=d;self.c[j+1]+=d;self.c[N+j]-=d;self.c[N+j+1]-=d
  for j in range(1,N-1):
   a=self.X[j]-self.X[j-1];b=self.X[j+1]-self.X[j];row({j-1:b,j:-(a+b),j+1:a},0);row({N+j-1:-b,N+j:a+b,N+j+1:-a},0)
  for j in (0,N-1):row({j:-1,N+j:1},0)
  for j,x in enumerate(self.X):
   row({j:1,ia:-x,ib:-1},H);row({N+j:-1,ia:x,ib:1},0)
   h=point_height(m.D,min(x-left,right-x))
   if h>0:row({j:-1,N+j:1},-h)
   # Direct coverage constraints; upper and lower hull chords are affine
   # in uncertain s, and the global affine addition is v_i+z_i*x.
   for i,(g,(a,b)) in enumerate(zip(self.graphs,sh)):
    if not b<=x<=1+a:continue
    for up in (False,True):
     q=value(tuple(g),up,x-a);v=value(tuple(g),up,x-b);k=(v-q)/(b-a) if a<b else F(0);c=q-k*a
     sign=1 if up else -1;d={j if up else N+j:-sign}
     if i:
      si,vi,zi=I[i];d.update({si:sign*k,vi:sign,zi:sign*x})
     row(d,-sign*c)
  # The omitted area is at least the integral of the compulsory layer
  # excess over the known slice span. This is a true lower addition, not
  # an expansion penalty. Both support endpoints are included in the LP.
  e=Wmin-(right-left);assert e>=0;crop=F(0)
  for a in (F(1,8),F(1,4),F(3,8),F(7,16)):
   k=(Wmin-1+4*a*a)/a;t=min(a,e/k);crop=max(crop,e*t-k*t*t/2)
  self.penalty=-crop;self.target=m.target+self.penalty
 def dual(self,w,phase=False):
  assert not self.impossible
  res=[F(0)]*self.n if phase else [Q*k for k in self.c];val=F(0);prev=-1
  for i,v in w:
   assert type(i) is int and type(v) is int and prev<i<len(self.rows) and v>0;prev=i;d,b=self.rows[i];val-=v*b
   for j,k in d:res[j]+=v*k
  val+=sum(min(l*r,u*r) for (l,u),r in zip(self.bounds,res))
  return val/Q-(F(0) if phase else self.penalty)
 def solve(self):
  import numpy as np
  from scipy.optimize import linprog
  from scipy.sparse import csr_matrix,hstack
  ii=[];vv=[];ptr=[0];rhs=[]
  for d,b in self.rows:ii.extend(j for j,k in d);vv.extend(float(k) for j,k in d);ptr.append(len(ii));rhs.append(float(b))
  mat=csr_matrix((np.array(vv),ii,ptr),shape=(len(self.rows),self.n));B=[(float(l),float(u)) for l,u in self.bounds]
  R=linprog(np.array(self.c,float),A_ub=mat,b_ub=np.array(rhs),bounds=B,method='highs')
  if R.success:
   w=[(i,k) for i,v in enumerate(R.ineqlin.marginals) if v<0 and (k:=int(round(-float(v)*Q)))>0];lb=self.dual(w)
   return R,lb,w if lb>=self.mod.target else None,False
  r=linprog(np.r_[np.zeros(self.n),1.],A_ub=hstack([mat,csr_matrix(-np.ones((len(self.rows),1)))],format='csr'),b_ub=np.array(rhs),bounds=B+[(0,None)],method='highs')
  if r.success:
   w=[(i,k) for i,v in enumerate(r.ineqlin.marginals) if v<0 and (k:=int(round(-float(v)*Q)))>0];lb=self.dual(w,True)
   if lb>0:return R,lb,w,True
  return R,None,None,False

# Direct leaf codes 58 (profile), 59 (phase), 60 (dual); midpoint uses
# codes 62,61,0 respectively. Split indices are restricted to <= 55.
def verify_hybrid(m,raw,literal=None):
 stack=[()];counts=Counter();low=None;it=iter(literal) if literal is not None else None
 for t in raw:
  assert stack;A=m.restrict(stack.pop())
  if A is None:assert t==63;counts['empty']+=1;continue
  assert t!=63
  if t in (0,58,59,60,61,62):
   direct=t in (58,59,60);b=DirectBox(m,A) if direct else StrongBox(m,A)
   if t in (58,62):assert b.impossible;counts['direct_profile' if direct else 'profile']+=1;continue
   assert not b.impossible;phase=t in (59,61)
   if it is None:
    R,lb,w,ph=b.solve();assert w is not None and ph==phase,(A,t,lb,ph)
   else:
    w=next(it);lb=b.dual(w,phase) if direct else b.phase(w) if phase else b.dual(w)
   if phase:assert lb>0;counts['direct_phase' if direct else 'phase']+=1
   else:assert lb>=m.target;counts['direct' if direct else 'dual']+=1;low=lb if low is None else min(low,lb)
  else:
   assert 1<=t<=55 or t>=64;k,p=('add',t-64) if t>=64 else ('split',t-1);counts[k]+=1;stack.extend(reversed(m.children(A,k,p)))
 assert not stack
 if it is not None:assert next(it,None) is None
 return counts,low

def run_hybrid(m,hint,limit=500000,mode='hybrid',log_every=1000):
 stack=[((),hint,0)];raw=bytearray();literal=[];counts=Counter();low=None;started=time.monotonic()
 while stack:
  A,guide,dep=stack.pop();A=m.restrict(A)
  if len(raw)>=limit or dep>120:raise RuntimeError(('unfinished',len(raw),len(stack)+1,dep,A))
  if A is None:raw.append(63);counts['empty']+=1;continue
  # Direct model usually gives a sharper bound when the box is broad;
  # midpoint is cheaper when the shift uncertainty is tiny. Try both
  # before branching, except in direct-only experimental mode.
  rad=max((d-c for g,o,c,d in A),default=F(0));direct_first=(mode=='direct' or rad>=F(1,100))
  order=([DirectBox,StrongBox] if direct_first else [StrongBox,DirectBox]) if mode=='hybrid' else [DirectBox] if mode=='direct' else [StrongBox]
  certified=False;best=None
  for cls in order:
   b=cls(m,A);direct=cls is DirectBox
   if b.impossible:raw.append(58 if direct else 62);counts['direct_profile' if direct else 'profile']+=1;certified=True;break
   R,lb,w,phase=b.solve()
   if w is not None:
    raw.append((59 if phase else 60) if direct else (61 if phase else 0));counts[('direct_phase' if phase else 'direct') if direct else ('phase' if phase else 'dual')]+=1;literal.append(w)
    if not phase:low=lb if low is None else min(low,lb)
    certified=True;break
   if R.success and (best is None or lb is not None and (best[2] is None or lb>best[2])):best=(b,R,lb)
  if not certified:
   t,hs=guide if guide else (0,());p=None;k=None
   if not A:k,p='add',0
   elif t>=64 and t-64 not in {g for g,o,a,z in A}:k,p='add',t-64
   elif 1<=t<=55 and t-1<len(A) and A[t-1][2]<A[t-1][3]:k,p='split',t-1
   else:
    hs=()
    if best is not None and rad<=F(1,50) and best[1].fun<float(m.target)+.0001 and len(A)<16:
     p,gap=choose_graph(best[0],best[1])
     if gap<=.00005:p=None
    if p is not None:k='add'
    else:
     if rad==0:raise RuntimeError(('unresolved exact shift',A,best[2] if best else None))
     k='split';p=max(range(len(A)),key=lambda i:A[i][3]-A[i][2]);assert p<55
   C=m.children(A,k,p)
   if len(hs)!=len(C):hs=tuple(None for _ in C)
   raw.append(64+p if k=='add' else 1+p);counts[k]+=1;stack.extend(reversed([(c,h,dep+1) for c,h in zip(C,hs)]))
  if len(raw)%log_every==0:print('HYBRID',m.Wlo,1+m.D,m.ll,m.lh,len(raw),len(stack),dict(counts),'min',float(low) if low is not None else None,'sec',round(time.monotonic()-started,1),flush=True)
 return bytes(raw),literal,counts,low

def main():
 p=argparse.ArgumentParser();p.add_argument('--guide',default=str(Path(__file__).with_name('global3625_skeleton.json')));p.add_argument('--target',default='3/8');p.add_argument('--lo');p.add_argument('--hi');p.add_argument('--ll');p.add_argument('--lh');p.add_argument('--out',required=True);p.add_argument('--limit',type=int,default=500000);p.add_argument('--verify',action='store_true');p.add_argument('--no-c1',action='store_true');p.add_argument('--mode',choices=('hybrid','direct','midpoint'),default='hybrid');p.add_argument('--no-guide',action='store_true');a=p.parse_args();T=F(a.target);m=SupportModel(T,F(a.lo) if a.lo else None,F(a.hi) if a.hi else None,F(a.ll) if a.ll else None,F(a.lh) if a.lh else None,use_c1=not a.no_c1)
 print('PROFILE DIRECT',T,m.Wlo,1+m.D,m.ll,m.lh,flush=True)
 if a.verify:
  r=json.loads(Path(a.out).read_text());assert F(r['T'])==T and F(r['Wlo'])==m.Wlo and F(r['Whi'])==1+m.D and F(r['ll'])==m.ll and F(r['lh'])==m.lh and r['use_c1']==(not a.no_c1);raw=base64.b64decode(r['tree'],validate=True);assert hashlib.sha256(raw).hexdigest()==r['sha256'];c,lb=verify_hybrid(m,raw,r.get('literal'));print('DIRECT VERIFY PASS',len(raw),dict(c),'min',lb,flush=True)
 else:
  raw,literal,c,lb=run_hybrid(m,None if a.no_guide else hint_tree(a.guide,m),a.limit,a.mode);data={'T':str(T),'Wlo':str(m.Wlo),'Whi':str(1+m.D),'ll':str(m.ll),'lh':str(m.lh),'use_c1':not a.no_c1,'tree':base64.b64encode(raw).decode(),'sha256':hashlib.sha256(raw).hexdigest(),'literal':literal};Path(a.out).write_text(json.dumps(data,separators=(',',':')));print('DIRECT GENERATE PASS',len(raw),dict(c),'min',lb,flush=True)
if __name__=='__main__':main()
