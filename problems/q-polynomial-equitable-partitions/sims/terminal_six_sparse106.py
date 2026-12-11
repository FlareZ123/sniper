#!/usr/bin/env python3
"""Eliminate remaining sparse d=6 terminal cases for p^a q^b r s.
Imports the exact first-stage certificate terminal_six106.py; stdlib only.
All grids consist of retained relative order ranks, not exponent bounds.
"""
from terminal_six106 import *
import heapq
import sys

BITS=[1<<i for i in range(len(S))]
def bits(x):
 while x:
  b=x&-x;yield b.bit_length()-1;x^=b
@lru_cache(None)
def sig(p,i):
 a,b,x,y,u,v,sh=S[i];p=P[p]
 if sh=='M':
  x,y=p[a-1],p[b-1]
  return (1<<(6*x+y))|(1<<(6*y+x))
 return 1<<(6*p[x-1]+p[y-1])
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
def edgefilter(m,n,mixed):
 if not n:return 0
 lo,hi=box(n);ks=range(4) if mixed else (0,2)
 return sum(BITS[i] for i in bits(m) if all(lo[k]-1<=S[i][k+2]<=hi[k]+1 for k in ks))

# Three diagonal cases up to exchanging thin primes and/or sheets.
DIAG=[(4,{1,2,12},(1,1,2,2,12,12)),(4,{1,2,8,12},(1,1,2,2,12,12)),(12,{1,2,4,8},(1,1,2,2,4,8))]
# Four mixed cases up to exchanging repeated and/or thin primes.
MIX=[(4,(2,2,8,8,12)),(4,(0,2,2,12,12)),(12,(2,2,4,4,8)),(12,(0,2,2,4,8))]

def diag_spec(w,t,i):
 ty=sorted(set(w));unit=[bool(h>>i&1) for h in ty]
 if i>=2:yield 1,tuple(int(x) for x in unit)+(int(bool(t>>i&1)),);return
 low=[j for j,x in enumerate(unit) if not x]
 for b in range(1,len(low)+2):
  for vs in product(range(b),repeat=len(low)):
   if not set(range(1,b)).issubset(vs):continue
   s=[b+1]*len(unit)
   for j,x in zip(low,vs):s[j]=x
   yield b+1,tuple(s)+(b,)

def mix_spec(w,t,i,pat):
 for top,rs in rank_spec(w,t,i):
  if i>=2:yield top,rs;continue
  r=dict(zip(sorted(set(w)),rs));g=rs[-1]
  if i==0:
   if pat==0 and not (0<g<r[8]<top and r[2]<g and r[12]<g):continue
   if pat==1 and not (0<g==r[0] and r[2]<g and r[12]<g):continue
   if pat==2 and not (g<r[4]<top and r[2]<r[4] and r[8]<r[4]):continue
   if pat==3 and not (0<g==r[0] and all(r[x]<g for x in (2,4,8))):continue
  elif pat==0 and not (0<g<top and r[8]<g and r[12]<g):continue
  elif pat==1 and not (0<g<top and r[0]<g and r[12]<g):continue
  elif pat==3 and not (0<g<top and all(r[x]<g for x in (0,4,8))):continue
  yield top,rs

def forced(w,case):
 sd=[subset_data(w,r) for a,r in case];st={};full={};L=len(w)
 for m in range(1,1<<L):
  k=m.bit_count();u=any(w[j] and (m>>j&1) for j in range(L))
  for c in product(*(a[m] for a in sd)):
   if not any(c) or c in st and st[c]!=k:return None,None
   st[c]=k
   if u:full[c]=k
 return st,full

def constraints(full,top):
 eq=[0]*4;tr=[0]*16
 for j in range(4):
  fib=defaultdict(list)
  for c,h in full.items():fib[c[:j]+c[j+1:]].append((c,h-1))
  for ff in fib.values():
   for (a,x),(b,y) in combinations(ff,2):
    if x==y:continue
    e=ED[min(x,y),max(x,y)];eq[j]|=e
    for i in range(4):
     if i!=j and a[i]==top[i]:tr[4*i+j]|=e
 return eq,tr

