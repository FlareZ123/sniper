#!/usr/bin/env python3
"""Mixed terminal with consecutive pair M_(d-1) and robust shortest word.
Exact finite relative-rank certificate for d=4,5; all actual exponents.
"""
from terminal_six106 import robust, fmask, sym, rank_spec, subset_data, sums, parts
from robust_patterns106 import table, cover
from itertools import product,combinations,combinations_with_replacement
from collections import Counter,defaultdict,deque
from functools import lru_cache,reduce
from fractions import Fraction
import sys

D=int(sys.argv[1]) if len(sys.argv)>1 else 5
L=D-1
P=[p for p in parts(D) if max(p)>0]
E=list(combinations(range(L),2));ED={e:1<<i for i,e in enumerate(E)}
PE=[sum(ED[a,b] for a,b in E if sorted(p[a:a+2])==sorted(p[b:b+2])) for p in P]
PM=[sum(1<<j for j,(a,b) in enumerate(combinations(range(D),2)) if p[a]==p[b]) for p in P]
COARSE=[[PM[j]&~PM[i]==0 for j in range(len(P))] for i in range(len(P))]
@lru_cache(None)
def domain(e):return tuple(i for i in range(len(P)) if e&~PE[i]==0)
@lru_cache(None)
def trace_ok(edges):
 par=list(range(L))
 def root(x):
  while par[x]!=x:x=par[x]
  return x
 for j,(a,b) in enumerate(E):
  if edges>>j&1:par[root(a)]=root(b)
 for a,b in combinations(range(D),2):
  if (b-a)%2:continue
  q=[0]*L
  for t in range(a,b):q[root(t)]+=(-1)**(t-a)
  if not any(q):return False
 return True

def rankmat(rows,p=0):
 if not rows:return 0
 a=[list(map(lambda x:x%p if p else Fraction(x),r)) for r in rows];k=0
 for j in range(len(a[0])):
  i=next((i for i in range(k,len(a)) if a[i][j]),None)
  if i is None:continue
  a[i],a[k]=a[k],a[i]
  if p:a[k]=[(x*pow(a[k][j],-1,p))%p for x in a[k]]
  else:a[k]=[x/a[k][j] for x in a[k]]
  for i in range(k+1,len(a)):
   if a[i][j]:
    z=a[i][j];a[i]=[(x-z*y)%p if p else x-z*y for x,y in zip(a[i],a[k])]
  k+=1
  if k==len(a):break
 return k
@lru_cache(None)
def residue_trace_ok(pi,edges):
 if not edges:return True
 c=P[pi];n=max(c)+1;rows=[]
 for j,(a,b) in enumerate(E):
  if edges>>j&1:
   row=[0]*n
   for i in (a,a+1):row[c[i]]+=1
   for i in (b,b+1):row[c[i]]-=1
   if any(row):rows.append(tuple(row[1:]))
 if not rows:return True
 diffs=[]
 for i,j in combinations(range(n),2):
  x=[0]*n;x[i]=1;x[j]=-1;diffs.append(tuple(x[1:]))
 # Odd primes >64 have identical ranks to Q by Hadamard; if no
 # class equality is forced, generic primes admit a point off the
 # union of the <=10 proper class-equality hyperplanes.
 k=rankmat(rows)
 if all(rankmat(rows+[r])>k for r in diffs):return True
 for p in (3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61):
  if p<n:continue
  if p<=7:
   for tail in __import__('itertools').permutations(range(2,p),n-2):
    x=(1,)+tail
    if all(sum(a*b for a,b in zip(row,x))%p==0 for row in rows):return True
  else:
   k=rankmat(rows,p)
   if all(rankmat(rows+[r],p)>k for r in diffs):return True
 return False

def partition_exists(ds,tr):
 order=sorted(range(4),key=lambda i:len(ds[i]));v=[-1]*4
 def rec(k,te):
  if k==4:return not any(all(i==j or COARSE[v[i]][v[j]] for j in range(4)) for i in range(4))
  i=order[k]
  for p in ds[i]:
   t=te
   for j in order[:k]:
    if COARSE[p][v[j]]:t|=tr[4*i+j]
    if COARSE[v[j]][p]:t|=tr[4*j+i]
   if not trace_ok(t) or not residue_trace_ok(p,t) or any(not residue_trace_ok(v[j],t) for j in order[:k]):continue
   v[i]=p
   if rec(k+1,t):return True
  return False
 return rec(0,0)

