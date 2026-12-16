import networkx as nx
import random
from functools import lru_cache
from itertools import product

def data(G):
 V=list(G); idx={v:i for i,v in enumerate(V)}
 N=[sum(1<<idx[w] for w in G[v]) for v in V]
 return N,[x|1<<i for i,x in enumerate(N)]

def optimum(N):
 @lru_cache(None)
 def f(U):
  return max((1+f(U|c) for c in N if c&~U),default=0)
 return f(0)

def independent(N):
 for I in range(1<<len(N)):
  if all(not(I&N[i]) for i in range(len(N)) if I>>i&1):yield I

def peel(N,I):
 while I:
  D=0
  for x in N:
   y=x&I
   if y and not(y&(y-1)):D|=y
  if not D:return False
  I^=D&-D
 return True

def subst(H,mods):
 G=nx.Graph(); sizes=[len(M) for M in mods]; offs=[sum(sizes[:i]) for i in range(len(sizes))]
 for i,M in enumerate(mods):
  G.add_nodes_from(range(offs[i],offs[i]+sizes[i])); G.add_edges_from((offs[i]+u,offs[i]+v) for u,v in M.edges())
 for i,j in H.edges():G.add_edges_from((u,v) for u in range(offs[i],offs[i]+sizes[i]) for v in range(offs[j],offs[j]+sizes[j]))
 return G

def rank(G):
 N,_=data(G);return max(I.bit_count() for I in independent(N) if peel(N,I))

def alpha(G):
 N,_=data(G);return max(I.bit_count() for I in independent(N))

def quotient(H,mods,mode):
 N,_=data(H);n=len(N);eta=[any(d==0 for _,d in M.degree()) for M in mods];full=sum(1<<i for i in range(n) if not eta[i])
 val=[rank(M) if mode=='r' else optimum(data(M)[mode=='g']) for M in mods]
 @lru_cache(None)
 def f(S):
  E=0
  for i in range(n):
   if S>>i&1:E|=N[i]
  F=E|(S&full) if mode=='t' else E|S if mode=='g' else E
  best=0
  for i in range(n):
   if S>>i&1 or mode=='r' and E>>i&1:continue
   e=int(bool(N[i]&~F))
   w=e if E>>i&1 else val[i]+(int(eta[i])*e if mode!='g' else 0)
   if w:best=max(best,w+f(S|1<<i))
  return best
 return f(0)

def formula_rank(H,mods):
 N,_=data(H);rv=[rank(M) for M in mods];D=sum(1<<i for i,M in enumerate(mods) if any(d==0 for _,d in M.degree()))
 return max(sum(rv[i] for i in range(len(N)) if I>>i&1)+max(J.bit_count() for J in independent(N) if J&~(I&D)==0 and peel(N,J)) for I in independent(N))

def equality(H,mods):
 N,_=data(H);rv=[rank(M) for M in mods];a=[alpha(M) for M in mods];aG=max(sum(a[i] for i in range(len(N)) if I>>i&1) for I in independent(N))
 if quotient(H,mods,'g')!=aG:return False
 for I in independent(N):
  if sum(a[i] for i in range(len(N)) if I>>i&1)!=aG:continue
  marked=0
  for i,M in enumerate(mods):
   if not I>>i&1:continue
   iso=sum(d==0 for _,d in M.degree())
   if iso==0 and rv[i]==a[i]:continue
   if iso==1 and rv[i]==a[i]-1:marked|=1<<i;continue
   break
  else:
   if peel(N,marked):return True
 return False

def random_case(max_h,max_m):
 n=random.randrange(1,max_h+1)
 H=nx.gnp_random_graph(n,random.random(),seed=random.randrange(2**32))
 mods=[nx.gnp_random_graph(random.randrange(1,max_m+1),random.random(),seed=random.randrange(2**32)) for _ in range(n)]
 return H,mods,subst(H,mods)

if __name__=='__main__':
 atlas=nx.graph_atlas_g(); small=[G for G in atlas if 1<=len(G)<=3];cnt=0
 for H in atlas:
  if not 1<=len(H)<=4:continue
  for mods in product(small,repeat=len(H)):
   assert optimum(data(subst(H,mods))[0])==quotient(H,mods,'t')
   cnt+=1
 print('exhaustive',cnt)
 random.seed(13)
 for _ in range(3000):
  H,mods,G=random_case(6,4)
  assert optimum(data(G)[0])==quotient(H,mods,'t')
 print('random total',3000)
 random.seed(131)
 for _ in range(3000):
  H,mods,G=random_case(5,3)
  assert rank(G)==quotient(H,mods,'r')==formula_rank(H,mods)
 print('random independent rank',3000)
 random.seed(1313)
 for _ in range(3000):
  H,mods,G=random_case(5,3);N,C=data(G)
  assert optimum(C)==quotient(H,mods,'g')
  assert (optimum(N)==2*optimum(C))==equality(H,mods)
 print('random closed and equality',3000)
