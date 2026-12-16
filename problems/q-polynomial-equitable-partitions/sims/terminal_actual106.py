#!/usr/bin/env python3
"""Rank-sensitive consecutive mixed terminal search, d=4,5.
Enumerate actual minimal words (distinct occurrences can have distinct ranks).
"""
from terminal_mixed106 import *
from actual_patterns106 import patterns
import heapq,time
from itertools import combinations_with_replacement

@lru_cache(None)
def family_strict(t,z,selected):
 rb,lb=all_tables();fam=[f for f in cover if f&selected==selected and rb[t,0][f]>L and rb[t,z][f]>=L]
 if not fam:return None
 allowed=reduce(int.__or__,fam,0);forbidden=0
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

Nsub=1<<L
subpairs=[(a,b) for a,b in combinations(range(1,Nsub),2) if a.bit_count()!=b.bit_count()]
altwords=[w for k in range(1,L) for w in combinations_with_replacement(range(L),k)]

@lru_cache(None)
def asums(rs):
 if not rs:return 1
 h=max(rs);return (1<<(h+1))-1 if rs.count(h)>1 else 1<<h

def rankdata(w,t,i):
 unit=[bool(h>>i&1) for h in w]+[bool(t>>i&1)]
 low=[j for j,x in enumerate(unit) if not x]
 if i>=2:raw=[(1,tuple(int(x) for x in unit))]
 else:
  raw=[]
  for a in range(1,len(low)+2):
   for vs in product(range(a),repeat=len(low)):
    if not set(range(1,a)).issubset(vs):continue
    s=[a]*len(unit)
    for j,x in zip(low,vs):s[j]=x
    if i==0 and any(w[k]==w[k+1] and s[k]>s[k+1] for k in range(L-1)):continue
    raw.append((a,tuple(s)))
 out=[]
 for a,s in raw:
  z=s[-1]
  if not asums(s[:-1])>>z&1:continue
  sm=[asums(tuple(s[k] for k in range(L) if m>>k&1)) for m in range(Nsub)]
  ss=[]
  for m in range(Nsub):
   x=0
   for j in range(a+1):
    if not sm[m]>>j&1:continue
    for k in range(a+1):
     if sm[(Nsub-1)^m]>>k&1 and (z==max(j,k) if j!=k else z<=j):x|=1<<j;break
   ss.append(x)
  ov=sum(1<<k for k,(m,n) in enumerate(subpairs) if ss[m]&ss[n])
  uv=sum(1<<k for k,(m,n) in enumerate(subpairs) if ss[m]&ss[n]&(1<<a))
  zero=sum(1<<k for k in range(1,Nsub) if ss[k]&1)
  alt=sum(1<<k for k,v in enumerate(altwords) if asums(tuple(s[j] for j in v))>>z&1)
  out.append((a,s,tuple(ss),ov,uv,zero,alt))
 return out

@lru_cache(None)
def ex_prefix(eq,tr):
 ds=[domain(e) for e in eq]
 return partition_exists(ds,tr)

@lru_cache(None)
def edge_union(ov,fullmask):
 e=0
 for k,(m,n) in enumerate(subpairs):
  if ov>>k&1 and fullmask>>m&1 and fullmask>>n&1:
   x,y=sorted((m.bit_count()-1,n.bit_count()-1));e|=ED[x,y]
 return e