S=[]
for a in range(1,D+1):
 S.append((a,a,a,a,a,a,'S'))
 for b in range(a+1,D+1):
  S.extend(((a,b,a,b,a,b,'L'),(a,b,b,a,b,a,'R')))
  if b<=a+2:S.append((a,b,a,a,b,b,'M'))
BITS=[1<<i for i in range(len(S))]
@lru_cache(None)
def bits(m):
 return tuple(i for i in range(len(S)) if m>>i&1)
@lru_cache(None)
def sig(p,i):
 a,b,x,y,u,v,sh=S[i];p=P[p]
 if sh=='M':
  x,y=p[a-1],p[b-1];return (1<<(D*x+y))|(1<<(D*y+x))
 return 1<<(D*p[x-1]+p[y-1])
@lru_cache(None)
def sigset(p,m):
 z=0
 for i in bits(m):z|=sig(p,i)
 return z
@lru_cache(None)
def sigfilter(p,m,ss):return sum(BITS[i] for i in bits(m) if sig(p,i)&ss)
@lru_cache(None)
def compat(i):
 a,b=S[i][:2]
 return sum(BITS[j] for j,s in enumerate(S) if (a,b)==s[:2] or (a not in s[:2] and b not in s[:2] and not (a==b and s[0]==s[1])))
@lru_cache(None)
def tracefilter(m,n):return sum(BITS[i] for i in bits(m) if compat(i)&n)
@lru_cache(None)
def box(m):
 q=[S[i][2:6] for i in bits(m)]
 return tuple(min(x[j] for x in q) for j in range(4)),tuple(max(x[j] for x in q) for j in range(4))
@lru_cache(None)
def edgefilter(m,n):
 if not n:return 0
 lo,hi=box(n)
 return sum(BITS[i] for i in bits(m) if all(lo[k]-1<=S[i][k+2]<=hi[k]+1 for k in range(4)))

N=1<<14
# Exact word tables indexed by target mask, repeated-zero mask, and family.
# For a zero repeated coordinate with no unit factor, pairing every actual
# witness orbit guarantees its nonunit contributions sum to zero.
@lru_cache(None)
def all_tables():
 rb={(t,z):bytearray([D+1])*N for t in range(16) for z in range(4) if not t&z}
 lb={t:bytearray([D+1])*N for t in range(16)}
 for k in range(1,D+1):
  for w in combinations_with_replacement(range(1,15),k):
   c=[sum(h>>i&1 for h in w) for i in range(4)];f=fmask(w);paired=all(w.count(m)>=2 for m in set(w))
   for t in range(16):
    if not all(c[i]>0 if t>>i&1 else c[i]!=1 for i in range(4)):continue
    lb[t][f]=min(lb[t][f],k)
    for z in range(4):
     if z&t:continue
     if all(t>>i&1 or c[i]>=2 or (z>>i)&1 and c[i]==0 and paired for i in range(2)):rb[t,z][f]=min(rb[t,z][f],k)
 for a in list(rb.values())+list(lb.values()):
  for i in range(14):
   b=1<<i
   for f in range(N):
    if f&b and a[f^b]<a[f]:a[f]=a[f^b]
 return rb,lb

@lru_cache(None)
def fam_bounds(t,z,selected):
 rb,lb=all_tables();fam=[f for f in cover if f&selected==selected and rb[t,z][f]>=L]
 if not fam:return None
 allowed=reduce(int.__or__,fam,0)
 # If first pure at a mask which can be included in a robust L-word
 # with the selected masks, it gives forbidden terminal purity.
 forbidden=0
 for h in range(1,15):
  b=1<<(h-1)
  if not allowed&b:continue
  ms=[m for m in range(1,15) if (selected|b)>>(m-1)&1]
  for w in combinations_with_replacement(ms,L):
   if h not in w:continue
   c=[sum(x>>i&1 for x in w) for i in range(4)];paired=all(w.count(m)>=2 for m in set(w))
   if all(c[i]>0 if t>>i&1 else c[i]!=1 for i in range(4)) and all(t>>i&1 or c[i]>=2 or z>>i&1 and c[i]==0 and paired for i in range(2)):
    forbidden|=b;break
 hi={k:max(a[f] for f in fam) for k,a in rb.items()}
 lo={u:(min(lb[u][f] for f in fam) if u else 1) for u in range(16)}
 return allowed,forbidden,hi,lo

