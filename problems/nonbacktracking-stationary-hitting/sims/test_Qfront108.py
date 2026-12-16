from Qfront108 import *
from Qpair108 import inverse_num
from Qvar108 import shifted_budget
import networkx as nx,random
rng=random.Random(3108);ct=0;rows=0;nr=0
for graph in (nx.petersen_graph(),nx.dodecahedral_graph()):
 n=len(graph);G=[set(graph[v]) for v in range(n)]
 L=[[3*int(i==j)-int(j in G[i]) for j in range(1,n)] for i in range(1,n)]
 M,d=inverse_num(L);M=[[0]*n]+[[0]+row for row in M]
 r=lambda a,b:F(M[a][a]+M[b][b]-2*M[a][b],d)
 for _ in range(16):
  sel=[rng.randrange(n)];t=rng.randint(2,n-1)
  while len(sel)<t:sel.append(rng.choice(sorted({v for u in sel for v in G[u]}-set(sel))))
  idx={v:i for i,v in enumerate(sel)};P=[{idx[w] for w in G[v] if w in idx} for v in sel]
  front=[i for i in range(len(P)) if len(P[i])<3];s=[3-len(P[i]) for i in front]
  fidx={sel[i]:j for j,i in enumerate(front)}
  true=[tuple(sorted(fidx[v] for v in G[w] if v in fidx)) for w in set(range(n))-set(sel)];true=[ns for ns in true if ns]
  masks=tuple(ns for k in (1,2,3) for ns in combinations(range(len(front)),k))
  exact={edge(a,b):r(sel[a],sel[b]) for a,b in combinations(range(len(P)),2)}
  for l in (1,2):
   m=l*graph.number_of_edges();reason,info,counts=prune(P,m,front,s,masks,{},exact)
   assert reason is None,(reason,graph,sel,l,counts)
   assert all(ns in info['support'] and (l,)*len(ns) in info['support'][ns] for ns in true)
   lp,variants,lab,targets=build(P,m,front,s,info,exact,dmax=n-len(P))
   X=[true.count(ns) if ls==(l,)*len(ns) else 0 for ns,ls in variants]+[l]*len(lab)
   for j,(a,b) in enumerate(zip(lp.A,lp.b)):
    assert sum(x*y for x,y in zip(a,X))<=b,(graph.name,sel,l,j,sum(x*y for x,y in zip(a,X)),b)
   for spec in targets:
    a,b,t,ts=spec;assert exact[edge(a,b)]<=t-sum(w*X[j] for j,w in ts),(spec,graph.name,sel,l)
    y=[F(rng.randint(-10,10),13) for _ in P]
    cs,ts,b0=row(P,front,[ns for ns,_ in variants],spec,y)
    assert sum(cs[j]*X[j] for j in range(len(cs)))+sum(w*X[j] for j,w in ts)<=b0
    cs,b0=shifted_budget(info['geo'],a,b,exact[edge(a,b)],F(rng.randint(-3,3),10))
    assert sum(cs[info['masks'].index(ns)] for ns in true)<=b0
    nr+=1
   tag,cert,stats=separate(P,front,variants,targets,lp,maxiter=4)
   assert tag!='cert',(graph,sel,l,stats)
   assert all(sum(x*y for x,y in zip(a,X))<=b for a,b in zip(lp.A,lp.b))
   ct+=1;rows+=len(lp.A)
lp=ExactLP(2);lp.le([(0,1)],0);lp.le([(1,1)],0);lp.le([(0,-1),(1,-1)],-1)
assert lp.solve().status==2 and lp.verify(lp.farkas())
print('PASS',ct,'valid variant LP cases;',rows,'exact LP inequalities;',nr,'affine and shifted test rows each; Farkas PASS')
