#!/usr/bin/env python3
"""Width-band search with exact relative-shear mixed-area cuts.
Imports the profile-enhanced rational model; guide tokens propose branches
only. Each output tree is independent of the guide for exact replay.
"""
from profile_range7 import *
import profile_range7 as base
from bisect import bisect_right

# Strict convex hull in CCW order, exact rational orientation.
@lru_cache(maxsize=2048)
def hull(g):
 p=sorted(set(g))
 def cr(a,b,c):return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])
 def chain(v):
  out=[]
  for x in v:
   while len(out)>=2 and cr(out[-2],out[-1],x)<=0:out.pop()
   out.append(x)
  return out
 return tuple(chain(p)[:-1]+chain(p[::-1])[:-1])

@lru_cache(maxsize=2048)
def edges(g):
 H=hull(g);return tuple((b[0]-a[0],b[1]-a[1]) for a,b in zip(H,H[1:]+H[:1]))

@lru_cache(maxsize=65536)
def mixed_interval(g,h,T):
 """All relative slopes gamma in [-4T,4T] with V(g,S_gamma h)<=T.
 Edge supports switch only when the edge slopes agree. Exact rational.
 """
 E=edges(g);P=hull(h);G=edges(h);M=4*T
 xs=sorted({-M,M}|{v/w-z/y for w,v in E for y,z in G if w and y and -M<v/w-z/y<M})
 def val(a):return sum(max(v*x-w*(y+a*x) for x,y in P) for w,v in E)/2
 ys=[val(x) for x in xs];ends=[]
 for x,y in zip(xs,ys):
  if y<=T:ends.append(x)
 for x,u,y,v in zip(xs,xs[1:],ys,ys[1:]):
  if (y<T<v) or (v<T<y):ends.append(x+(u-x)*(T-y)/(v-y))
 if not ends:return None
 return min(ends),max(ends)

@lru_cache(maxsize=32768)
def pair_bounds(graphs,T):
 n=len(graphs);ans=[]
 # A necessary exact difference-constraint system for all shears.
 dist=[[None]*n for _ in range(n)]
 for i in range(n):dist[i][i]=F(0)
 for i in range(n):
  for j in range(i+1,n):
   I=mixed_interval(graphs[i],graphs[j],T)
   if I is None:return None
   l,u=I
   if i==0:l=max(l,-2*T);u=min(u,2*T)
   if l>u:return None
   dist[i][j]=u;dist[j][i]=-l
 for k in range(n):
  for i in range(n):
   for j in range(n):
    if dist[i][k] is not None and dist[k][j] is not None:
     v=dist[i][k]+dist[k][j]
     if dist[i][j] is None or v<dist[i][j]:dist[i][j]=v
 if any(dist[i][i]<0 for i in range(n)):return None
 for i in range(n):
  for j in range(i+1,n):ans.append((i,j,-dist[j][i],dist[i][j]))
 return tuple(ans)

@lru_cache(maxsize=16384)
def point_height(D,t):
 # Every symmetric trapezoid of height h must be contained in some
 # unit-width placement. Its plateau lies within delta+2h^2 of each
 # corresponding support edge. Concavity supplies the pointwise bound.
 if t<=0:return F(0)
 out=F(0)
 if t>D:out=min(F(1,2),sqfloor((t-D)/2))
 for h in (sqfloor(D/2,1000),F(1,2)):
  if h>0:out=max(out,h*min(F(1),t/(D+2*h*h)))
 return out

class BandModel(Model):
 def __init__(self,T,lo=None,hi=None,use_c1=True):
  super().__init__(T,use_c1=use_c1)
  if lo is not None:self.Wlo=max(self.Wlo,lo)
  if hi is not None:self.D=min(self.D,hi-1)
  assert F(1)<=self.Wlo<=1+self.D<F(3,2)

class StrongBox(ProfileBox):
 def __init__(self,m,A):
  super().__init__(m,A)
  if self.impossible:return
  self.pairs=pair_bounds(tuple(self.graphs),m.target)
  if self.pairs is None:self.impossible=True;return
  def row(d,b):self.rows.append((tuple(sorted((j,F(v)) for j,v in d.items() if v)),F(b)))
  for j,x in enumerate(self.X):
   h=point_height(m.D,min(x-self.X[0],self.X[-1]-x))
   if h>0:row({j:-1,self.N+j:1},-h)
  # z_i=e_i1-e_i0. Translation in the tilted rounding does not change z.
  def slope(i,k,d):
   if i:
    e=2*self.N+2*(i-1);d[e]=d.get(e,0)-k;d[e+1]=d.get(e+1,0)+k
  for i in range(1,len(self.graphs)):
   d={};slope(i,1,d);row(d,m.M);row({j:-v for j,v in d.items()},m.M)
  for i,j,l,u in self.pairs:
   d={};slope(j,1,d);slope(i,-1,d);row(d,u);row({j:-v for j,v in d.items()},-l)