def prepare(w,t,case,st):
 top=tuple(a for a,r in case);ty=sorted(set(w));orb=[tuple(rs[j] for a,rs in case) for j in range(len(ty))]
 g=tuple(rs[-1] for a,rs in case);cells=list(product(*(range(a+1) for a in top)))
 idx={v:i for i,v in enumerate(cells)};n=len(cells);gi=idx[g]
 z=sum(1<<j for j in range(2) if not g[j]);fb=fam_bounds(t,z,fmask(w))
 if fb is None:return None,'family'
 allowed,forbidden,hi,lo=fb
 unit=[sum(1<<j for j in range(4) if v[j]==top[j]) for v in cells]
 adj=[set() for v in cells]
 for i,v in enumerate(cells):
  for a in orb:
   for x in product(*(sums([v[j],a[j]]) for j in range(4))):adj[i].add(idx[x])
 def dist(k):
  d=[99]*n;d[k]=0;q=[k]
  for a in q:
   for b in adj[a]:
    if d[b]==99:d[b]=d[a]+1;q.append(b)
  return d
 d=dist(0);e=dist(gi)
 if d[gi]!=L:return None,'short'
 dom=[0]*n
 for i,v in enumerate(cells[1:],1):
  u=unit[i];zz=sum(1<<j for j in range(2) if not v[j]);ax=sum(x!=0 for x in v)==1;h=min(d[i],hi[u,zz]);j=e[i]
  for k,s in enumerate(S):
   a,b,x,y,p,q,sh=s
   if v in st and (a,b,sh)!=(st[v],st[v]+1,'M'):continue
   if min(x,y)<max(1,L-j,lo[u]) or min(p,q)<max(1,D-j):continue
   if max(x,y)>h or max(p,q)>h+1:continue
   if sh=='M' and u and b!=a+1:continue
   if ax and (max(x,y)>2 or b>3):continue
   if ax and u&12 and a==b:continue
   if u==15 and a==1:continue
   if a==1 and u:
    if not allowed>>(u-1)&1:continue
    if (p==1 or q==1) and forbidden>>(u-1)&1:continue
   dom[i]|=BITS[k]
  if not dom[i]:return None,'initial'
 fs=[[] for _ in range(4)];axis=[[] for _ in range(4)];tes=[[[] for _ in range(4)] for _ in range(4)]
 for j in range(4):
  for v in cells:
   if v[j]:continue
   f=[idx[v[:j]+(a,)+v[j+1:]] for a in range(top[j]+1)];f=[a for a in f if a]
   if len(f)>1:fs[j].append(f)
   if not any(v):axis[j]=f
   for k in range(4):
    if k!=j and v[k]==top[k]:tes[k][j].extend(combinations(f,2))
 es=[(a,b) for a in range(1,n) for b in adj[a] if b>a]
 return (cells,dom,fs,axis,tes,es),''

def prime_prune(pr,j,p,sigma):
 cells,base,fs,axis,tes,es=pr;dom=base.copy();c=P[p][sigma-1]
 for i in axis[j]:
  dom[i]=sum(BITS[k] for k in bits(dom[i]) if (S[k][-1]=='M' or P[p][S[k][2]-1]==P[p][S[k][3]-1]) and c in (P[p][S[k][0]-1],P[p][S[k][1]-1]))
  if not dom[i]:return None
 for f in fs[j]:
  ss=(1<<(D*D))-1
  for i in f:ss&=sigset(p,dom[i])
  if not ss:return None
  for i in f:dom[i]=sigfilter(p,dom[i],ss)
 return dom

def prop(pr,parts,dom):
 cells,base,fs,axis,tes,es=pr;dom=dom.copy()
 te=set(e for j in range(4) for k in range(4) if j!=k and COARSE[parts[j]][parts[k]] for e in tes[j][k])
 while True:
  changed=False
  for j,ff in enumerate(fs):
   p=parts[j]
   for f in ff:
    ss=(1<<(D*D))-1
    for i in f:ss&=sigset(p,dom[i])
    if not ss:return 'fiber',None
    for i in f:
     m=sigfilter(p,dom[i],ss)
     if m!=dom[i]:dom[i]=m;changed=True
  for a,b in te:
   m=tracefilter(dom[a],dom[b]);n_=tracefilter(dom[b],m)
   if not m or not n_:return 'trace',None
   if m!=dom[a] or n_!=dom[b]:dom[a]=m;dom[b]=n_;changed=True
  for a,b in es:
   m=edgefilter(dom[a],dom[b]);n_=edgefilter(dom[b],m)
   if not m or not n_:return 'edge',None
   if m!=dom[a] or n_!=dom[b]:dom[a]=m;dom[b]=n_;changed=True
  if not changed:break
 return 'survive',dom

