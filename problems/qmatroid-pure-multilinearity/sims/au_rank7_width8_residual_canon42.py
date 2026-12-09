import sys
from pathlib import Path
from collections import Counter,defaultdict
from functools import reduce
from operator import xor
def mul(a,b):
 r=0
 while b:
  if b&1:r^=a
  b>>=1;a<<=1
  if a&16:a^=19
 return r
M=[[mul(a,b) for b in range(16)] for a in range(16)];iv=[0]+[M[a].index(1) for a in range(1,16)]
B=(1,2,4,8);P=(2,4,8)
def frob4(x):return M[M[x][x]][M[x][x]]
def ev(a,x):return reduce(xor,(a[i] for i in range(4) if x>>i&1),0)
def pack(a):return sum(x<<(4*i) for i,x in enumerate(a))
def unpack(a,n):return [(a>>(4*i))&15 for i in range(n)]
def fmap(cols):return [ev(cols,x) for x in range(16)]
def mat(cols):return [[ev([ev(cols[4*j:4*j+4],t) for j in range(4)],p) for t in range(16)] for p in range(16)]
def basis(gs):
 rows={}
 for x in gs:
  while x:
   i=x.bit_length()-1
   if i in rows:x^=rows[i]
   else:rows[i]=x;break
 return rows
def red(x,rows):
 for i in sorted(rows,reverse=True):
  if x>>i&1:x^=rows[i]
 return x
def scale(x,d):
 a=unpack(x,24);r=[]
 for j in range(6):
  cols=a[4*j:4*j+4]
  r.extend(M[d][ev(cols,M[iv[frob4(d)] if j<3 else iv[d]][t])] for t in B)
 return pack(r)
norms={};Gcache={};cache={}
def normalization(g):
 if g in norms:return norms[g]
 gmap=fmap([0]+unpack(g,3));best=4096;aa=cc=0
 for a in range(1,16):
  r=[gmap[M[a][p]]^M[p][gmap[a]] for p in P]
  for c in range(1,16):
   t=pack([M[c][v] for v in r]);
   if t<best:best=t;aa=a;cc=c
 norms[g]=(best,aa,cc);return norms[g]
def gauge(l,g):
 key=(l,g)
 if key in Gcache:return Gcache[key]
 gg=fmap([0]+unpack(g,3));gs=[]
 for j in range(3):
  for b in (1,l):
   x=[0]*24
   for i,t in enumerate(B):x[12+4*j+i]=M[b][t]
   gs.append(pack(x))
 for i in range(4):
  for b in B:
   S=lambda x:b if x>>i&1 else 0
   gs.append(pack([S(M[p][t])^M[p][S(t)] for p in P for t in B]+[S(M[gg[p]][frob4(t)]) for p in P for t in B]))
 G=basis(gs);Gcache[key]=G;return G
def canonical(l,g,kc,hc):
 key=(l,g,kc,hc)
 if key in cache:return cache[key]
 gmap=fmap([0]+unpack(g,3));g0,z,c=normalization(g);k=mat([0]*4+list(kc));h=mat([0]*4+list(hc));k1=[];h1=[]
 for p in P:
  def kk(w):return k[M[z][p]][w]^M[p][k[z][w]]
  for t in B:
   k1.append(kk(M[iv[z]][M[iv[c]][t]]))
   h1.append(h[M[z][p]][t]^M[p][h[z][t]]^kk(M[iv[z]][M[gmap[z]][frob4(t)]]))
 G=gauge(l,g0);x=red(pack(k1+h1),G);y=min(red(scale(x,d),G) for d in range(1,16))
 cache[key]=(l,g0,y);return cache[key]
ids={};groups=defaultdict(dict);rev=[];cnt=Counter()
for line in Path(sys.argv[1]).read_text().splitlines():
 if not line.startswith('KERNEL '):continue
 a=list(map(int,line.split()[1:]));id,ker,l=a[:3];g=a[15];kc=tuple(a[3:15]);hc=tuple(a[16+4*i+j] for j in range(3) for i in range(4));
 assert all((a[15+4*i]>>(4*j)&15)==M[(g>>(4*j)&15)][frob4(1<<i)] for i in range(4) for j in range(3))
 key=canonical(l,g,kc,hc)
 if key not in ids:ids[key]=len(rev);rev.append(key)
 z=ids[key];groups[id][ker]=z;cnt[(ker,z)]+=1
print('groups',len(groups),'unique',len(rev),'norms',len(norms),'raw',len(cache),'gauge ranks',Counter(map(len,Gcache.values())))
print('unique per ker',[(i,len({g[i] for g in groups.values()})) for i in range(1,8)])
with open(sys.argv[2],'w') as f:
 for i,(l,g,x) in enumerate(rev):
  a=unpack(x,24);k=a[:12];h=a[12:];fields=[i,l]+k
  for j,t in enumerate(B):fields += [pack([M[p][frob4(t)] for p in unpack(g,3)])] + [h[4*l+j] for l in range(3)]
  assert all(0<=fields[14+4*i]<4096 for i in range(4))
  f.write('LOCAL '+' '.join(map(str,fields))+'\n')
with open(sys.argv[3],'w') as f:
 for id,g in groups.items():f.write(' '.join(map(str,[id]+[g[i] for i in range(1,8)]))+'\n')
