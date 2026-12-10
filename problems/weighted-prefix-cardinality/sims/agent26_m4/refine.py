"""Exact rational dual bounds from repeated-list phase occupancy and SP graph.
Floating LP proposes multipliers only; verify integer bound before exclusion.
"""
from screen import *
import ctypes as ct
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix
lib=ct.CDLL('./spgraph.so'); graph=lib.graph
graph.argtypes=[ct.c_int,ct.POINTER(ct.c_int),ct.c_int,ct.POINTER(ct.c_int),ct.c_int,ct.POINTER(ct.c_uint64),ct.POINTER(ct.c_uint8)]
P=10**9; DUAL=10**9

def spgraph(base,V):
 n=len(V); nb=(n+63)//64; a=(ct.c_uint64*(n*nb))();ok=(ct.c_uint8*n)()
 success=graph(len(base),(ct.c_int*len(base))(*base),n,(ct.c_int*n)(*V),1,a,ok)
 if not success:return None,None
 return [sum(int(a[i*nb+k])<<(64*k) for k in range(nb)) for i in range(n)],list(ok)

def max_cliques(adj,n):
 out=[]
 def rec(R,P,X):
  if not (P|X):out.append(R);return
  u=max(bits(P|X),key=lambda i:(adj[i]&P).bit_count())
  rem=P&~adj[u]
  for v in bits(rem):
   b=1<<v;rec(R|b,P&adj[v],X&adj[v]);P^=b;X|=b
 rec(0,(1<<n)-1,0);return out

def bits(x):
 while x:
  b=x&-x;yield b.bit_length()-1;x^=b
CL=[max_cliques([sum(1<<q for q in range(16) if p!=q and not compatible(p,q,d)) for p in range(16)],16) for d in DS]

def occupancy(base,V,o,m=4,I=6,T=5):
 """One-variable supports (possibly repeated) in normalized lists."""
 pos=[(w,*info(w),-1) for w in base if 'a' in w]+[(w,*info(w),i) for i,w in enumerate(V)]
 pos.sort(key=lambda t:(t[1],t[2]))
 occ=defaultdict(lambda:defaultdict(Counter))
 def visit(core,a,b,l,r,s):
  occ[core][(l%m)*m+((-r)%m)][s]+=1
  for w,aa,bb,ll,rr,k in pos:
   if a+aa>I:break
   if s!=-1 and k!=-1 and s!=k:continue
   bb0=bb-ll-rr
   for gap in range(r+ll,T-b-bb0+1,m):
    visit(core+'b'*gap+w.strip('b'),a+aa,b+gap+bb0,l,rr,max(s,k))
 for w,a,b,l,r,k in pos:
  if b-l-r<=T:visit(w.strip('b'),a,b-l-r,l,r,k)
 rows={}
 def row(c,cap):
  b=cap-c.pop(-1,0)
  if b<0:return False
  if sum(c.values())<=b:return True
  key=tuple(sorted(c.items()));rows[key]=min(b,rows.get(key,b));return True
 for core,slots in occ.items():
  c=Counter()
  for z in slots.values():c.update(z)
  if not row(c,m):return None
  for mask in CL[o]:
   c=Counter()
   for p in bits(mask):c.update(slots.get(p,{}))
   if not row(c,1):return None
 return rows

def greedy_clique_rows(adj,n,costs):
 """Partitions into pairwise SP-incompatible sets. Each has capacity 1."""
 out=set();allmask=(1<<n)-1
 for order in [sorted(range(n),key=lambda i:(adj[i].bit_count(),-costs[i])),sorted(range(n),key=lambda i:(-costs[i],adj[i].bit_count())),sorted(range(n),key=lambda i:(-adj[i].bit_count(),-costs[i])),list(range(n)),list(reversed(range(n)))]:
  remaining=allmask
  while remaining:
   C=0;allow=remaining
   for i in order:
    if allow>>i&1:C|=1<<i;allow&=~(adj[i]|(1<<i))
   remaining^=C
   if C.bit_count()>1:out.add(tuple((i,1) for i in bits(C)))
 return out

def exact_lp(base,V,o,B,I=6,T=5,adaptive=True):
 n=len(V);cs=[cost(*info(w)[:2]) for w in V]
 if B<0:return 'counterexample',None
 if sum(cs)<=B:return 'trivial',None
 adj,ok=spgraph([enc(w) for w in base],[enc(w) for w in V])
 if adj is None:return 'sp',None
 if not all(ok):return 'filter',[i for i,v in enumerate(ok) if v]
 rows=occupancy(base,V,o,I=I,T=T)
 if rows is None:return 'phase',None
 excluded=set(i for r,b in rows.items() for i,c in r if c>b)
 if excluded:return 'filter',[i for i in range(n) if i not in excluded]
 for r in greedy_clique_rows(adj,n,cs):rows[r]=min(1,rows.get(r,1))
 aut=automaton(tuple(w for w in base if info(w)[1]==1))
 for x in XS[:19]:
  y=certify(aut,x);b=int(P*(1-sum(x**info(w)[0]*y**info(w)[1] for w in base)))
  if b<0:raise ValueError('invalid fixed mass')
  r=tuple((i,int(P*x**info(w)[0]*y**info(w)[1])) for i,w in enumerate(V));rows[r]=min(b,rows.get(r,b))
 for i in range(n):
  for j in bits(((1<<i)-1)&~adj[i]):
   r=((j,1),(i,1));rows[r]=min(1,rows.get(r,1))
 if adaptive:
  for r,b in finite_rows(base,V):rows[r]=min(b,rows.get(r,b))
 ri=[];ci=[];va=[];rhs=[];scales=[]
 for k,(r,b) in enumerate(rows.items()):
  s=max(1,b,max((v for i,v in r),default=1));scales.append(s);rhs.append(b/s)
  for i,v in r:ri.append(k);ci.append(i);va.append(v/s)
 A=csr_matrix((va,(ri,ci)),shape=(len(rows),n));sol=linprog(-np.array(cs,dtype=float),A_ub=A,b_ub=rhs,bounds=(0,1),method='highs')
 if not sol.success:raise RuntimeError(sol.message)
 lam=[max(0,round(-float(v)*DUAL/s)) for v,s in zip(sol.ineqlin.marginals,scales)]
 red=[DUAL*c for c in cs];U=0
 for (r,b),l in zip(rows.items(),lam):
  if not l:continue
  U+=l*b
  for i,c in r:red[i]-=l*c
 U+=sum(max(0,v) for v in red)
 if U<DUAL*(B+1):return 'dual',U
 slack=U-DUAL*(B+1);inc=[i for i,v in enumerate(red) if v>slack];exc=[i for i,v in enumerate(red) if v< -slack]
 return 'branch',(inc,exc,sol.x,U,adj,red)

