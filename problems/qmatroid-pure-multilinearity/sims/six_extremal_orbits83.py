"""Exact semilinear reduction of the 24 six-slope rows."""
import sys,re
from collections import Counter
from itertools import combinations
M=[[0]*16 for _ in range(16)]
for a in range(16):
 for b in range(16):
  x,y=a,b;z=0
  while y:
   if y&1:z^=x
   y>>=1;x<<=1
   if x&16:x^=19
  M[a][b]=z
def scalar(l,z):return M[l][z&15]|(M[l][z>>4]<<4)
def app(c,z):
 v=0
 while z:
  b=z&-z;v^=c[b.bit_length()-1];z^=b
 return v
def span(xs):
 s={0}
 for x in xs:s|={x^y for y in s}
 return s
def basis(xs):
 s={0};bs=[]
 for x in sorted(xs):
  if x not in s:bs.append(x);s|={x^y for y in s}
 return bs
def rk(c):return len(basis(span(c)))
def tr(x):
 y=M[x][x];z=M[y][y]
 return x^y^z^M[z][z]
def sl(v):return {scalar(t,v) for t in range(16)}
Ls={v:sl(v) for v in range(1,256)}
def gfrob(v,k):
 for _ in range(k):v=M[v&15][v&15]|(M[v>>4][v>>4]<<4)
 return v
def equiv(E,H):
 for k in range(4):
  piv={};sol=[0]
  def make(v):
   a,b=v&255,v>>8
   return tuple(scalar(gfrob(1<<j,k),a) for j in range(4))+tuple(scalar(gfrob(1<<j,k),b) for j in range(4))
  for i in range(16):
   v=1<<i;S=make(v);x=sum((app(H,S[j])^app(S,E[j]))<<(8*j) for j in range(8))
   while x:
    z=x.bit_length()-1
    if z in piv:
     y,w=piv[z];x^=y;v^=w
    else:piv[z]=(x,v);break
   if not x:sol+=[t^v for t in sol]
  for v in sol:
   a,b=v&255,v>>8
   if a and b not in Ls[a]:
    S=make(v);assert all(app(H,S[j])==app(S,E[j]) for j in range(8))
    return k,a,b
 return None
reps={2:(0,0,0,121,0,0,0,231),4:(6,12,12,102,96,192,192,6)}
counts=Counter()
for l in sys.stdin:
 m=re.fullmatch(r'tuple (.*?) a,b (\d+) (\d+) mask (\d+) defects (.*?) shifts (.*?) Fcols (.*?)\n',l);assert m,l
 a,b=map(int,m.group(2,3));F=list(map(int,m.group(7).split()));pr=list(map(int,m.group(5).split()));typ=2 if pr[2]==11 else 4
 assert pr==([0,6,11,0,0] if typ==2 else [0,6,0,6,5])
 Es=[]
 for shift in range(16):
  E=tuple(scalar(a,F[i]^scalar(shift,1<<i)) for i in range(8))
  if rk(E)==typ:
   assert tr(M[a][shift])!=b
   Es.append(E)
 assert len(Es)==(1 if typ==2 else 2)
 witnesses=[(i,w) for i,E in enumerate(Es) if (w:=equiv(E,reps[typ])) is not None]
 assert witnesses
 counts[typ]+=1
 print(m.group(1),typ,witnesses[0])
assert counts=={2:16,4:8}
def dot(x,y):return (x&y).bit_count()%2
def orth(s):return {x for x in range(256) if all(dot(x,y)==0 for y in basis(s))}
for typ,E in reps.items():
 W={p:tuple(scalar(p,1<<i)^(E[i] if tr(p) else 0) for i in range(8)) for p in range(16)}
 assert all(rk(c)==8 for p,c in W.items() if p)
 dr=Counter();sr={};sat=[]
 for t in range(17):
  L=sl(16 if t==16 else 1|(t<<4))
  H=span([app(c,k) for c in W.values() for k in basis(L)])
  d=len(basis(H))-4;dr[d]+=1
  if d!=1:continue
  sat.append(t)
  hb=basis(H);kb=basis(L);pb=basis(W.keys())
  rows={sum(dot(f,h)<<i for i,h in enumerate(hb)):rk([sum(dot(f,app(W[p],k))<<i for i,p in enumerate(pb)) for k in kb]) for f in range(256)}
  assert Counter(rows.values())=={0:1,1:1,3:8,4:22}
  sing=[x for x,v in rows.items() if 0<v<4]
  sr[t]=len({tuple(sorted([a,b,a^b])) for a,b in combinations(sing,2) if a^b in sing})
 assert sat==[0,1,2,8,14,16]
 assert dr==({1:6,2:11} if typ==2 else {1:6,3:6,4:5})
 assert sr==({0:0,1:0,2:2,8:2,14:2,16:0} if typ==2 else {t:2 for t in sat})
 fibers=Counter()
 for f in range(1,256):
  K=tuple(w for w in range(256) if all(not dot(f,app(W[p],w)) for p in [1,2,4,8]))
  assert len(K)==16
  fibers[K]+=1
 assert Counter(fibers.values())==({7:6,3:11,1:180} if typ==2 else {7:6,1:213})
 print('PASS',typ,E,dr,sr,Counter(fibers.values()))
