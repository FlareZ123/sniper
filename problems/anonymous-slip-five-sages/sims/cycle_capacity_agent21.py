#!/usr/bin/env python3
"""Exact cyclic interior capacity optimization by integer bitset propagation."""
import itertools as I, collections as C
P=list(I.permutations(range(5)));T=list(I.permutations(range(5),3));idx={t:i for i,t in enumerate(T)}
cycles=[p for p in P if p[0]==0]
E=[tuple(idx[tuple(p[(i+j)%5] for j in range(3))] for i in range(5)) for p in cycles]
inc=[[] for _ in T]
for v,es in enumerate(E):
 for i,e in enumerate(es):inc[e].append((v,i))
assert len(cycles)==24 and all(len(s)==2 for s in inc)
import sys,time
# The key is the missing color for E, the repeated color for M.
def key(w,i):
 p,q,r,s=(w[(i+j)%5] for j in (2,1,4,3))
 if p==q and r==s and q!=r:return 1,3-q-r
 if q==r and len({p,q,s})==3:return 2,q
 return 0,-1
S=[(w,tuple((w[i],)+key(w,i) for i in range(5))) for w in I.product(range(3),repeat=5)]
N=len(S);FULL=(1<<N)-1
TOK=tuple((c,t,k) for c in range(3) for t in range(3) for k in (range(3) if t else [-1]));nt=len(TOK);ti={t:i for i,t in enumerate(TOK)}
BM=[[sum(1<<j for j,(w,m) in enumerate(S) if m[i]==t) for t in TOK] for i in range(5)]
VM=[sum(1<<j for j,(w,m) in enumerate(S) if 2-sum(t[1]!=0 for t in m)==d) for d in range(3)]
assert VM[0].bit_count()==60 and VM[1].bit_count()==60 and VM[2].bit_count()==123
A=[[] for _ in E]
for (v,i),(u,j) in inc:A[v].append((i,u,j));A[u].append((j,v,i))
# For a token at the opposite port, possible tokens here, partitioned by cost.
CM=[[[] for _ in range(3)] for _ in TOK]
for j,(c,t,k) in enumerate(TOK):
 for l,(cc,tt,kk) in enumerate(TOK):
  if c==cc:
   cost=0 if (not t and not tt) or (t and tt and t!=tt and k==kk) else (bool(t)+bool(tt))
   CM[j][cost].append(l)
# direct masks for every orientation i and opposite token j
PR=[[[sum(BM[i][k] for k in CM[t][c]) for c in range(3)] for t in range(nt)] for i in range(5)]

def layers(i,j,dom):
 a=b=c=0
 for t,M in enumerate(BM[j]):
  if dom&M:
   x,y,z=PR[i][t];a|=x;b|=y;c|=z
 return (a,b&~a,c&~(a|b))

def first(l,d):
 return next((i for i,a in enumerate(l) if a&d),3)

def bounded(budget,cap=0):
 assert budget<=14 # target >=17 makes E2 normalization sound
 D=[FULL]*24;D[0]=1<<S.index(((0,0,0,1,1),tuple(((0,0,0,1,1)[i],)+key((0,0,0,1,1),i) for i in range(5))))
 nodes=0;bad=0;depthmax=0;start=time.monotonic()
 def dfs(D,depth=0):
  nonlocal nodes,bad,depthmax
  nodes+=1;depthmax=max(depthmax,depth)
  if cap and nodes>cap:raise TimeoutError
  if nodes%10000==0:print('nodes',nodes,'depth',depth,'elapsed',round(time.monotonic()-start,1),file=sys.stderr,flush=True)
  while True:
   mins=[first(VM,d) for d in D];lb=sum(mins)
   if lb>budget:bad+=1;return None
   terms=[[(VM,mins[v])] for v in range(24)]
   for (v,i),(u,j) in inc:
    l=layers(i,j,D[u]);r=layers(j,i,D[v]);m=first(l,D[v]);m2=first(r,D[u]);assert m==m2
    if m==3:bad+=1;return None
    lb+=m
    if lb>budget:bad+=1;return None
    terms[v].append((l,m));terms[u].append((r,m))
   slack=budget-lb;new=D.copy()
   for v,terms_v in enumerate(terms):
    # Partition candidates by summed nonnegative increment over factor minima.
    a=[D[v]]+[0]*slack
    for l,m in terms_v:
     aa=[0]*(slack+1)
     for k in range(m,3):
      q=k-m
      if q>slack:break
      for s in range(slack-q+1):aa[s+q]|=a[s]&l[k]
     a=aa
    dom=0
    for x in a:dom|=x
    if not dom:bad+=1;return None
    new[v]=dom
   if new==D:break
   D=new
  cand=[v for v in range(24) if D[v].bit_count()>1]
  if not cand:
   sol=[S[x.bit_length()-1] for x in D]
   good=0
   for (v,i),(u,j) in inc:
    c,t,k=sol[v][1][i];cc,tt,kk=sol[u][1][j]
    assert c==cc
    good+=bool(t and tt and t!=tt and k==kk)
   assert 48-2*good<=budget
   return good,sol
  # smallest domain, then many already-fixed neighbors
  v=min(cand,key=lambda v:(D[v].bit_count(),-sum(D[u].bit_count()==1 for _,u,_ in A[v]),v));d=D[v]
  # Prefer high local capacity.
  for M in VM:
   q=d&M
   while q:
    b=q&-q;q-=b;N=D.copy();N[v]=b
    res=dfs(N,depth+1)
    if res:return res
  return None
 try:sol=dfs(D)
 except TimeoutError:sol='UNKNOWN'
 print('budget',budget,'nodes',nodes,'bad',bad,'depth',depthmax,'seconds',round(time.monotonic()-start,3),'result',sol if isinstance(sol,str) or sol is None else sol[0],flush=True)
 if sol is not None and not isinstance(sol,str):
  good,z=sol
  c=tuple(z[v][0][i] for (v,i),(u,j) in inc)
  print('edge colors',''.join(map(str,c)),flush=True)
 return sol
if __name__=='__main__':
 for b in map(int,sys.argv[1:] or ['0','2']):
  result=bounded(b)
  if b in (0,2): assert result is None