# Parse the old shape only to supply deterministic branching hints.
def hint_tree(file,m):
 data=json.loads(Path(file).read_text());raw=zlib.decompress(base64.b64decode(data['tree'],validate=True));assert len(raw)==data['nodes'] and hashlib.sha256(raw).hexdigest()==data['sha256'];i=0
 def parse(root=False):
  nonlocal i
  t=raw[i];i+=1
  n=0 if t in (0,63) else (1 if root else len(m.arrays[t-64])) if t>=64 else 2
  return (t,tuple(parse() for _ in range(n)))
 r=parse(True);assert i==len(raw);return r

def run_tree(m,hint,limit=500000):
 stack=[((),hint,0)];raw=bytearray();literal=[];counts=Counter();low=None;started=time.monotonic()
 while stack:
  A,guide,dep=stack.pop();A=m.restrict(A)
  if len(raw)>=limit or dep>120:raise RuntimeError(('unfinished',len(raw),len(stack)+1,dep,A))
  if A is None:raw.append(63);counts['empty']+=1;continue
  b=StrongBox(m,A)
  if b.impossible:raw.append(62);counts['profile_or_pair']+=1;continue
  R,lb,w,phase=b.solve()
  if w is not None:
   raw.append(61 if phase else 0);counts['phase' if phase else 'dual']+=1;literal.append(w)
   if not phase:low=lb if low is None else min(low,lb)
  else:
   t,hs=guide if guide else (0,());p=None;k=None
   if not A:k,p='add',0
   elif t>=64 and t-64 not in {g for g,o,a,z in A}:k,p='add',t-64
   elif 1<=t<=60 and t-1<len(A) and A[t-1][2]<A[t-1][3]:k,p='split',t-1
   else:
    hs=();rad=max((d-c for g,o,c,d in A),default=F(0))
    if R.success and rad<=F(1,100) and R.fun<float(m.target)+.0001 and len(A)<14:
     p,gap=choose_graph(b,R)
     if gap<=.00005:p=None
    if p is not None:k='add'
    else:
     if rad==0:raise RuntimeError(('unresolved exact shift',A,lb))
     k='split';p=max(range(len(A)),key=lambda i:A[i][3]-A[i][2])
   C=m.children(A,k,p)
   if len(hs)!=len(C):hs=tuple(None for _ in C)
   raw.append(64+p if k=='add' else 1+p);counts[k]+=1;stack.extend(reversed([(c,h,dep+1) for c,h in zip(C,hs)]))
  if len(raw)%1000==0:print('BAND',m.Wlo,1+m.D,len(raw),len(stack),dict(counts),'min',float(low) if low is not None else None,'sec',round(time.monotonic()-started,1),flush=True)
 return bytes(raw),literal,counts,low

def main():
 p=argparse.ArgumentParser();p.add_argument('--guide',default=str(Path(__file__).with_name('global3625_skeleton.json')));p.add_argument('--target',default='37/100');p.add_argument('--lo');p.add_argument('--hi');p.add_argument('--out',required=True);p.add_argument('--limit',type=int,default=500000);p.add_argument('--verify',action='store_true');p.add_argument('--no-c1',action='store_true');a=p.parse_args();T=F(a.target);m=BandModel(T,F(a.lo) if a.lo else None,F(a.hi) if a.hi else None,use_c1=not a.no_c1);base.ProfileBox=StrongBox
 print('PROFILE BAND',T,m.Wlo,1+m.D,flush=True)
 if a.verify:
  r=json.loads(Path(a.out).read_text());assert F(r['T'])==T and F(r['Wlo'])==m.Wlo and F(r['Whi'])==1+m.D and r['use_c1']==(not a.no_c1);raw=base64.b64decode(r['tree'],validate=True);assert hashlib.sha256(raw).hexdigest()==r['sha256'];c,lb=verify_tree(m,(),raw,r.get('literal'));print('BAND VERIFY PASS',len(raw),dict(c),'min',lb,flush=True)
 else:
  raw,literal,c,lb=run_tree(m,hint_tree(a.guide,m),a.limit);data={'T':str(T),'Wlo':str(m.Wlo),'Whi':str(1+m.D),'use_c1':not a.no_c1,'tree':base64.b64encode(raw).decode(),'sha256':hashlib.sha256(raw).hexdigest(),'literal':literal};Path(a.out).write_text(json.dumps(data,separators=(',',':')));print('BAND GENERATE PASS',len(raw),dict(c),'min',lb,flush=True)
if __name__=='__main__':main()
