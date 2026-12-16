"""Literal PSD exchange, minimum edge clique cover, and matched stopping-set checks."""
from functools import lru_cache
from itertools import combinations
import networkx as nx

def neighbors(G):
 return [sum(1<<j for j in G[i]) for i in range(len(G))]
def fort_masks(G):
 n=len(G);N=1<<n;allmask=N-1;A=neighbors(G);F=[0]*N;fort=[False]*N;fort[0]=True
 for W in range(1,N):
  todo=W;ok=True
  while todo and ok:
   x=todo&-todo;comp=x;q=x
   while q:
    x=q&-q;q^=x;add=A[x.bit_length()-1]&W&~comp;comp|=add;q|=add
   todo&=~comp
   blue=allmask^W
   while blue:
    x=blue&-blue;blue^=x
    if (A[x.bit_length()-1]&comp).bit_count()==1:ok=False;break
  if ok: F[W]=W;fort[W]=True
  else:
   q=W
   while q:
    x=q&-q;q^=x;F[W]|=F[W^x]
    if F[W]==W:break
 return fort,F

def matroid(fort,F):
 for W in range(1,len(fort)):
  if fort[W]:
   todo=W
   while todo:
    x=todo&-todo;P=W^F[W^x];q=P
    while q:
     y=q&-q;q^=y
     if W^F[W^y]!=P:return False,(W,x,y)
    todo&=~P
 return True,None

def cover(G):
 E=sorted(tuple(sorted(e)) for e in G.edges());index={e:i for i,e in enumerate(E)}
 C=sorted(tuple(sorted(c)) for c in nx.find_cliques(G) if len(c)>=2)
 masks=[sum(1<<index[e] for e in combinations(c,2)) for c in C]
 choices=[[i for i,m in enumerate(masks) if m>>j&1] for j in range(len(E))]
 @lru_cache(None)
 def opt(U):
  if not U:return ()
  j=min((j for j in range(len(E)) if U>>j&1),key=lambda j:len(choices[j]))
  return min(((i,)+opt(U&~masks[i]) for i in choices[j]),key=lambda t:(len(t),t))
 return [C[i] for i in opt((1<<len(E))-1)]

def incidence(G,C):
 B=nx.Graph();B.add_nodes_from(('v',v) for v in G);B.add_nodes_from(('r',i) for i in range(len(C)))
 B.add_edges_from((('v',v),('r',i)) for i,c in enumerate(C) for v in c);return B

def matched_stopping(B,C):
 cycles=nx.cycle_basis(B)
 if not cycles:return None
 cyc=cycles[0]; W={x[1] for x in cyc if x[0]=='v'};M={}
 for i,x in enumerate(cyc):
  if x[0]=='v':assert cyc[(i+1)%len(cyc)][0]=='r';M[x[1]]=cyc[(i+1)%len(cyc)][1]
 while True:
  j=next((j for j,c in enumerate(C) if len(W.intersection(c))==1),None)
  if j is None:break
  assert j not in M.values();v=next(v for v in C[j] if v not in W)
  W.add(v);M[v]=j
 assert len(W)==len(M)==len(set(M.values()))
 assert all(v in C[j] for v,j in M.items())
 assert all(len(W.intersection(c))!=1 for c in C)
 return W,M

def check_forest_all(G,C,fort,F):
 # Independent sets and cyclic sets of the incidence transversal matroid.
 N=1<<len(G);r=[]
 for W in range(N):
  B=nx.Graph();left=[('v',v) for v in G if W>>v&1];B.add_nodes_from(left)
  B.add_nodes_from(('r',i) for i in range(len(C)))
  B.add_edges_from((('v',v),('r',i)) for v in G if W>>v&1 for i,c in enumerate(C) if v in c)
  r.append(len(nx.algorithms.bipartite.maximum_matching(B,top_nodes=left))//2)
 for W in range(N):
  assert (r[W]==W.bit_count())==(F[W]==0)
  assert fort[W]==all(r[W]==r[W^(1<<v)] for v in G if W>>v&1)
 return N

def main():
 count=positive=blocks=equal=chordal=nonblockeq=cyclic=forest_masks=0;gapmin=None
 for G in nx.graph_atlas_g():
  if len(G)<2 or not nx.is_connected(G):continue
  count+=1;fort,F=fort_masks(G);ok,witness=matroid(fort,F);positive+=ok
  d=max(W.bit_count() for W in range(len(F)) if F[W]==0)
  C=cover(G);k=len(C);assert d<=k
  block=all(G.subgraph(S).number_of_edges()==len(S)*(len(S)-1)//2 for S in nx.biconnected_components(G))
  blocks+=block;equal+=d==k;ch=nx.is_chordal(G);chordal+=ch
  B=incidence(G,C);stop=matched_stopping(B,C)
  assert (stop is None)==block
  if stop:
   cyclic+=1;W,M=stop;mask=sum(1<<v for v in W);assert fort[mask]
   if d==k:
    nonblockeq+=1;assert not ok and witness
   if ok:gapmin=k-d if gapmin is None else min(gapmin,k-d)
  else:
   assert ok and d==k
   forest_masks+=check_forest_all(G,C,fort,F)
  if ch:assert d==k and ok==block
  if ok and d==k:assert block
 print('connected atlas graphs',count,'PSD matroid',positive,'block',blocks,'clique equality',equal,'chordal',chordal)
 print('cyclic optimal incidence witnesses',cyclic,'nonblock equality',nonblockeq,'forest masks checked',forest_masks,'minimum nonblock matroid gap',gapmin)
 print('PASS: literal exchange, exact minimum clique cover, matched stopping forts, transversal cyclic/independence in all block cases.')

if __name__=='__main__':main()
