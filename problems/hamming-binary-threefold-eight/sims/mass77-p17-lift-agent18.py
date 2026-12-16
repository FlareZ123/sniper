from itertools import combinations
from collections import Counter
E=[x for x in range(512) if x.bit_count()%2==0]
IX={x:i for i,x in enumerate(E)}
G=[511^(1<<i) for i in range(9)]
NEI=[[IX[x^g] for g in G] for x in E]
EDGES=list(combinations(range(10),2)); MASK=[sum(1<<j for j in e if j!=9) for e in EDGES]
CH=[[(-1)**((x&m).bit_count()%2) for m in MASK] for x in E]
SWITCH=[sum((c==-1)<<i for i,c in enumerate(ch)) for ch in CH]

def rows_to_w(rows):return tuple(sorted((x if x.bit_count()%2==0 else x^511,1 if x.bit_count()%2==0 else 2) for x in rows))

def rank9():
 for l in open(__import__('sys').argv[1]):
  if l.startswith('W '):yield rows_to_w(list(map(int,l.split()[1:])))

def residues(w):return [sum(a*(-1)**((x&m).bit_count()%2) for x,a in w)%3 for m in MASK]

def bases():
 seen=set(); stats=Counter(); counts=Counter()
 for name,ws in [('r9',rank9())]:
  for w0 in ws:
   a0=residues(w0);nz=sum((a!=0)<<j for j,a in enumerate(a0));ng=sum((a==2)<<j for j,a in enumerate(a0));s=nz.bit_count()
   for sign in [1,2]:
    w1=tuple((x,sign*a%3) for x,a in w0);h1=sum(a==1 for x,a in w1);h2=17-h1;h3=(75-h1-2*h2)//3
    if h1+h3<21:continue
    n0=ng if sign==1 else ng^nz
    for z,sw in zip(E,SWITCH):
     neg=n0^(sw&nz);q=neg.bit_count();K0=45-s+3*q
     if K0>45:continue
     w=tuple(sorted((x^z,a) for x,a in w1));key=w
     if key in seen:continue
     seen.add(key);counts[name,s,q,h1]+=1
     ar=[0 if not ((nz>>j)&1) else 2 if (neg>>j)&1 else 1 for j in range(45)]
     yield name,w,ar,K0,h3
 print('BASE COUNTS',sorted(counts.items()),'total',len(seen))

def run():
 stat=Counter();st2=Counter()
 for name,w,a,K0,H3 in bases():
  stat[name,'bases']+=1
  # check ternary code conditions directly on retained bases
  assert len(w)==17 and sum(v for _,v in w)%3==0
  assert all(sum(v*(-1)**((x&m).bit_count()%2) for x,v in w)%3==0 for m in [sum(1<<j for j in e) for e in combinations(range(9),3)])
  assert a==residues(w)
  u=[1 if x==0 else 0 if x==1 else -1 for x in a]
  D=[0]*10
  for (i,j),x in zip(EDGES,u):D[i]+=x;D[j]+=x
  par=sum((x&1)<<i for i,x in enumerate(D))
  # budget <=45, exact K=1 mod4 and common parity, t odd positive
  choices=[]
  for j,((i,k),x,aa) in enumerate(zip(EDGES,u,a)):
   alt=[(y,2*y*y-y-(2*x*x-x)) for y in range(-5,6) if y!=x and (1-y)%3==aa and 0<2*y*y-y-(2*x*x-x)<=45-K0]
   if alt:choices.append((j,(1<<i)|(1<<k),alt))
  r=[0]*256
  for x,v in w:r[IX[x]]=v
  rr=[sum(r[y] for y in n) for n in NEI]
  def test(K,par,U):
   stat[name,'arrays']+=1
   if K%4!=1 or U%4!=1 or U<5 or par not in (0,1023):return
   stat[name,'spectral']+=1
   t=[(33-sum((1-4*v)*cc for v,cc in zip(u,ch)))//8 for ch in CH]
   if min(t)<1 or any(x%2!=1 for x in t):return
   stat[name,'tpositive']+=1
   b=[(v-rn-2*ri)//3 for v,rn,ri in zip(t,rr,r)]
   assert all((v-rn-2*ri)%3==0 for v,rn,ri in zip(t,rr,r))
   if min(b)<0:return
   stat[name,'bpositive']+=1
   can=[i for i,bi in enumerate(b) if r[i]==0 and bi>=2 and all(b[j]>=1 for j in NEI[i])]
   if len(can)<H3:return
   stat[name,'cap']+=1
   # forced sites and exact binary h feasibility, first necessary sums in b
   # f=b-Rh-2h nonnegative; all h=1 sites require Rf=0.
   print('SURVIVOR',name,K,H3,len(can),w,u,b,flush=True)
  def dfs(j,K,par,U):
   test(K,par,U)
   for i in range(j,len(choices)):
    ei,bit,alt=choices[i];old=u[ei]
    for y,inc in alt:
     if K+inc<=45:
      u[ei]=y;dfs(i+1,K+inc,par^(bit if (y-old)&1 else 0),U+y-old)
    u[ei]=old
  dfs(0,K0,par,sum(u))
 print('STATS',sorted(stat.items()))
 assert stat==Counter({('r9','arrays'):1995,('r9','bases'):11,('r9','spectral'):25,('r9','tpositive'):5}),stat
 print('PASS: all rank-nine weight-17 candidates excluded')
if __name__=='__main__':run()
