from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product
import time
O=(0,0);R=3;THRESH=F(24,5);SCALE=60;CUT=int(SCALE*THRESH)
def add(a,b):return a[0]+b[0],a[1]+b[1]
def sub(a,b):return a[0]-b[0],a[1]-b[1]
def d(a,b=O):return max(abs(a[0]-b[0]),abs(a[1]-b[1]))
def box(r):return set(product(range(-r,r+1),repeat=2))
def covers(z,p):return z==p or d(z,p)==R
T=sorted({O}|{p for p in box(R) if d(p)==R});H=sorted(box(R-1)-{O});Z=sorted(box(2*R-1)-{O})
I=[tuple(i for i,p in enumerate(T) if covers(z,p)) for z in Z];W=[sum(1<<j for j,p in enumerate(H) if covers(z,p)) for z in Z];L=[[j for j in range(len(Z)) if W[j]>>i&1] for i in range(len(H))];NEAR=[j for j,z in enumerate(Z) if d(z)<=4];FULL=(1<<len(H))-1;VAL=[SCALE*b//(1+b) for b in range(len(Z)+1)]
def witnesses():
 b=[0]*len(T);seen=set();patterns=set();nodes=0
 def rec(h,cost,selected):
  nonlocal nodes
  nodes+=1
  if cost>=CUT or selected in seen:return
  seen.add(selected)
  if h==FULL:patterns.add(selected);return
  def inc(j):return sum(VAL[b[p]+1]-VAL[b[p]] for p in I[j])
  opts=None;bits=FULL^h
  while bits:
   bit=bits&-bits;bits-=bit;i=bit.bit_length()-1
   cur=[(j,inc(j)) for j in L[i]];cur=[(j,c) for j,c in cur if cost+c<CUT]
   if not cur:return
   if opts is None or len(cur)<len(opts):opts=cur
  for j,dc in opts:
   assert not (selected>>j&1)
   for p in I[j]:b[p]+=1
   rec(h|W[j],cost+dc,selected|(1<<j))
   for p in I[j]:b[p]-=1
 rec(0,0,0);return patterns,nodes
def weights(C):
 a=Counter(add(z,p) for z in C for p in T)
 return {z:sum(F(a[add(z,p)]-1,a[add(z,p)]) for p in T) for z in C}
def canon(C):
 return min(tuple(sorted((sx*z[sw],sy*z[1-sw]) for z in C)) for sw in (0,1) for sx,sy in product((-1,1),repeat=2))
def verify(patterns):
 done=set();least=None;bad={};alltypes={};hist=Counter()
 for pat in sorted(patterns):
  b=[sum(pat>>j&1 for j in range(len(Z)) if i in I[j]) for i in range(len(T))];val=sum(F(x,x+1) for x in b)
  if val>=THRESH:continue
  cand=[j for j in NEAR if not pat>>j&1]
  def dfs(mask,pos,val):
   nonlocal least
   if val>=THRESH:return
   if mask not in done:
    done.add(mask);C={O}|{Z[j] for j in range(len(Z)) if mask>>j&1};w=weights(C);assert val==w[O]
    deg={v:sum(q!=v and d(q,v)<=2 for q in C) for v in C};a={v:F(1,5+deg[v]) for v in C};total=val
    for z in C-{O}:
     if d(z)<=2 and w[z]>THRESH:
      den=sum(a[v] for v in C if v!=z and d(v,z)<=2 and w[v]<THRESH);assert den>=a[O]>0
      total+=(w[z]-THRESH)*a[O]/den
    hist[total]+=1
    if total<THRESH:bad[canon(C)]=(total,w[O],len(C))
    alltypes[canon(C)]=(total,w[O],len(C));least=total if least is None else min(least,total)
   for k in range(pos,len(cand)):
    j=cand[k];dv=sum(F(1,(b[p]+1)*(b[p]+2)) for p in I[j])
    if val+dv>=THRESH:continue
    for p in I[j]:b[p]+=1
    dfs(mask|(1<<j),k+1,val+dv)
    for p in I[j]:b[p]-=1
  dfs(pat,0,val)
 return done,least,bad,alltypes,hist

K={(0,0),(1,1),(2,2),(3,4),(4,3)}
B={(0,0),(2,-2),(3,-4),(4,-3)}
Q=B|{(-5,-1),(-1,5)}
M={(-2,-2),(-1,1),(0,0),(1,2),(2,-1)}
def reg(C):return {add(v,p) for v in C for p in T}
def corona(U):return {add(v,p) for v in U for p in box(1)}-U
def near(C):return {add(v,p) for v in C for p in box(2)}-C
def orient(C):return {frozenset((sx*z[sw],sy*z[1-sw]) for z in C) for sw in (0,1) for sx,sy in product((-1,1),repeat=2)}
def check_tags(bad):
 roots=[r for r,w in weights(K).items() if w<THRESH]
 shapes=[('K',frozenset(sub(v,r) for v in K),frozenset(sub(v,r) for v in K)) for r in roots]
 shapes.extend([('M',frozenset(M),frozenset(M)),('B',frozenset(B),frozenset(Q))])
 assert set(bad)=={canon(C) for name,S,C in shapes}
 assert len(reg(K))==102 and len(reg(M))==101
 assert min(weights(K|{v})[v] for v in near(K))>=THRESH
 assert min(weights(M|{v})[v] for v in near(M))>=THRESH
 assert min(weights(Q|{v})[v] for v in near(B) if d(v)>4)>=THRESH
 V=set()
 for name,S,C in shapes:
  for sw,sx,sy in product((0,1),(-1,1),(-1,1)):
   f=lambda z:(sx*z[sw],sy*z[1-sw])
   V.add((name,frozenset(map(f,S)),frozenset(map(f,C))))
 tested=0
 for n,S,C in shapes:
  for m,L0,D0 in V:
   for v in S:
    for w in L0:
     r=sub(v,w);L=frozenset(add(z,r) for z in L0);D=frozenset(add(z,r) for z in D0)
     if S==L or any(d(z)<=4 for z in D-C) or any(d(z,r)<=4 for z in C-D):continue
     tested+=1;ww=weights(C|D)
     assert ww[O]>=THRESH or ww[r]>=THRESH, (n,m,S,L,r)
 print('tags pair compatibility: PASS, surviving geometry checks',tested,flush=True)
 Hq={add(z,p) for z in B for p in box(2)}-reg(Q)
 assert len(Hq)==3
 opts={h:[v for v in {add(h,p) for p in T} if d(v)>4 and weights(Q|{v})[O]<THRESH] for h in Hq}
 leaves=set();vals=[]
 def visit(C,H):
  w=weights(C)
  if w[O]>=THRESH:return
  if not H:
   if frozenset(C) not in leaves:
    leaves.add(frozenset(C));vals.append(sum(w[v] for v in B))
   return
  h=min(H,key=lambda h:len(opts[h]))
  for v in opts[h]:visit(C|{v},{p for p in H if not covers(v,p)})
 visit(Q,Hq)
 assert len(leaves)==97 and min(vals)==F(62,3)>4*THRESH
 print('B completion:',len(leaves),'minimum sum',min(vals),flush=True)
 U=reg(K);a=Counter(add(v,p) for v in K for p in T);positions={sub(x,p) for x in U for p in T}-K;n=0
 for v in positions:
  I=U&reg({v});credit=sum(F(1,a[p]+1) for p in I)
  if credit<1:
   assert len(I)==1 and a[next(iter(I))]==1;n+=1
 assert n==11
 print('weak cluster singleton-overlap positions:',n,flush=True)

U=reg(K);H=corona(U);ori=orient(K)
def placements(U,H,overlap):
 places={}
 for C in ori:
  W=reg(C)
  for v in H:
   for w in W:
    a=sub(v,w);D=frozenset(add(z,a) for z in C)
    if D in places:continue
    V=reg(D)
    if len(V&U)<=overlap:places[D]=V
 return places

def certify_missing(allowoverlap,maxmiss):
 P=list(placements(U,H,allowoverlap).values());n=len(P);H1=sorted(H);hm={v:1<<i for i,v in enumerate(H1)};target=(1<<len(H1))-1
 cov=[sum(hm[v] for v in V&H) for V in P]
 cands=[sum(1<<j for j,c in enumerate(cov) if c>>i&1) for i in range(len(H1))]
 conf=[(1<<j)|sum(1<<k for k in range(n) if k!=j and len(P[j]&P[k])>1) for j in range(n)]
 nodes=0;seen=set()
 def dfs(rem,avail,miss):
  nonlocal nodes
  nodes+=1
  if rem==0:return True
  if (rem,avail,miss) in seen:return False
  seen.add((rem,avail,miss))
  idx=[i for i in range(len(H1)) if rem>>i&1];un=0
  for i in idx:
   if not cands[i]&avail:un|=1<<i
  if un.bit_count()>miss:return False
  if un:return dfs(rem^un,avail,miss-un.bit_count())
  i=min(idx,key=lambda i:(cands[i]&avail).bit_count());L=cands[i]&avail
  while L:
   b=L&-L;L-=b;j=b.bit_length()-1
   if dfs(rem&~cov[j],avail&~conf[j],miss):return True
  if miss and dfs(rem^(1<<i),avail&~cands[i],miss-1):return True
  return False
 ans=dfs(target,(1<<n)-1,maxmiss)
 assert not ans
 print('corona: allowed central overlap',allowoverlap,'missing at least',maxmiss+1,'placements',n,'nodes',nodes,flush=True)

def certify_charge(cap=31):
 TT=set(T);P={}
 for C in ori:
  W=reg(C);J=corona(W)
  for p in TT:
   for h in J:
    a=sub(p,h);D=frozenset(add(z,a) for z in C)
    if D in P or O in D:continue
    V={add(z,a) for z in W};H2={add(z,a) for z in J}
    if len(V&TT)<=1:P[D]=(V,H2)
 items=sorted(P.items(),key=lambda x:tuple(sorted(x[0])));n=len(items);v=[len(H2&TT) for _,(V,H2) in items]
 adj=[sum(1<<j for j in range(n) if j!=i and len(items[i][1][0]&items[j][1][0])<=1) for i in range(n)]
 nodes=0
 def dfs(P,score):
  nonlocal nodes
  nodes+=1
  if score>cap:return False
  if not P:return True
  Q=P;ordered=[];bounds=[];B=0
  while Q:
   X=Q;group=[];maxw=0
   while X:
    i=max((j for j in range(n) if X>>j&1),key=lambda j:v[j]);b=1<<i
    group.append(i);maxw=max(maxw,v[i]);Q^=b;X&=~(adj[i]|b)
   B+=maxw;ordered+=group;bounds += [B]*len(group)
  if score+B<=cap:return True
  for i,b in reversed(list(zip(ordered,bounds))):
   if score+b<=cap:return True
   if not dfs(P&adj[i],score+v[i]):return False
   P^=1<<i
  return True
 ok=dfs((1<<n)-1,0);assert n==332 and ok
 print('charge: at most',cap,'incidences per outside center,',n,'placements,',nodes,'nodes',flush=True)

if __name__=='__main__':
 t=time.monotonic();pats,n=witnesses();assert len(pats)==11193
 print('local witness masks',len(pats),'nodes',n,flush=True)
 done,least,bad,alltypes,hist=verify(pats)
 assert len(done)==14867 and len(bad)==5
 print('local configurations',len(done),'least',least,'bad symmetry types',len(bad),flush=True)
 check_tags(bad)
 certify_missing(0,4);certify_missing(1,3);certify_charge()
 print('ALL CHECKS PASS. seconds',time.monotonic()-t,flush=True)
