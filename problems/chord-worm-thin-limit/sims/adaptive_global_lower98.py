#!/usr/bin/env python3
"""Exact unrestricted thin-worm lower certificate using adaptive shift boxes.
Run without -O. SciPy only proposes branches/dual weights. The exact
standard-library verifier reconstructs all continuous shift intervals.
"""
from fractions import Fraction as F
from itertools import combinations
from math import lcm
import argparse,json,os

TARGET=F(9,25)
Q=10**9

TEST_KNOTS=[
 [(0,0),(12,F(1,4)),(36,-F(1,4)),(48,0)],
 [(0,0),(20,F(493,1000)),(48,0)],
 [(4*j,F(y,100000)) for j,y in enumerate([0,-7173,-14345,-6844,658,8159,15660,23162,14396,5631,-3134,-11900,0])],
 [(0,0),(24,F(1,2)),(48,0)],
 [(4*j,F(y,100000)) for j,y in enumerate([0,12933,25865,38798,32204,25610,19017,12423,5829,-764,-7358,-3679,0])],
 [(0,F(0,1)),(2,F(801,10000)),(4,F(16021,100000)),(6,F(24031,100000)),(8,F(16021,50000)),(10,F(14547,50000)),(12,F(26147,100000)),(14,F(29,125)),(16,F(5063,25000)),(18,F(3461,20000)),(20,F(7179,50000)),(22,F(1141,10000)),(24,F(8463,100000)),(26,F(1379,25000)),(28,F(321,12500)),(30,F(-379,100000)),(32,F(-1663,50000)),(34,F(-3137,50000)),(36,F(-9221,100000)),(38,F(-1521,12500)),(40,F(-1947,20000)),(42,F(-7301,100000)),(44,F(-4867,100000)),(46,F(-1217,50000)),(48,F(0,1))], # F56
 [(0,F(0,1)),(4,F(2763,10000)),(48,F(0,1))], # T-1/12
 [(0,F(0,1)),(4,F(1863,10000)),(44,F(-1863,10000)),(48,F(0,1))], # S-1/12
 [(0,F(0,1)),(8,F(1863,5000)),(48,F(0,1))], # T-1/6
 [(0,F(0,1)),(8,F(2357,10000)),(40,F(-2357,10000)),(48,F(0,1))], # S-1/6
 [(0,F(0,1)),(12,F(433,1000)),(48,F(0,1))], # T-1/4
 [(0,F(0,1)),(16,F(2357,5000)),(48,F(0,1))], # T-1/3
 [(0,F(0,1)),(16,F(2357,10000)),(32,F(-2357,10000)),(48,F(0,1))], # S-1/3
 [(0,F(0,1)),(20,F(1863,10000)),(28,F(-1863,10000)),(48,F(0,1))], # S-5/12
 [(0,F(0,1)),(4,F(671,20000)),(8,F(671,10000)),(12,F(2013,20000)),(16,F(671,5000)),(20,F(833,20000)),(24,F(-5091,100000)),(28,F(-7173,50000)),(32,F(-23601,100000)),(36,F(-4107,12500)),(40,F(-1369,6250)),(44,F(-1369,12500)),(48,F(0,1))], # W2
 [(0,F(0,1)),(4,F(8459,100000)),(8,F(8459,50000)),(12,F(4951,50000)),(16,F(1443,50000)),(20,F(-413,10000)),(24,F(-5573,50000)),(28,F(-9081,50000)),(32,F(-12589,50000)),(36,F(-16097,50000)),(40,F(-21463,100000)),(44,F(-10731,100000)),(48,F(0,1))], # W3
 [(0,F(0,1)),(4,F(3087,50000)),(8,F(12347,100000)),(12,F(3137,50000)),(16,F(1,500)),(20,F(-2937,50000)),(24,F(-2987,25000)),(28,F(-18021,100000)),(32,F(-4819,20000)),(36,F(-30169,100000)),(40,F(-7881,25000)),(44,F(-7881,50000)),(48,F(0,1))], # W4
 [(0,F(0,1)),(4,F(3113,50000)),(8,F(3113,25000)),(12,F(9339,50000)),(16,F(2093,20000)),(20,F(563,25000)),(24,F(-5961,100000)),(28,F(-7087,50000)),(32,F(-22387,100000)),(36,F(-30601,100000)),(40,F(-51,250)),(44,F(-51,500)),(48,F(0,1))], # W5
 [(0,F(0,1)),(4,F(8897,100000)),(8,F(14387,100000)),(12,F(2189,25000)),(16,F(781,25000)),(20,F(-2507,100000)),(24,F(-8139,100000)),(28,F(-1377,10000)),(32,F(-9701,50000)),(36,F(-25033,100000)),(40,F(-6133,20000)),(44,F(-3833,25000)),(48,F(0,1))], # W17
 [(0,F(0,1)),(4,F(-14313,100000)),(8,F(-229,800)),(12,F(-14661,50000)),(16,F(-21799,100000)),(20,F(-3569,25000)),(24,F(-6753,100000)),(28,F(771,100000)),(32,F(4147,50000)),(36,F(15817,100000)),(40,F(2109,20000)),(44,F(659,12500)),(48,F(0,1))], # W18
 [(0,F(0,1)),(4,F(663,5000)),(8,F(2401,50000)),(12,F(-731,20000)),(16,F(-757,6250)),(20,F(-2057,10000)),(24,F(-13417,100000)),(28,F(-783,12500)),(32,F(889,100000)),(36,F(4021,50000)),(40,F(3039,20000)),(44,F(7597,100000)),(48,F(0,1))], # W19
 [(0,F(0,1)),(4,F(-14601,100000)),(8,F(-8223,100000)),(12,F(-369,20000)),(16,F(4533,100000)),(20,F(10911,100000)),(24,F(17289,100000)),(28,F(10911,100000)),(32,F(4533,100000)),(36,F(-369,20000)),(40,F(-8223,100000)),(44,F(-14601,100000)),(48,F(0,1))], # W20
 [(0,F(0,1)),(4,F(893,12500)),(8,F(14287,100000)),(12,F(5599,100000)),(16,F(-309,10000)),(20,F(-5889,50000)),(24,F(-10233,50000)),(28,F(-5831,20000)),(32,F(-30747,100000)),(36,F(-32339,100000)),(40,F(-21559,100000)),(44,F(-539,5000)),(48,F(0,1))], # W24
 [(0,F(0,1)),(4,F(15893,100000)),(8,F(15893,50000)),(12,F(13113,50000)),(16,F(4133,20000)),(20,F(472,3125)),(24,F(1193,12500)),(28,F(3983,100000)),(32,F(-1577,100000)),(36,F(-3569,50000)),(40,F(-6349,50000)),(44,F(-6349,100000)),(48,F(0,1))], # W28
 [(0,F(0,1)),(4,F(-1883,12500)),(8,F(-3561,50000)),(12,F(41,5000)),(16,F(4381,50000)),(20,F(522,3125)),(24,F(5041,50000)),(28,F(3459,100000)),(32,F(-791,25000)),(36,F(-4893,50000)),(40,F(-16409,100000)),(44,F(-2051,25000)),(48,F(0,1))], # W32
 [(0,F(0,1)),(4,F(-7721,50000)),(8,F(-9213,100000)),(12,F(-373,12500)),(16,F(1623,50000)),(20,F(379,4000)),(24,F(1963,12500)),(28,F(7613,100000)),(32,F(-479,100000)),(36,F(-857,10000)),(40,F(-16661,100000)),(44,F(-8331,100000)),(48,F(0,1))], # W36
 [(0,F(0,1)),(6,F(433,2000)),(42,F(-433,2000)),(48,F(0,1))], # S-1/8
 [(0,F(0,1)),(14,F(493,2000)),(34,F(-493,2000)),(48,F(0,1))], # S-7/24
 [(0,F(0,1)),(22,F(1381,10000)),(26,F(-1381,10000)),(48,F(0,1))], # S-11/24
 [(0,F(0,1)),(2,F(-759,25000)),(4,F(-6071,100000)),(6,F(-9107,100000)),(8,F(-12143,100000)),(10,F(-8711,100000)),(12,F(-5279,100000)),(14,F(-1847,100000)),(16,F(99,6250)),(18,F(627,12500)),(20,F(264,3125)),(22,F(297,2500)),(24,F(957,6250)),(26,F(2343,12500)),(28,F(887,4000)),(30,F(25607,100000)),(32,F(29039,100000)),(34,F(32471,100000)),(36,F(35903,100000)),(38,F(29919,100000)),(40,F(4787,20000)),(42,F(17951,100000)),(44,F(374,3125)),(46,F(187,3125)),(48,F(0,1))], # F52
 [(0,F(0,1)),(2,F(7997,100000)),(4,F(15993,100000)),(6,F(2399,10000)),(8,F(31987,100000)),(10,F(5807,20000)),(12,F(6521,25000)),(14,F(23133,100000)),(16,F(10091,50000)),(18,F(17231,100000)),(20,F(357,2500)),(22,F(11329,100000)),(24,F(4189,50000)),(26,F(2713,50000)),(28,F(99,4000)),(30,F(-119,25000)),(32,F(-3427,100000)),(34,F(-3189,50000)),(36,F(-9329,100000)),(38,F(-307,2500)),(40,F(-307,3125)),(42,F(-921,12500)),(44,F(-307,6250)),(46,F(-307,12500)),(48,F(0,1))], # F60
]