@lru_cache(1024)
def finite_auto(words):
 pref={''};full=set(words)
 for w in words:pref.update(w[:k] for k in range(1,len(w)))
 trans={(p,c):(p+c if p+c in pref else None,p+c in full) for p in pref for c in 'ab'}
 def step(S,c):
  T=set()
  for p in S:
   w,done=trans[p,c]
   if w is not None:T.add(w)
   if done:T.add('')
  return frozenset(T)
 states=[frozenset({''})];idx={states[0]:0};rows=[]
 for st in states:
  row=[];s=st
  for i in range(11):
   t=step(s,'b')
   if t:
    if t not in idx:idx[t]=len(states);states.append(t)
    row.append((i,idx[t]))
   s=step(s,'a')
   if not s:break
  else:assert not step(s,'b')
  rows.append(tuple(row))
 return tuple(rows)

def finite_rows(base,V):
 aut=finite_auto(tuple(sorted(base+V)));edges=[(i,j,k) for i,r in enumerate(aut) for k,j in r]
 for x in [F(2,3),F(7,10),F(3,4),F(13,20),F(3,5),F(4,5),F(11,20)]:
  a,b=x.numerator,x.denominator;h=max(k for _,_,k in edges);den=b**h
  coeff=[a**k*b**(h-k) for k in range(h+1)]
  q=[10**9]*len(aut)
  for _ in range(25):
   u=[sum(coeff[k]*q[j] for k,j in r) for r in aut];z=max(u)
   if not z:break
   q=[max(1,v*10**9//z) for v in u]
  u=[sum(coeff[k]*q[j] for k,j in r) for r in aut]
  vals=[qi*den*10**6//v for qi,v in zip(q,u) if v]
  if not vals:continue
  y=F(min(min(vals),10**8),10**6)
  if y<=0:continue
  assert all(y.numerator*v<=y.denominator*qi*den for qi,v in zip(q,u))
  K=int(P*(1-sum(x**info(w)[0]*y**info(w)[1] for w in base)))
  assert K>=0
  r=tuple((i,int(P*x**info(w)[0]*y**info(w)[1])) for i,w in enumerate(V));yield r,K

def solve(base,V,o,B,limit=100,stat=None,I=6,T=5):
 if stat is None:stat=Counter()
 stat['nodes']+=1
 if stat['nodes']>limit:return False
 result,payload=exact_lp(base,V,o,B,I,T)
 stat[result]+=1
 if result=='counterexample':
  adj,ok=spgraph([enc(w) for w in base],[])
  if adj is None:return True
  print('COUNTEREXAMPLE TO STRICT TAIL',base,B,flush=True);return False
 if result=='filter':return solve(base,tuple(V[i] for i in payload),o,B,limit,stat,I,T)
 if result!='branch':return True
 inc,exc,x,U,adj,red=payload
 if inc or exc:
  if any(not (adj[i]>>j&1) for i,j in combinations(inc,2)):return True
  if set(inc)&set(exc):return True
  A=tuple(V[i] for i in inc);W=tuple(w for i,w in enumerate(V) if i not in set(inc)|set(exc) and all(adj[j]>>i&1 for j in inc))
  return solve(base+A,W,o,B-sum(cost(*info(w)[:2]) for w in A),limit,stat,I,T)
 cand=[i for i,v in enumerate(x) if 1e-6<v<1-1e-6]
 i=max(cand or range(len(V)),key=lambda i:(min(x[i],1-x[i]),cost(*info(V[i])[:2])))
 w=V[i];W=tuple(v for j,v in enumerate(V) if adj[i]>>j&1)
 if not solve(base+(w,),W,o,B-cost(*info(w)[:2]),limit,stat,I,T):return False
 return solve(base,tuple(v for j,v in enumerate(V) if i!=j),o,B,limit,stat,I,T)

if __name__=='__main__':
 start=int(sys.argv[1]);end=int(sys.argv[2]);limit=int(sys.argv[3]) if len(sys.argv)>3 else 30
 allbad=json.load(open('phase_m4s4_all.json'))['bad'];bases={}
 for l in open('m4s4.txt'):
  ids=list(map(int,l.split()));i=ids.index(0);bases[tuple(ids[:i])]=tuple(map(decode,ids[i+1:]))
 done=[];t=time.monotonic()
 for k,(ids,o,B,U) in enumerate(allbad[start:end],start):
  stat=Counter();passed=solve(tuple(map(decode,ids)),bases[tuple(ids)],o,B,limit,stat)
  done.append([k,passed,dict(stat)]);print(k,o,B,U,passed,dict(stat),'secs',round(time.monotonic()-t,1),flush=True)
  with open(f'refine_{start}_{end}.json','w') as f:json.dump(done,f)
