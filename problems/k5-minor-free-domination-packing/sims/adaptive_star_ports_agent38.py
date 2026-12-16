from fractions import Fraction as F
from itertools import product
import random, networkx as nx

def prob(r): return F(2,3)**r

def f(r): return F(r,3)-1+prob(r)

def w0(a): return min(F(1,3),F(1,a))

def slack(a,b): return F(1,3)-(1-a*w0(a))*prob(b)

def local_checks(limit=60):
    n=0
    for a in range(limit+1):
      for b in range(limit+1):
        if a+b<2: continue
        r=a+b; base=F(5,36)*(3*r-4)-F(r,12)
        if a==0: assert f(r)<=base
        else:
          L=f(b)+F(a,3)-a*w0(a)*prob(b)
          assert L==base-F(1,9)-slack(a,b)
          if (a,b)==(1,1): assert slack(a,b)==-F(1,9)
          else:
            assert slack(a,b)>=0
            for t,cap in [(1,F(1,6)),(2,F(5,18))]:
              wp=min(F(1,3-t),F(1,a))
              assert (w0(a)-F(1,3)**t*wp)*prob(b)<=cap+slack(a,b)/a
              n+=1
        n+=1
    assert F(1)-F(1,27)-F(6,9)>=F(3,12)
    return n

def residual(groups,centers):
    groups={i:tuple(v) for i,v in enumerate(groups)}; C=[set(x) for x in centers]; peel=[]
    while True:
      marks={x for g in groups.values() for x in g}
      C=[x&marks for x in C if len(x&marks)>=2]
      d={v:sum(v in x for x in C) for v in marks}
      safe=next(((i,v) for i,g in groups.items() for v in g if d[v]==0),None)
      if not safe: break
      i,v=safe; peel.append(v); del groups[i]
    return groups,C,peel

def model(groups,centers,rng,enumerate_limit=8):
    graph=nx.Graph();graph.add_nodes_from(v for g in groups for v in g)
    for a,h,b in groups: graph.add_edges_from([(a,h),(h,b)])
    for j,S in enumerate(centers): graph.add_edges_from((("c",j),v) for v in S)
    assert nx.check_planarity(graph)[0]
    for u,v in list(graph.edges):
      graph.remove_edge(u,v)
      assert not nx.has_path(graph,u,v) or nx.shortest_path_length(graph,u,v)>=7
      graph.add_edge(u,v)
    original_m=len(groups); gs,C,peel=residual(groups,centers);m=len(gs)
    if m==0: return (0,0,0,0,len(peel))
    assert m>=2
    idx={v:i for i,g in gs.items() for v in g}
    ports={v:[j for j,S in enumerate(C) if v in S] for v in idx}
    assert all(ports[v] for v in idx)
    assert all(len({idx[v] for v in S})==len(S) for S in C)
    flex={i for i,g in gs.items() if all(len(ports[v])==1 for v in g)}
    complex_=set(gs)-flex; a=[sum(idx[v] in flex for v in S) for S in C]; b=[len(S)-aa for S,aa in zip(C,a)]
    bad={j for j in range(len(C)) if (a[j],b[j])==(1,1)}
    E=sum(map(len,C)); D=sum(3*len(S)-4 for S in C); N=sum(aa>0 for aa in a); P=sum(aa==1 for aa in a)
    assert D<=6*m-8 and E>=3*len(flex)+4*len(complex_)
    assert N>=F(3*len(flex)+P,4)
    if len(flex)>=2: assert N>=F(3*len(flex)+P,4)+2
    ts=[sum(ports[v][0] in bad for v in gs[i]) for i in flex]
    # Exact expected lower bound for adaptive fractional matching, via local probability formula.
    base_loss=sum((f(bb)+F(aa,3)-(aa*w0(aa)*prob(bb) if aa else 0)) for aa,bb in zip(a,b))
    improvement=F(0)
    for i in flex:
      js=[ports[v][0] for v in gs[i]]; t=sum(j in bad for j in js)
      if t:
        others=[j for j in js if j not in bad]
        improvement+=1-F(1,3)**t-F(2*t,9)-sum((w0(a[j])-F(1,3)**t*min(F(1,3-t),F(1,a[j])))*prob(b[j]) for j in others)
    assert m-base_loss+improvement>=F(m,2)+F(10,9)
    # Replay adaptive fractional construction on exact assignments for small complex count, random otherwise.
    ordered=sorted(complex_); exact=len(ordered)<=enumerate_limit
    choices=product(range(3),repeat=len(ordered)) if exact else (tuple(rng.randrange(3) for _ in ordered) for _ in range(50))
    sum_bound=F(0);count=0
    for choice in choices:
      selected={gs[i][j] for i,j in zip(ordered,choice)}
      T=[len(S&selected) for S in C]; blocked={j for j,t in enumerate(T) if t}
      W={}; total=F(0)
      for i in flex:
        js=[ports[v][0] for v in gs[i]]; bb=[j for j in js if j in bad]; t=len(bb)
        available=[j for j in bb if j not in blocked]
        if available: W[i,available[0]]=F(1)
        elif t==0:
          for j in js:
            if j not in blocked: W[i,j]=w0(a[j])
        elif t<3:
          for j in js:
            if j not in bad and j not in blocked: W[i,j]=min(F(1,3-t),F(1,a[j]))
      assert all(sum(w for (i,j),w in W.items() if i==k)<=1 for k in flex)
      assert all(sum(w for (i,j),w in W.items() if j==k)<=1 for k in range(len(C)))
      count+=1;sum_bound+=len(complex_)-sum(max(t-1,0) for t in T)+sum(W.values())
      # An actual matching can round the fractional weights; check compatibility of chosen marks.
      if count<=10:
        H=nx.Graph();H.add_nodes_from(flex,bipartite=0);H.add_nodes_from((("c",j) for j in range(len(C))),bipartite=1)
        for (i,j),w in W.items(): H.add_edge(i,("c",j))
        mat=nx.algorithms.bipartite.maximum_matching(H,top_nodes=flex) if flex else {}
        assert len(mat)//2>=sum(W.values())
        Psel=set(selected)
        for j,S in enumerate(C):
          q=list(S&Psel)
          Psel.difference_update(q[1:])
        for i in flex:
          if i in mat:
            j=mat[i][1];Psel.add(next(v for v in gs[i] if j in ports[v]))
        Psel.update(peel)
        assert all(nx.shortest_path_length(graph,u,v)>=3 if nx.has_path(graph,u,v) else True for u in Psel for v in Psel if u<v)
    if exact: assert sum_bound/count>=m-base_loss+improvement
    return (m,len(flex),len(bad),max(ts,default=0),count)