def prepare(w,t,case,st,full,mixed,F=None,pat=None):
 top=tuple(a for a,r in case);ty=sorted(set(w));orb=[tuple(rs[j] for a,rs in case) for j in range(len(ty))]
 g=tuple(rs[-1] for a,rs in case);cells=list(product(*(range(a+1) for a in top)))
 idx={v:i for i,v in enumerate(cells)};n=len(cells);gi=idx[g]
 unit=[sum(1<<j for j in range(4) if v[j]==top[j]) for v in cells]
 adj=[set() for v in cells];up=[set() for v in cells]
 for i,v in enumerate(cells):
  for a,h in zip(orb,ty):
   for x in product(*(sums([v[j],a[j]]) for j in range(4))):
    j=idx[x];adj[i].add(j)
    if h:up[i].add(j)
 def dist(k):
  d=[99]*n;d[k]=0;q=[k]
  for a in q:
   for b in adj[a]:
    if d[b]==99:d[b]=d[a]+1;q.append(b)
  return d
 d=dist(0);e=dist(gi)
 if d[gi]!=(5 if mixed else 6):return None,'short'
 if mixed:
  # Marked distances: a path with at least one unit witness gives purity at length+1.
  du=[99]*n
  for a in range(n):
   for b in up[a]:du[b]=min(du[b],d[a]+1)
  q=[(du[i],i) for i in range(n) if du[i]<99];heapq.heapify(q)
  while q:
   x,a=heapq.heappop(q)
   if x!=du[a]:continue
   for b in adj[a]:
    if du[b]>x+1:du[b]=x+1;heapq.heappush(q,(x+1,b))
  F={1,2,8,12} if t==4 else {1,2,4,8}
  allowT={4} if pat==0 else {4,8} if pat==1 else {12}
  dl={0:0,4:2,8:1,12:1} if t==4 else {0:0,4:1,8:1,12:2}
  dh={0:0,4:2,8:1 if pat==0 else 2,12:1} if t==4 else dl
 else:
  allowT={4,8} if F=={1,2,12} else {4} if F=={1,2,8,12} else {12}
  dl={0:0,4:1 if 4 in F else 2,8:1 if 8 in F else 2,12:1 if 12 in F else 2}
 dom=[0]*n
 for i,v in enumerate(cells[1:],1):
  u=unit[i];axis=sum(x!=0 for x in v)==1;h=d[i];j=e[i]
  if mixed:
   hi=4-(u&3).bit_count()+dh[u&12];lo=(u&3).bit_count()+dl[u&12]
  else:
   lo=sum(2 if v[k]==g[k] else 1 if v[k]==top[k] else 0 for k in range(2))+dl[u&12]
  for k,s in enumerate(S):
   a,b,x,y,p,q,sh=s
   if sh=='M' and u and b!=a+1:continue
   if axis and (max(x,y)>2 or b>3):continue
   if axis and u&12 and a==b:continue
   if u==15 and a==1:continue
   if mixed:
    if v in st and (x!=st[v] or y!=st[v] or sh!='M'):continue
    if v in full and b!=full[v]+1:continue
    if min(x,y)<max(1,5-j,lo) or min(p,q)<max(1,6-j):continue
    if max(x,y)>min(h,hi) or max(p,q)>min(h+2,du[i]+1,hi+1):continue
    if a==1 and u and u not in F:continue
    if b==6 and (u not in allowT or (a,sh)!=(5,'M')):continue
    if a==1 and pat in (0,1,3):
     if v[0]>=g[0] and v[1]>=g[1]:continue
     if (u==1 and v[1]>=g[1]) or (u==2 and v[0]>=g[0]):continue
     if t==4 and u==12 and (v[0]>=g[0] or v[1]>=g[1]):continue
     if t==4 and u==8 and (v[0]==g[0] or v[1]==g[1]):continue
     if ((pat==1 and u==8) or (pat==3 and u in (4,8))) and (v[0]>=g[0] or v[1]>=g[1]):continue
   else:
    if v in st and x!=st[v]:continue
    if x<max(1,6-j,lo) or x>h or p>h+1:continue
    if x==1:
     if u and u not in F:continue
     if v[0]==g[0] or v[1]==g[1]:continue
     if v[0]>=g[0] and v[1]>=g[1]:continue
     if u&12 and (v[0]>=g[0] or v[1]>=g[1]):continue
    if b==6 and u not in (4,8,12):continue
    if p==6 and u not in allowT:continue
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

