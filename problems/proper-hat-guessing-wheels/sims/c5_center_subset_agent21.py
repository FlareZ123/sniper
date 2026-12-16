"""Exact simultaneous-color C5 subgame CNF, Agent 21.
For the certified contradiction: python3 c5_center_subset_agent21.py 3 12 split.
"""
import itertools as I,sys
from c5_center_masks_agent21 import REPS,orbit
Q=range(5);k=int(sys.argv[1]);cap=int(sys.argv[2]);B=set(range(k));C=[];V={};nvar=0
def var(key):
 global nvar
 if key not in V:nvar+=1;V[key]=nvar
 return V[key]
def add(*ls):
 if any(x is True for x in ls):return
 C.append([x for x in ls if x is not False])
def neg(x):return not x if isinstance(x,bool) else -x
def observed(k):
 ws=[w for w in I.product(Q,repeat=5) if w[0] in range(k) and all(w[i]!=w[(i+1)%5] for i in Q)]
 rows=sorted({(i,w[i-1],w[(i+1)%5]) for w in ws for i in Q})
 return ws,rows
for b,s,budget in [
 (2,'232223221030112421203024442233322234123042210010144423301312343224421040322442100032434331010',8),
 (3,'231213304033343241212302033311333004441112112220023400144442323021414144043330031414122023341343341221220',14)]:
 ws,rows=observed(b);f=dict(zip(rows,map(int,s)))
 assert len(s)==len(rows)
 assert all(f[i,a,c] not in (a,c) for i,a,c in rows)
 assert all(any(f[i,w[i-1],w[(i+1)%5]]==w[i] for i in Q) for w in ws)
 assert sum(i==0 and x<b for (i,a,c),x in f.items())==budget
ws,rows=observed(k)
for i,a,c in rows:
 row=[var(('g',i,a,c,x)) for x in Q if x!=a and x!=c]
 add(*row)
 for x,y in I.combinations(row,2):add(-x,-y)
for w in ws:add(*(V['g',i,w[i-1],w[(i+1)%5],w[i]] for i in Q))
xs=[v for (t,i,a,c,x),v in V.items() if i==0 and x in B]
assert len(xs)==16*k
D={(0,0):True}
for j,x in enumerate(xs,1):
 D[j,0]=True
 for q in range(1,min(cap+1,j)+1):
  u=D.get((j-1,q),False);v=D[j-1,q-1];t=var(('cnt',j,q));D[j,q]=t
  add(neg(u),t);add(-x,neg(v),t);add(-t,u,x);add(-t,u,v)
add(neg(D[len(xs),cap+1]))
M=set.union(*(set(orbit(m)) for m in REPS));good=bytearray(65536)
for m in M:
 free=65535^m;s=free
 while True:
  good[m|s]=1
  if s==0:break
  s=(s-1)&free
badmax=[m for m in range(65536) if not good[m] and all(good[m|1<<j] for j in range(16) if not(m>>j&1))]
assert len(badmax)==369
for b in B:
 p=[c for c in Q if c!=b];x=[V['g',0,p[i],p[j],b] for i,j in I.product(range(4),repeat=2)]
 for m in badmax:add(*(x[j] for j in range(16) if not(m>>j&1)))
split=len(sys.argv)>3 and sys.argv[3]=='split'
if split:
 assert k==3 and cap in (12,13)
 # For cap<=13 there is at least one included four-hit color, which can be renamed 0.
 def suborbit(m):
  out=set()
  for p1 in [(0,1),(1,0)]:
   for p2 in [(2,3),(3,2)]:
    p=p1+p2;a=b=0
    for i,j in I.product(range(4),repeat=2):
     if m>>(4*i+j)&1:a|=1<<(4*p[i]+p[j]);b|=1<<(4*p[j]+p[i])
    out|={a,b}
  return out
 reps=sorted({min(suborbit(m)) for m in M if m.bit_count()==4});assert len(reps)==30
 S=[];x=[V['g',0,a,c,0] for a,c in I.product(range(1,5),repeat=2)]
 for m in reps:
  v=var(('mask',m));S.append(v)
  for j in range(16):add(-v,x[j] if m>>j&1 else -x[j])
 add(*S)
 if cap==12:assert (nvar,len(C))==(912,4807)
out=f'c5_center_subset{k}_{cap}'+('_split' if split else '')+'.cnf'
print('worlds',len(ws),'vars',nvar,'clauses',len(C),'literal witness tables passed')
with open(out,'w') as f:
 print('p cnf',nvar,len(C),file=f)
 for c in C:print(*c,0,file=f)