def prepare_actual(w,t,case,st,full):
 top=tuple(a[0] for a in case);orb=[tuple(a[1][k] for a in case) for k in range(L)]
 g=tuple(a[1][-1] for a in case);cells=list(product(*(range(a+1) for a in top)))
 idx={v:i for i,v in enumerate(cells)};n=len(cells);gi=idx[g]
 z=sum(1<<j for j in range(2) if not g[j]);fb=family_strict(t,z,fmask([h for h in w if h]))
 if fb is None:return None,'family'
 allowed,forbidden,hi,lo=fb
 unit=[sum(1<<j for j in range(4) if v[j]==top[j]) for v in cells]
 adj=[set() for v in cells];up=[set() for v in cells]
 for i,v in enumerate(cells):
  for a,h in zip(orb,w):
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
 if d[gi]!=L:return None,'short'
 du=[99]*n
 for a in range(n):
  for b in up[a]:du[b]=min(du[b],d[a]+1)
 q=[(du[i],i) for i in range(n) if du[i]<99];heapq.heapify(q)
 while q:
  x,a=heapq.heappop(q)
  if x!=du[a]:continue
  for b in adj[a]:
   if du[b]>x+1:du[b]=x+1;heapq.heappush(q,(x+1,b))
 dom=[0]*n
 for i,v in enumerate(cells[1:],1):
  u=unit[i];zz=sum(1<<j for j in range(2) if not v[j]);ax=sum(x!=0 for x in v)==1;h=min(d[i],hi[u,zz]);j=e[i]
  for k,s in enumerate(S):
   a,b,x,y,p,q,sh=s
   if v in st and (a!=st[v] or sh!='M'):continue
   if v in full and b!=a+1:continue
   if min(x,y)<max(1,L-j,lo[u]) or min(p,q)<max(1,D-j):continue
   if max(x,y)>h or max(p,q)>min(d[i]+2,du[i]+1,hi[u,zz]+1):continue
   if sh=='M' and u and b!=a+1:continue
   if ax and (max(x,y)>2 or b>3):continue
   if ax and u&12 and a==b:continue
   if u==15 and a==1:continue
   if a==1 and u:
    if not allowed>>(u-1)&1:continue
    if (p==1 or q==1) and forbidden>>(u-1)&1:continue
   if sh=='M' and a==L and b==D and hi[u,0]<=L:continue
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

def run_actual(t,w):
 cnt=Counter();survs=[];data=[rankdata(w,t,i) for i in range(4)]
 fullmask=(1<<(Nsub-1))+sum(1<<m for m in range(1,Nsub-1) if any(w[k] and m>>k&1 for k in range(L)))
 c,d=data[2][0],data[3][0]
 ovthin=c[3]&d[3];zthin=c[5]&d[5];altthin=c[6]&d[6]
 for a in data[0]:
  for b in data[1]:
   if any(w[k]==w[k+1] and a[1][k]==a[1][k+1] and b[1][k]>b[1][k+1] for k in range(L-1)):continue
   cnt['spec']+=1
   if a[6]&b[6]&altthin:cnt['short']+=1;continue
   if a[5]&b[5]&zthin or a[3]&b[3]&ovthin:cnt['conflict']+=1;continue
   case=(a,b,c,d);ovs=[a[3],b[3],c[3],d[3]];uvs=[a[4],b[4],c[4],d[4]]
   eq=[];tr=[0]*16
   for j in range(4):
    v=reduce(int.__and__,[ovs[i] for i in range(4) if i!=j],(1<<len(subpairs))-1)
    eq.append(edge_union(v,fullmask))
    for i in range(4):
     if i!=j:tr[4*i+j]=edge_union(v&uvs[i],fullmask)
   if not ex_prefix(tuple(eq),tuple(tr)):cnt['prefix']+=1;continue
   st={};full=set()
   for m in range(1,Nsub):
    for cc in product(*(tuple(i for i in range(a[0]+1) if a[2][m]>>i&1) for a in case)):
     st[cc]=m.bit_count()
     if fullmask>>m&1:full.add(cc)
   pr,why=prepare_actual(w,t,case,st,full)
   if pr is None:cnt[why]+=1;continue
   cc,ww=solve(pr,[domain(e) for e in eq],tr);cnt.update(cc)
   if ww is not None:survs.append((tuple((a[0],a[1]) for a in case),ww))
 print('ACTUAL',t,w,dict(cnt),'SURV_RANKS',len(survs),flush=True)
 if survs:
  with open(f'survactual{D}_{t}_{"_".join(map(str,w))}.txt','w') as f:f.write(repr(survs))
 return cnt,len(survs)

if __name__=='__main__':
 pats=patterns(D,L);all_tables();tot=Counter();ns=0
 for i,(t,w,_) in enumerate(pats):
  if len(sys.argv)>2 and i!=int(sys.argv[2]):continue
  cnt,n=run_actual(t,w);tot.update(cnt);ns+=n
  assert n==0 or all(not h&3 for h in w), ('repeated-unit survivor',t,w,n)
 print('TOTAL ACTUAL',D,dict(tot),'surviving rank specifications',ns,flush=True)
