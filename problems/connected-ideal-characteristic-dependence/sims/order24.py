"""Order24 singular graph census, extending Agent21 order23 checker."""
import itertools as I, math, collections, time, json
import networkx as nx
from sympy import Matrix
N=24; B1=math.comb(N,2)-9*N+24; B2=B1+6

def edge(u,v):return (min(u,v),max(u,v))
def vertices(E):return set(I.chain.from_iterable(E))
def part(n,m=3):
 if n==0:yield ()
 for a in range(m,n+1):
  for p in part(n-a,a):yield (a,)+p

def extend_cycle(E,L):
 n=max(vertices(E),default=-1)+1
 for k in range(min(n,L)+1):
  for oldset in I.combinations(range(n),k):
   if not k:
    yield E|frozenset(edge(n+i,n+(i+1)%L) for i in range(L));continue
   for pos in I.combinations(range(1,L),k-1):
    for old in I.permutations(oldset[1:]):
     arr=[None]*L;arr[0]=oldset[0]
     for i,v in zip(pos,old):arr[i]=v
     new=n
     for i in range(1,L):
      if arr[i] is None:arr[i]=new;new+=1
     add=frozenset(edge(arr[i],arr[(i+1)%L]) for i in range(L))
     if not E&add:yield E|add

def iso_unique(items):
 d=collections.defaultdict(list)
 for E,F in items:
  G=nx.Graph();G.add_edges_from(E,t=3);G.add_edges_from(F,t=4)
  key=nx.weisfeiler_lehman_graph_hash(G,edge_attr='t')
  if any(nx.is_isomorphic(G,H,edge_match=lambda a,b:a['t']==b['t']) for H in d[key]):continue
  d[key].append(G);yield E,F

def even_graphs(S):
 if S==0:yield frozenset();return
 all_graphs=set()
 for p in part(S):
  gs={frozenset()}
  for L in p:
   gs={x for E in gs for x in extend_cycle(E,L)}
   gs={E for E,F in iso_unique((E,frozenset()) for E in gs)}
  all_graphs.update(gs)
 for E,F in iso_unique((E,frozenset()) for E in all_graphs):yield E

def local_delta(q3,q4):
 if q3%2:return 999
 if q4==0:return {0:0,2:1,4:3,6:6}.get(q3,999)
 if q4==1:return 6 if q3<=2 else 10 if q3==4 else 999
 if q4==2:return 6 if q3==0 else 10 if q3==2 else 999
 if q4==3:return 10 if q3==0 else 999
 return 999

def local(E,F):
 deg3=collections.Counter(I.chain.from_iterable(E));deg4=collections.Counter(I.chain.from_iterable(F));V=vertices(E|F)
 D=[local_delta(deg3[v],deg4[v]) for v in V]
 if max(D,default=0)>=999:return False
 P=sum({0:0,1:0,3:1,6:3,10:6}[d] for d in D)
 return (5*len(E)+9*len(F)+sum(D)<=B1 and 7*len(E)+13*len(F)+P<=B2)

def add_four(E,F):
 n=max(vertices(E|F),default=-1)+1
 for u in range(n+1):
  for v in range(u+1,n+1+(u==n)):
   a=(u,v)
   if a not in E|F:
    G=F|{a}
    if local(E,G):yield E,G

def graph_filter(E,F):
 Z=E|F;V=vertices(Z);adj={u:set() for u in V}
 for u,v in Z:adj[u].add(v);adj[v].add(u)
 for u,v in I.combinations(V,2):
  C=adj[u]&adj[v];e=edge(u,v)
  if e not in Z and len(C)>=3:return False
  if e in Z:
   if len(C)>(3 if e in E else 4):return False
   if any(edge(a,b) in Z for a,b in I.combinations(C,2)):return False
 for u in V:
  A=[v for v in adj[u] if edge(u,v) in F]
  if any(edge(a,b) in Z for a,b in I.combinations(A,2)):return False
 return True