def prime_prune(pr,j,p):
 cells,base,fs,axis,tes,es=pr;dom=base.copy()
 for i in axis[j]:
  dom[i]=sum(BITS[k] for k in bits(dom[i]) if S[k][-1]=='M' or P[p][S[k][2]-1]==P[p][S[k][3]-1])
  if not dom[i]:return None
 for f in fs[j]:
  ss=(1<<36)-1
  for i in f:ss&=sigset(p,dom[i])
  if not ss:return None
  for i in f:dom[i]=sigfilter(p,dom[i],ss)
 return dom

def prop(pr,parts,dom,mixed):
 cells,base,fs,axis,tes,es=pr;dom=dom.copy()
 te=set(e for j in range(4) for k in range(4) if j!=k and COARSE[parts[j]][parts[k]] for e in tes[j][k])
 while True:
  changed=False
  for j,ff in enumerate(fs):
   p=parts[j]
   for f in ff:
    ss=(1<<36)-1
    for i in f:ss&=sigset(p,dom[i])
    if not ss:return 'fiber'
    for i in f:
     m=sigfilter(p,dom[i],ss)
     if not m:return 'fiber'
     if m!=dom[i]:dom[i]=m;changed=True
  for a,b in te:
   m=tracefilter(dom[a],dom[b]);n_=tracefilter(dom[b],m)
   if not m or not n_:return 'trace'
   if m!=dom[a] or n_!=dom[b]:dom[a]=m;dom[b]=n_;changed=True
  for a,b in es:
   m=edgefilter(dom[a],dom[b],mixed);n_=edgefilter(dom[b],m,mixed)
   if not m or not n_:return 'edge'
   if m!=dom[a] or n_!=dom[b]:dom[a]=m;dom[b]=n_;changed=True
  if not changed:break
 return 'survive'

def solve(pr,ds,tr,mixed):
 cells,base,fs,axis,tes,es=pr;local=[]
 for j in range(4):
  q={}
  for p in ds[j]:
   d=prime_prune(pr,j,p)
   if d is not None:q[p]=d
  local.append(q)
 if not all(local):return Counter({'local empty':1})
 order=sorted(range(4),key=lambda j:len(local[j]));v=[-1]*4;cnt=Counter()
 def rec(k,dom,te):
  if k==4:
   cnt['partition specs']+=1
   if any(all(i==j or COARSE[v[i]][v[j]] for j in range(4)) for i in range(4)):cnt['greatest']+=1;return
   why=prop(pr,v,dom,mixed);cnt[why]+=1
   if why=='survive':raise AssertionError(('unexcluded partition',tuple(P[p] for p in v)))
   return
  j=order[k]
  for p,pd in local[j].items():
   e=te
   for i in order[:k]:
    if COARSE[p][v[i]]:e|=tr[4*j+i]
    if COARSE[v[i]][p]:e|=tr[4*i+j]
   if not trace_ok(e):cnt['partial trace']+=1;continue
   if any(not (a&b) for a,b in zip(dom[1:],pd[1:])):cnt['partial fiber']+=1;continue
   d=[a&b for a,b in zip(dom,pd)]
   v[j]=p;rec(k+1,d,e)
 rec(0,base.copy(),0)
 return cnt

def run(mixed,pat):
 if mixed:t,w=MIX[pat];F=None;spec=lambda i:mix_spec(w,t,i,pat)
 else:t,F,w=DIAG[pat];spec=lambda i:diag_spec(w,t,i)
 cnt=Counter()
 for case in product(*(spec(i) for i in range(4))):
  cnt['spec']+=1;st,full=forced(w,case)
  if st is None:cnt['short']+=1;continue
  if mixed:
   eq,tr=constraints(full,tuple(a for a,r in case));ds=[domain(e) for e in eq]
   if not partition_exists(ds,tr):cnt['prefix']+=1;continue
  else:ds=[range(len(P)) for _ in range(4)];tr=[0]*16
  pr,why=prepare(w,t,case,st,full,mixed,F,pat)
  if pr is None:cnt[why]+=1;continue
  cnt.update(solve(pr,ds,tr,mixed))
 print('mixed' if mixed else 'diagonal',pat,t,w,dict(cnt),flush=True)
 return cnt

if __name__=='__main__':
 # The mixed model uses the already-excluded diagonal terminal branch.
 if len(sys.argv)>1:
  run(sys.argv[1]=='mixed',int(sys.argv[2]))
 else:
  for m,n in ((False,3),(True,4)):
   total=Counter()
   for k in range(n):total.update(run(m,k))
   print('TOTAL', 'mixed' if m else 'diagonal',dict(total),flush=True)
  print('PASS: all sparse terminal grade-six cases excluded')
