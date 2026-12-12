from golomb_automata57 import machine,minimize
from golomb_extrema57 import extrema,solve_int
from fractions import Fraction as Q
from math import lcm
import networkx as nx
from collections import Counter,deque
import sys

def arr(x):return '#['+','.join(map(str,x))+']'
def cert(r):
 c,t,d,e=machine(r,verify=2000);T,D=minimize(t,d);lam,x,rho,trace,p,v=extrema(T,D)
 n=len(T);g=nx.DiGraph();g.add_nodes_from(range(n));g.add_edges_from((s,u) for s,row in enumerate(T) for u in row)
 groups=[0]*n;rank=[None]*n;weights=[0]*n
 for S in nx.strongly_connected_components(g):
  S=sorted(S);ids={s:i for i,s in enumerate(S)};m=len(S)
  if not all(t in ids for s in S for t in T[s]):continue
  rep=S[0]
  A=[[r*int(i==j) for j in range(m)] for i in range(m)]
  for j,s in enumerate(S):
   for t in T[s]:A[ids[t]][j]-=1
  A[-1]=[1]*m;pi=solve_int(A,[Q(0)]*(m-1)+[Q(1)])
  den=lcm(*(x.denominator for x in pi))
  dist=nx.single_source_shortest_path_length(g.subgraph(S).reverse(),rep)
  for i,s in enumerate(S):groups[s]=rep+1;rank[s]=dist[s];weights[s]=int(pi[i]*den)
 Qs=deque(s for s in range(n) if groups[s]);seen=set(Qs)
 # Distances to any closed class, independent of rank within those classes.
 dist={s:0 for s in Qs}
 while Qs:
  s=Qs.popleft()
  for t in g.predecessors(s):
   if t not in seen:seen.add(t);dist[t]=dist[s]+1;rank[t]=dist[t];Qs.append(t)
 assert all(x is not None for x in rank)
 den=lcm(*(x.denominator for x in rho+v+[lam]));i=next(i for i in range(1,r) if sum(rho[t] for t in T[0][:i])-lam*i+v[T[0][i]]==0)
 vals=[('r',r),('tr',arr([arr(row) for row in T])),('out',arr(D)),('den',den),('rho',arr([int(x*den) for x in rho])),('v',arr([int(x*den) for x in v])),('lam',int(lam*den)),('pol',arr(p)),('rootDigit',i),('group',arr(groups)),('rank',arr(rank)),('pi',arr(weights))]
 print(f'def cert{r} : Cert := {{\n  '+',\n  '.join(f'{k} := {z}' for k,z in vals)+'\n}')
 print(f'theorem check{r} : valid cert{r} = true := by decide +kernel')
 print(f'theorem slope{r} : (cert{r}.lam : Rat) / cert{r}.den = ({lam.numerator} : Rat) / {lam.denominator} := by decide +kernel')
 print(f'#print axioms check{r}\n#print axioms slope{r}')
for r in map(int,sys.argv[1:] or range(2,13)):cert(r)