def all_graphs():
 for S in [0,*range(3,B2//7+1)]:
  gs=[(E,frozenset()) for E in even_graphs(S) if local(E,frozenset())]
  for T in range((B1-6*S)//15+1):
   if T:gs=list(iso_unique(set((E,F) for E0,F0 in gs for E,F in add_four(E0,F0))))
   for E,F in gs:
    if graph_filter(E,F):yield S,T,E,F

def det(A):
 n=len(A)
 if n==0:return 1
 if n==1:return A[0][0]
 if n==2:return A[0][0]*A[1][1]-A[0][1]*A[1][0]
 return sum((-1)**i*A[0][i]*det([r[:i]+r[i+1:] for r in A[1:]]) for i in range(n))

def data(E,F):
 Z=E|F;edges=sorted(Z);V=sorted(vertices(Z));G=nx.Graph();G.add_edges_from(Z)
 forest=nx.minimum_spanning_tree(G);chords=[e for e in edges if e not in {edge(*a) for a in forest.edges}];r=len(chords)
 if not r:return None
 def cycle_vec(c):
  ee={edge(a,b):(1 if a<b else -1) for a,b in zip(c,c[1:]+c[:1])}
  return tuple(ee.get(e,0) for e in edges)
 fund=[]
 for u,v in chords:fund.append(cycle_vec([u]+nx.shortest_path(forest,v,u)[:-1]))
 assert all(fund[i][edges.index(c)]==int(i==j) for i in range(r) for j,c in enumerate(chords))
 short=[]
 for a,b,c in I.combinations(V,3):
  if all(e in Z for e in [edge(a,b),edge(b,c),edge(a,c)]):short.append(cycle_vec([a,b,c]))
 for a,b,c,d in I.combinations(V,4):
  for cyc in [(a,b,c,d),(a,b,d,c),(a,c,b,d)]:
   x,y,z,w=cyc
   if all(edge(u,v) in Z for u,v in zip(cyc,cyc[1:]+cyc[:1])) and edge(x,z) not in Z and edge(y,w) not in Z:short.append(cycle_vec(list(cyc)))
 s=len(short)
 if s>r:return 'dependent'
 cap=tuple((3 if e in E else 4)-sum(abs(x[i]) for x in short) for i,e in enumerate(edges))
 if min(cap,default=0)<0:return 'dependent'
 if s==0:row_sel=();inv=[]
 else:
  sc=[[x[edges.index(c)] for x in short] for c in chords]
  row_sel=None
  for rows in I.combinations(range(r),s):
   A=[sc[i] for i in rows];D=det(A)
   if abs(D)==1:
    row_sel=rows;inv=Matrix(A).inv();break
  if row_sel is None:
   if Matrix(sc).rank()<s:return 'dependent'
   return ('no_unit_minor',s,r,sc)
 rows_rem=tuple(i for i in range(r) if i not in row_sel)
 if s: coeff=Matrix([sc[i] for i in rows_rem])*inv if rows_rem else None
 else:coeff=None
 R=r-s
 if not R:return (0,)
 def qproj(x):return tuple(x[i]-sum(int(coeff[j,k])*x[row_sel[k]] for k in range(s)) for j,i in enumerate(rows_rem))
 chordcaps=[cap[edges.index(e)] for e in chords]
 cols=[]
 for x in I.product(*(range(-c,c+1) for c in chordcaps)):
  q=qproj(x)
  if not any(q):continue
  if next(a for a in q if a)<0:continue
  signed=tuple(sum(x[k]*fund[k][j] for k in range(r)) for j in range(len(edges)))
  y=tuple(map(abs,signed))
  if all(a<=b for a,b in zip(y,cap)):cols.append((q,y,signed))
 by=collections.defaultdict(dict)
 for q,y,z in cols:by[q][y]=z
 cols=[]
 for q,ys in by.items():
  for y,z in ys.items():
   if not any(w!=y and all(a<=b for a,b in zip(w,y)) for w in ys):cols.append((q,y,z))
 return (R,cap,cols,edges,short,chords)

def pf_ge5(n):
 n=abs(n)
 if not n:return 0
 while n%2==0:n//=2
 while n%3==0:n//=3
 return n

def bad_data(d):
 R=d[0]
 if not R:return []
 cap,cols=d[1:3];out=[]
 def rec(start,rem,chosen):
  k=len(chosen)
  if k:
   qs=[c[0] for c in chosen];g=0
   for rr in I.combinations(range(R),k):
    g=math.gcd(g,det([[q[i] for q in qs] for i in rr]))
    if g==1:break
   if g and pf_ge5(g)>1:out.append((g,qs,chosen[:]))
   if not g:return
  if k==R:return
  for j in range(start,len(cols)):
   c=cols[j]
   if all(a<=b for a,b in zip(c[1],rem)):
    rec(j+1,tuple(b-a for a,b in zip(c[1],rem)),chosen+[c])
 rec(0,cap,[])
 return out

if __name__=='__main__':
 cnt=collections.Counter();bad=[];maxR=0;t=time.time();nonunit=[]
 for S,T,E,F in all_graphs():
  cnt[S,T,'graphs']+=1
  d=data(E,F)
  if d is None or d=='dependent':cnt[S,T,str(d)]+=1;continue
  if d[0]=='no_unit_minor':nonunit.append((S,T,E,F,d));print('NO UNIT MINOR',S,T,E,F,d,flush=True);continue
  R=d[0];maxR=max(maxR,R);cnt[S,T,'R'+str(R)]+=1
  if R:
   b=bad_data(d)
   if b:
    bad.append((S,T,E,F,d,b));print('BAD',S,T,sorted(E),sorted(F),'R',R,'num',len(b),'g',sorted(set(v[0] for v in b)),'examples',[(v[0],v[1]) for v in b[:3]],flush=True)
 print('counts',sorted(cnt.items()),'graphs',sum(v for k,v in cnt.items() if k[-1]=='graphs'),'maxR',maxR,'bad',len(bad),'time',time.time()-t)
 print('bad gcds',collections.Counter(g for _,_,_,_,_,b in bad for g,_,_ in b))
 assert not nonunit
 with open('/tmp/order24_bad.json','w') as f:json.dump([{'S':S,'T':T,'E':sorted(E),'F':sorted(F),'edges':d[3],'short':d[4],'bad':b} for S,T,E,F,d,b in bad],f)