def interp(g,x):
 for (a,y),(b,z) in zip(g,g[1:]):
  if a<=x<=b:return y+(z-y)*(x-a)/(b-a)
 raise ValueError(x)

def graph_knots():
 G=[tuple((F(j,24),F(12,7)*F(j,24)*(1-F(j,24))) for j in range(25))]
 for knots in TEST_KNOTS:
  # Remove redundant collinear intermediate vertices (exactly).
  out=[]
  for x,y in knots:
   v=(F(x,48),F(y))
   while len(out)>=2 and (out[-1][1]-out[-2][1])*(v[0]-out[-1][0])==(v[1]-out[-1][1])*(out[-1][0]-out[-2][0]):out.pop()
   out.append(v)
  G.append(tuple(out))
 for g in G:
  assert g[0]==(0,0) and g[-1]==(1,0)
  assert all(a<b for (a,y),(b,z) in zip(g,g[1:]))
  assert sum((z-y)**2/(b-a) for (a,y),(b,z) in zip(g,g[1:]))<=1
 assert G[0]==tuple(sorted((1-x,y) for x,y in G[0]))
 return G

class Model:
 def __init__(self):
  self.D=4*TARGET-1;G=graph_knots();self.anchor=G[0];self.arrays=[]
  for g in G[1:]:
   self.arrays.append(sorted({tuple(sorted((1-x if r else x,s*y) for x,y in g)) for s in (-1,1) for r in (False,True)}))
  assert len(self.arrays[0])==2 and self.arrays[0][0]==tuple(sorted((1-x,y) for x,y in self.arrays[0][1]))
 def restrict(self,ass):
  low=max([F(0)]+[a for g,o,a,b in ass]);high=min([F(0)]+[b for g,o,a,b in ass])
  if low-high>self.D:return None
  ans=tuple((g,o,max(a,low-self.D),min(b,high+self.D)) for g,o,a,b in ass)
  if any(a>b for g,o,a,b in ans):return None
  return ans
 def model(self,ass):
  mid=[(a+b)/2 for g,o,a,b in ass];rad=max([F(0)]+[(b-a)/2 for g,o,a,b in ass]);X=sorted({x for x,y in self.anchor}|{x+s for (g,o,a,b),s in zip(ass,mid) for x,y in self.arrays[g][o]});N=len(X);n=2*N+2*len(ass);idx={x:i for i,x in enumerate(X)}
  c=[F(0)]*n
  for j in range(N-1):
   d=(X[j+1]-X[j])/2;c[j]+=d;c[j+1]+=d;c[N+j]-=d;c[N+j+1]-=d
  rows=[]
  def append(d,b):rows.append((tuple(sorted((j,F(k)) for j,k in d.items() if k)),F(b)))
  for j in range(1,N-1):
   dx=X[j]-X[j-1];dy=X[j+1]-X[j]
   append({j-1:dy,j:-(dx+dy),j+1:dx},0);append({N+j-1:-dy,N+j:dx+dy,N+j+1:-dx},0)
  for j in (0,N-1):append({j:-1,N+j:1},0)
  for x,y in self.anchor:j=idx[x];append({j:-1},-y);append({N+j:1},y)
  for p,((g,o,a,b),s) in enumerate(zip(ass,mid)):
   e=2*N+2*p
   for x,y in self.arrays[g][o]:
    j=idx[x+s];append({j:-1,e:1-x,e+1:x},-y);append({N+j:1,e:-(1-x),e+1:-x},y)
  factor=1+4*rad/max(F(1),X[-1]-X[0]-2*rad)
  return c,rows,X,n,factor,rad
 def bound(self,c,rows,weights):
  # A X<=b, |X|<=1, w>=0: Q*c.X >= -w.b - ||Q*c+w^T A||_1.
  res=[Q*k for k in c];val=F(0);last=-1
  for i,w in weights:
   assert type(i) is int and type(w) is int and last<i<len(rows) and w>0
   last=i;d,b=rows[i];val-=w*b
   for j,k in d:res[j]+=w*k
  val-=sum(abs(r) for r in res)
  return val/Q
 def children(self,ass,kind,p):
  assert type(p) is int
  if kind=='split':
   assert 0<=p<len(ass)
   g,o,a,b=ass[p];assert a<b;m=(a+b)/2
   return [ass[:p]+((g,o,a,m),)+ass[p+1:],ass[:p]+((g,o,m,b),)+ass[p+1:]]
  assert kind=='add' and 0<=p<len(self.arrays) and p not in {g for g,o,a,b in ass}
  lo=max([F(0)]+[a for g,o,a,b in ass])-self.D;hi=min([F(0)]+[b for g,o,a,b in ass])+self.D;assert lo<=hi
  if not ass:
   # Reflection about x=1/2 fixes the parabola, reverses S. Hence the
   # first zigzag's orientation can be chosen, but its shift remains free.
   assert p==0
   return [((0,0,lo,hi),)]
  return [ass+((p,o,lo,hi),) for o in range(len(self.arrays[p]))]
 def verify(self,filename):
  table={}
  with open(filename) as f:
   for line in f:
    path,rec=json.loads(line);assert path not in table;table[path]=rec
  stack=[('',())];minimum=F(1);cnt=leaves=empty=0;maxdepth=0;maxrad=F(0);used={}
  while stack:
   path,raw=stack.pop();cnt+=1;assert path in table,('missing',path);rec=table.pop(path);ass=self.restrict(raw);maxdepth=max(maxdepth,len(path))
   if ass is None:assert rec==['empty'];empty+=1;continue
   if rec[0]=='leaf':
    c,rows,X,n,factor,rad=self.model(ass);assert 2*TARGET*(1+rad)<=1,(path,rad);maxrad=max(maxrad,rad)
    lb=self.bound(c,rows,rec[1]);assert lb>=TARGET*factor,(path,lb,TARGET*factor)
    minimum=min(minimum,lb/factor);leaves+=1
   else:
    kind,p=rec;used[str(p) if kind=='add' else kind]=used.get(str(p) if kind=='add' else kind,0)+1
    stack.extend((path+str(i),a) for i,a in enumerate(self.children(ass,kind,p)))
  assert not table,('unused records',len(table))
  print('VERIFY PASS',cnt,'nodes',leaves,'dual leaves',empty,'empty leaves','maxdepth',maxdepth,'max leaf radius',maxrad,'min corrected',minimum,float(minimum),'branches',used,flush=True)
  return minimum
 def generate(self,prefix,seconds):
  import numpy as np
  from scipy.optimize import linprog
  from scipy.sparse import csr_matrix
  from time import monotonic
  statefile=prefix+'.state.json';recordfile=prefix+'.jsonl'
  if os.path.exists(statefile):
   with open(statefile) as f:state=json.load(f)
   stack=[(path,tuple((g,o,F(a),F(b)) for g,o,a,b in ass)) for path,ass in state['stack']];offset=state['offset'];total=state['total']
   with open(recordfile,'rb+') as f:assert f.seek(0,2)>=offset;f.truncate(offset)
  else:
   assert not os.path.exists(recordfile),('remove incomplete record file or resume with its state',recordfile)
   stack=[('',())];offset=total=0
  I=np.arange(25);i,j,k=map(np.array,zip(*combinations(I,3)));a=(k-j)/(k-i);b=1-a;DEV=[]
  for O in self.arrays:
   V=np.array([[float(interp(g,F(x,24))) for x in I] for g in O]);DEV.append(V[:,j]-a*V[:,i]-b*V[:,k])
  def select(R,X,unassigned):
   N=len(X);U=R.x[:N];L=R.x[N:2*N];X=np.array(X,float);sl=X[0];sr=X[-1]-1
   S=np.linspace(sl,sr,max(1,int((sr-sl)*48)+1));Y=np.arange(25)/24+S[:,None]
   UU=np.array([np.interp(y,X,U) for y in Y]);LL=np.array([np.interp(y,X,L) for y in Y]);H=UU[:,j]-a*LL[:,i]-b*LL[:,k];K=a*UU[:,i]+b*UU[:,k]-LL[:,j]
   best=0;worst=None
   for g in unassigned:
    V=DEV[g];v=np.maximum((V[None,:,:]-H[:,None,:]).max(axis=2),(-V[None,:,:]-K[:,None,:]).max(axis=2));m=float(v.min())
    if m>best:best=m;worst=g
   return worst
  start=monotonic();cnt=leaves=empty=0;minlb=F(1);used={};minrad=F(1);maxdepth=0;records=[]
  while stack:
   path,raw=stack.pop();ass=self.restrict(raw);cnt+=1;maxdepth=max(maxdepth,len(path))
   if ass is None:rec=['empty'];empty+=1
   else:
    c,rows,X,n,factor,rad=self.model(ass);ind=[];vals=[];ptr=[0];rhs=[]
    for d,y in rows:ind.extend(j for j,k in d);vals.extend(k for j,k in d);ptr.append(len(ind));rhs.append(float(y))
    A=csr_matrix((np.array(vals,float),ind,ptr),shape=(len(rows),n));B=np.array(rhs)
    R=linprog(np.array(c,float),A_ub=A,b_ub=B,bounds=[(-1,1)]*n,method='highs')
    assert R.success,(path,ass,R.message)
    weights=[(i,max(0,int(round(-float(v)*Q)))) for i,v in enumerate(R.ineqlin.marginals)];weights=[(i,w) for i,w in weights if w]
    lb=self.bound(c,rows,weights)
    if lb>=TARGET*factor and 2*TARGET*(1+rad)<=1:
     rec=['leaf',weights];leaves+=1;minlb=min(minlb,lb/factor)
    else:
     unassigned=sorted(set(range(len(self.arrays)))-{g for g,o,a,b in ass})
     # All choices are heuristics only. Exact verifier reconstructs every child.
     if ass and (R.fun>float(TARGET)+.010 or rad>F(1,24) or not unassigned):
      p=max(range(len(ass)),key=lambda p:ass[p][3]-ass[p][2]);assert rad>F(1,2**24),('unresolved narrow box',path,ass,R.fun,lb/factor)
      kind='split';minrad=min(minrad,rad)
     else:
      if not ass:p=0
      else:p=select(R,X,unassigned);p=unassigned[0] if p is None else p
      kind='add'
     rec=[kind,p];used[str(p) if kind=='add' else kind]=used.get(str(p) if kind=='add' else kind,0)+1
     stack.extend(reversed([(path+str(i),a) for i,a in enumerate(self.children(ass,kind,p))]))
   records.append((path,rec))
   if monotonic()-start>=seconds:break
  with open(recordfile,'ab') as f:
   for r in records:f.write((json.dumps(r,separators=(',',':'))+'\n').encode())
   f.flush();os.fsync(f.fileno());offset=f.tell()
  total+=cnt
  with open(statefile+'.tmp','w') as f:json.dump({'stack':[(path,[(g,o,str(a),str(b)) for g,o,a,b in ass]) for path,ass in stack],'offset':offset,'total':total},f,separators=(',',':'))
  os.replace(statefile+'.tmp',statefile)
  print('chunk',cnt,'nodes',leaves,'dual leaves',empty,'empty leaves','total',total,'pending',len(stack),'min corrected',float(minlb),'minrad',float(minrad),'maxdepth',maxdepth,'branches',used,'seconds',round(monotonic()-start,2),flush=True)
  if stack:print('next',stack[-1],flush=True)
  else:print('COMPLETE: run --verify',flush=True)

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--prefix',default='adaptive-lower98');p.add_argument('--seconds',type=float,default=10);p.add_argument('--verify',action='store_true');args=p.parse_args();m=Model()
 print('target',TARGET,'graph count',len(m.arrays)+1,'D',m.D,flush=True)
 if args.verify:
  with open(args.prefix+'.state.json') as f:state=json.load(f)
  assert not state['stack'],'incomplete certificate';m.verify(args.prefix+'.jsonl')
 else:m.generate(args.prefix,args.seconds)
