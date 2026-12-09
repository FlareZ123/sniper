from itertools import combinations
from collections import Counter
from pathlib import Path
import sys
P=int(sys.argv[1]);KMAX=(81-2*P-2-(6 if P%2==0 else 0))
E=[x for x in range(512) if x.bit_count()%2==0];IX={x:i for i,x in enumerate(E)}
G=[511^(1<<i) for i in range(9)];NEI=[[IX[x^g] for g in G] for x in E]
EDGES=list(combinations(range(10),2));MASK=[sum(1<<j for j in e if j!=9) for e in EDGES]
CH=[[(-1)**((x&m).bit_count()%2) for m in MASK] for x in E]
SWITCH=[sum((c==-1)<<i for i,c in enumerate(ch)) for ch in CH]
def rows_to_w(rows):return tuple(sorted((x if x.bit_count()%2==0 else x^511,1 if x.bit_count()%2==0 else 2) for x in rows))
def residues(w):return [sum(a*(-1)**((x&m).bit_count()%2) for x,a in w)%3 for m in MASK]
def rank9():
 for file in sorted(Path(sys.argv[2]).glob('*.out')):
  for l in file.read_text().splitlines():
   if l.startswith('W '):yield rows_to_w(list(map(int,l.split()[1:])))
def bases():
 seen=set();counts=Counter();raw=0;ss=Counter()
 for w0 in rank9():
  raw+=1;assert len(w0)==P and len({x for x,v in w0})==P
  a0=residues(w0);nz=sum((a!=0)<<j for j,a in enumerate(a0));ng=sum((a==2)<<j for j,a in enumerate(a0));s=nz.bit_count();ss[s]+=1
  if 45-s>KMAX:continue
  for sign in [1,2]:
   w1=tuple((x,sign*a%3) for x,a in w0);h1=sum(a==1 for x,a in w1);h2=P-h1
   if (75-h1-2*h2)%3:continue
   h3=(75-h1-2*h2)//3
   if h1+h3<21:continue
   n0=ng if sign==1 else ng^nz
   for z,sw in zip(E,SWITCH):
    neg=n0^(sw&nz);q=neg.bit_count();K0=45-s+3*q
    if K0>KMAX:continue
    w=tuple(sorted((x^z,a) for x,a in w1));key=w
    if key in seen:continue
    seen.add(key);counts[s,q,h1]+=1
    ar=[0 if not ((nz>>j)&1) else 2 if (neg>>j)&1 else 1 for j in range(45)]
    yield w,ar,K0,h3
 print('BASE COUNTS',sorted(counts.items()),'total',len(seen),'raw',raw,'nonzero low counts',sorted(ss.items()),flush=True)
def run():
 stat=Counter();survs=[]
 for w,a,K0,H3 in bases():
  stat['bases']+=1
  assert len(w)==P and sum(v for _,v in w)%3==0
  assert all(sum(v*(-1)**((x&m).bit_count()%2) for x,v in w)%3==0 for m in [sum(1<<j for j in e) for e in combinations(range(9),3)])
  assert a==residues(w)
  u=[1 if x==0 else 0 if x==1 else -1 for x in a]
  D=[0]*10
  for (i,j),x in zip(EDGES,u):D[i]+=x;D[j]+=x
  par=sum((x&1)<<i for i,x in enumerate(D))
  choices=[]
  for j,((i,k),x,aa) in enumerate(zip(EDGES,u,a)):
   alt=[(y,2*y*y-y-(2*x*x-x)) for y in range(-5,6) if y!=x and (1-y)%3==aa and 0<2*y*y-y-(2*x*x-x)<=KMAX-K0]
   if alt:choices.append((j,(1<<i)|(1<<k),alt))
  r=[0]*256
  for x,v in w:r[IX[x]]=v
  rr=[sum(r[y] for y in n) for n in NEI]
  def test(K,par,U):
   stat['arrays']+=1
   if K%4!=1 or U%4!=1 or U<5 or par not in (0,1023):return
   stat['spectral']+=1
   t=[(33-sum((1-4*v)*cc for v,cc in zip(u,ch)))//8 for ch in CH]
   if min(t)<1 or any(x%2!=1 for x in t):return
   stat['tpositive']+=1
   b=[(v-rn-2*ri)//3 for v,rn,ri in zip(t,rr,r)]
   assert all((v-rn-2*ri)%3==0 for v,rn,ri in zip(t,rr,r))
   if min(b)<0:return
   stat['bpositive']+=1
   can=[i for i,bi in enumerate(b) if r[i]==0 and bi>=2 and all(b[j]>=1 for j in NEI[i])]
   if len(can)<H3:return
   stat['cap']+=1
   # Pair compatibility: h sites x,y require Rh+2h <= b at every center.
   canmask=sum(1<<i for i in can);adj={i:0 for i in can}
   for ii,i in enumerate(can):
    for j in can[ii+1:]:
     if j in NEI[i] and (b[i]<3 or b[j]<3):continue
     if any(b[z]<2 for z in set(NEI[i])&set(NEI[j])):continue
     adj[i]|=1<<j;adj[j]|=1<<i
   def clique(S,k):
    if k<=0:return True
    if S.bit_count()<k:return False
    todo=S;vlist=[];cl=[];cc=0
    while todo:
     cc+=1;P=todo
     while P:
      bit=P&-P;v=bit.bit_length()-1;vlist.append(v);cl.append(cc);todo^=bit;P&=~(bit|adj[v])
    for v,z in zip(reversed(vlist),reversed(cl)):
     if z<k:return False
     if clique(S&adj[v],k-1):return True
     S&=~(1<<v)
    return False
   if not clique(canmask,H3):return
   stat['clique']+=1
   print('SURVIVOR',K,H3,len(can),w,u,b,flush=True)
   survs.append((K,H3,w,list(u),b))
  def dfs(j,K,par,U):
   test(K,par,U)
   for i in range(j,len(choices)):
    ei,bit,alt=choices[i];old=u[ei]
    for y,inc in alt:
     if K+inc<=KMAX:
      u[ei]=y;dfs(i+1,K+inc,par^(bit if (y-old)&1 else 0),U+y-old)
    u[ei]=old
  dfs(0,K0,par,sum(u))
 print('STATS',sorted(stat.items()),flush=True)
 print('survivors',len(survs),flush=True)
if __name__=='__main__':run()