def solve(pr,ds,tr,stop=True):
 cells,base,fs,axis,tes,es=pr;cnt=Counter();witness=None
 for sigma in (1,2):
  local=[]
  for j in range(4):
   q={}
   for p in ds[j]:
    dd=prime_prune(pr,j,p,sigma)
    if dd is not None:q[p]=dd
   local.append(q)
  if not all(local):cnt['local empty']+=1;continue
  order=sorted(range(4),key=lambda j:len(local[j]));v=[-1]*4
  def rec(k,dom,te):
   nonlocal witness
   if k==4:
    cnt['partition specs']+=1
    if any(all(i==j or COARSE[v[i]][v[j]] for j in range(4)) for i in range(4)):cnt['greatest']+=1;return False
    why,dd=prop(pr,v,dom);cnt[why]+=1
    if why=='survive':witness=(sigma,tuple(P[p] for p in v),[(c,[S[i] for i in bits(m)]) for c,m in zip(cells[1:],dd[1:])]);return stop
    return False
   j=order[k]
   for p,pd in local[j].items():
    e=te
    for i in order[:k]:
     if COARSE[p][v[i]]:e|=tr[4*j+i]
     if COARSE[v[i]][p]:e|=tr[4*i+j]
    if not trace_ok(e) or not residue_trace_ok(p,e) or any(not residue_trace_ok(v[i],e) for i in order[:k]):cnt['partial trace']+=1;continue
    if any(not (a&b) for a,b in zip(dom[1:],pd[1:])):cnt['partial fiber']+=1;continue
    dd=[a&b for a,b in zip(dom,pd)]
    v[j]=p
    if rec(k+1,dd,e):return True
   return False
  if rec(0,base.copy(),0):break
 return cnt,witness

def run(t,w):
 cnt=Counter();survs=[]
 for case in product(*(rank_spec(w,t,i) for i in range(4))):
  cnt['spec']+=1;top=tuple(a for a,r in case);sd=[subset_data(w,r) for a,r in case];st={};bad=False
  for m in range(1,1<<L):
   k=m.bit_count()
   for c in product(*(a[m] for a in sd)):
    if not any(c) or c in st and st[c]!=k:bad=True;break
    st[c]=k
   if bad:break
  if bad:cnt['short']+=1;continue
  eq=[0]*4;tr=[0]*16
  for j in range(4):
   fib=defaultdict(list)
   for c,h in st.items():fib[c[:j]+c[j+1:]].append((c,h-1))
   for f in fib.values():
    for (a,x),(b,y) in combinations(f,2):
     if x==y:continue
     e=ED[min(x,y),max(x,y)];eq[j]|=e
     for i in range(4):
      if i!=j and a[i]==top[i]:tr[4*i+j]|=e
  ds=[domain(e) for e in eq]
  if not partition_exists(ds,tr):cnt['prefix']+=1;continue
  pr,why=prepare(w,t,case,st)
  if pr is None:cnt[why]+=1;continue
  cc,ww=solve(pr,ds,tr);cnt.update(cc)
  if ww is not None:survs.append((case,ww))
 print('CASE',t,w,dict(cnt),'SURV_RANKS',len(survs),flush=True)
 if survs:
  with open(f'surv{D}_{t}_{"_".join(map(str,w))}.txt','w') as f:f.write(repr(survs))
 return cnt,len(survs)

if __name__=='__main__':
 pats=table(L);all_tables();tot=Counter();ns=0
 for i,(t,w,_,_) in enumerate(pats):
  if len(sys.argv)>2 and i!=int(sys.argv[2]):continue
  cnt,n=run(t,w);tot.update(cnt);ns+=n
 print('TOTAL',D,dict(tot),'surviving rank specifications',ns,flush=True)