def cube_surface(L):
    V=[v for v in product(range(L+1),repeat=3) if 0 in v or L in v];H=nx.Graph();H.add_nodes_from(V)
    for v in V:
      for k in range(3):
        w=list(v);w[k]+=1;w=tuple(w)
        if w in H: H.add_edge(v,w)
    return H

def expand(H,rng):
    ok,emb=nx.check_planarity(H);assert ok
    groups=[tuple(range(3*i,3*i+3)) for i in range(len(H))]; index={v:i for i,v in enumerate(H)};assign={}
    for v in H:
      nb=list(emb.neighbors_cw_order(v));n=len(nb);assert n>=3
      cuts=sorted(rng.sample(range(1,n),2));labels=[0]*cuts[0]+[1]*(cuts[1]-cuts[0])+[2]*(n-cuts[1]);shift=rng.randrange(n);nb=nb[shift:]+nb[:shift]
      for w,j in zip(nb,labels):assign[v,w]=groups[index[v]][j]
    return groups,[{assign[v,w],assign[w,v]} for v,w in H.edges]

def add_centers(groups,C,rng,tries=80):
    G=nx.Graph();G.add_nodes_from(v for g in groups for v in g)
    for a,h,b in groups:G.add_edges_from([(a,h),(h,b)])
    for j,S in enumerate(C):G.add_edges_from((("c",j),v) for v in S)
    for t in range(tries):
      r=rng.randint(2,min(6,len(groups)));S={rng.choice(groups[i]) for i in rng.sample(range(len(groups)),r)}
      if any(nx.has_path(G,u,v) and nx.shortest_path_length(G,u,v)<6 for u in S for v in S if u<v):continue
      j=len(C);G.add_edges_from((("c",j),v) for v in S)
      if nx.check_planarity(G)[0]: C.append(S)
      else:G.remove_node(("c",j))
    return C

if __name__=='__main__':
  print('local exact inequalities:',local_checks())
  rng=random.Random(381163);stats=[];high=0
  for L in (1,2,3):
    for _ in range(3):
      gs,C=expand(cube_surface(L),rng);C=add_centers(gs,C,rng,40);high+=sum(len(S)>=3 for S in C);stats.append(model(gs,C,rng,6))
  for m in range(3,10):
    for _ in range(12):
      gs=[tuple(range(3*i,3*i+3)) for i in range(m)];C=add_centers(gs,[],rng,100);high+=sum(len(S)>=3 for S in C);stats.append(model(gs,C,rng,6))
  print('models:',len(stats),'nonempty residuals:',sum(t[0]>0 for t in stats),'high centers:',high,'bad ports:',sum(t[2] for t in stats),'max group bad ports:',max(t[3] for t in stats),'assignments/peels:',sum(t[4] for t in stats))
