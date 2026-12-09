#!/usr/bin/env python3
import census as C, order42_check as O
import itertools as I, collections as K, functools as F, sys, time
import networkx as nx
S=C.S; G=O.G

@F.lru_cache(maxsize=20000)
def twocut(es):
 # Find a bridge after deleting one edge of the bridgeless cubic multigraph.
 adj=K.defaultdict(list)
 for i,(a,b) in enumerate(es):
  adj[a[0]].append((b[0],i));adj[b[0]].append((a[0],i))
 vs=tuple(sorted(adj))
 for rem in range(len(es)):
  tin={};low={};bridge=[]
  def dfs(v,par):
   tin[v]=low[v]=len(tin)
   for w,i in adj[v]:
    if i==rem or i==par:continue
    if w in tin:low[v]=min(low[v],tin[w])
    else:
     dfs(w,i);low[v]=min(low[v],low[w])
     if low[w]>tin[v]:bridge.append(i)
  dfs(vs[0],-1);assert len(tin)==len(vs)
  if bridge:return rem,bridge[0]
 return None

def canon_es(es):return tuple(sorted(tuple(sorted(e)) for e in es))

@F.lru_cache(maxsize=20000)
def rotations(es):
 vs=tuple(sorted({a[0] for e in es for a in e}));n=len(vs);mask_all=sum(1<<v for v in vs)
 assert len(es)*2==3*n
 if n==2:
  rr=[]
  for mask in (0,1<<vs[1]):
   fs,_=S.faces(es,mask); 
   if len(fs)==3:rr.append(mask)
  assert len(rr)==1
  return tuple(rr)
 cut=twocut(es)
 if cut is not None:
  i,j=cut;rest=[e for k,e in enumerate(es) if k not in cut];adj=K.defaultdict(list)
  for a,b in rest:adj[a[0]].append(b[0]);adj[b[0]].append(a[0])
  seen={vs[0]};todo=[vs[0]]
  while todo:
   v=todo.pop()
   for w in adj[v]:
    if w not in seen:seen.add(w);todo.append(w)
  assert seen!=set(vs)
  assert all((a[0] in seen)!=(b[0] in seen) for k,(a,b) in enumerate(es) if k in cut)
  pieces=[]
  for vv in (seen,set(vs)-seen):
   a,b=[d for k in cut for d in es[k] if d[0] in vv];assert a[0]!=b[0]
   e0=[e for e in rest if e[0][0] in vv]+[(a,b)]
   pieces.append((canon_es(e0),sum(1<<v for v in vv)))
  ra,rb=(rotations(p[0]) for p in pieces)
  out=[]
  for a,b in I.product(ra,rb):
   for z in (b,b^pieces[1][1]):
    r=a|z;fs,_=S.faces(es,r)
    if n-len(es)+len(fs)==2:out.append(r)
  return tuple(sorted(set(out)))
 # Bridgeless cubic graph without 2-edge cut is simple and 3-vertex-connected.
 gr=nx.Graph();gr.add_edges_from((a[0],b[0]) for a,b in es);assert gr.number_of_edges()==len(es)
 plan,emb=nx.check_planarity(gr)
 if not plan:return ()
 ports={}
 for a,b in es:ports[a[0],b[0]]=a[1];ports[b[0],a[0]]=b[1]
 mask=0
 for v in vs:
  w=tuple(ports[v,u] for u in emb.neighbors_cw_order(v));assert sorted(w)==[0,1,2]
  if (w[1]-w[0])%3==2:mask|=1<<v
 if mask>>vs[0]&1:mask^=mask_all
 fs,_=S.faces(es,mask);assert n-len(es)+len(fs)==2
 return (mask,)


def graph_variants(cs,bm,extra):
 al={};sp={};edges=[];offset=0
 for cy in cs:
  side,w=cy.side,cy.w;n=len(w)
  for i,(p,e) in enumerate(w):
   v=offset+i;dst=sp if e==2 or w[i-1][1]==2 else al;dst[v]=6*side+p
   a=(v,1);b=(offset+(i+1)%n,0);p0=C.P[p]
   if e==0:zs=(('C',p0[2],1-side),)
   elif e==1:zs=(('A',p0[2],1-side),('E',p0[1],side),('A',p0[0],1-side))
   else:zs=(('B',p0[2],1-side),)
   edges.append((a,b,zs))
  offset+=n
 dt=K.Counter(tuple(sorted((i,6+C.SW[1][i]))) for i in al.values() if i<6)
 for dm in O.match_classes(al,dt):
  for sm in O.match_classes(sp,K.Counter(bm)):
   ee=edges.copy()
   for i,j in dm:ee.append(((i,2),(j,2),()))
   for ex in S.compositions(extra//6,len(sm)+1):
    # last coordinate counts R-only cycles, whose positions are immaterial for whole-face tests.
    es=ee.copy()
    for (i,j),k in zip(sm,ex):
     a,b=sp[i],sp[j];s,p=divmod(a,6);t,q=divmod(b,6)
     w0=C.BP[tuple(sorted((a,b)))][1];L=len(w0)+6*k
     opts=[w for w in S.paths(S.port(C.P[p],1),S.port(C.P[q],1),L) if len(w)==L and (len(w)+1)%2==s^t];assert len(opts)==1
     w=tuple((x,c,s^((h+1)%2)) for h,(x,c) in enumerate(opts[0]));es.append(((i,2),(j,2),w))
    assert len(es)==3*offset//2
    yield tuple(es),offset,6*ex[-1]

# All height letter parities, stronger than the initial 18-bit ordinary mask.
HP={}
for t,c,s in I.product('ABCDEF',range(3),range(2)):
 z=S.vlabel(t,c);k=0;bits=S.INV[t,c,s]
 if s:z=tuple(map(G.mate,z))
 for i,j in I.combinations(range(3),2):
  for h in G.ALL:
   l=G.hletter(z[i],z[j],h)
   if l is not None:bits^=1<<(18+5*k+l)
   k+=1
 HP[t,c,s]=bits

@F.lru_cache(maxsize=200000)
def masks(labs):
 n=len(labs);vec=[]
 for t,c,s in labs:
  x={'B':1,'C':-1,'F':-1}.get(t,0);y=S.F2.get(t,0)
  v=(x*(int(c==0)-int(c==2)),x*(int(c==1)-int(c==2)),y*(int(c==0)-int(c==2)),y*(int(c==1)-int(c==2)))
  vec.append((*v,(1-2*s)%3,HP[t,c,s]))
 def subsets(lo,hi):
  z=[(0,0,0,0,0,0,0)]
  for i in range(lo,hi):
   v=vec[i];z+=[(a+v[0],b+v[1],c+v[2],d+v[3],(e+v[4])%3,f^v[5],m|1<<i) for a,b,c,d,e,f,m in z]
  return z
 mid=n//2;tab=K.defaultdict(list)
 for *a,m in subsets(0,mid):tab[tuple(a)].append(m)
 out=[]
 for a,b,c,d,e,f,m in subsets(mid,n):
  for mm in tab.get((-a,-b,-c,-d,-e%3,f),()):
   x=m|mm;w=tuple(labs[i] for i in range(n) if x>>i&1)
   assert O.coarse(w)
   if O.allwords(w):out.append(x)
 return tuple(out)

def word_candidates(labels,word):
 n=len(word)
 if not n:return [(0,())]
 labs=tuple(labels[i] for i in word)
 # cache by rotation of the label word (not IDs)
 shift=min(range(n),key=lambda i:labs[i:]+labs[:i]);lab=labs[shift:]+labs[:shift];ids=word[shift:]+word[:shift]
 return [(sum(1<<ids[i] for i in range(n) if x>>i&1),tuple(lab[i] for i in range(n) if x>>i&1)) for x in masks(lab)]

def allocs(labels,words):
 cands=[word_candidates(labels,w) for w in words]
 if not all(cands):return
 order=sorted(range(len(words)),key=lambda i:len(cands[i]));full=(1<<len(labels))-1
 support=[sum(1<<i for i in w) for w in words];tails=[0]*(len(order)+1)
 for j in range(len(order)-1,-1,-1):tails[j]=tails[j+1]|support[order[j]]
 def rec(j,m,ws):
  if j==len(order):
   assert m==full;yield tuple(ws);return
  need=(full^m)&~tails[j+1]
  for b,w in cands[order[j]]:
   if b&m or need&~b:continue
   yield from rec(j+1,m|b,ws+[w])
 yield from rec(0,0,[])

def embeddings(ee,cc,check=False):
 ec=tuple((a,b,w) for a,b,w in ee if a[0] in cc);es=tuple((a,b) for a,b,w in ec)
 # Global component flux and parity filter, regardless of embedding.
 labs=tuple(x for a,b,w in ec for x in w)
 if not O.coarse(labs):return
 h=0
 for z in labs:h^=HP[z]
 if h:return
 darts={a:(i,0) for i,(a,b,w) in enumerate(ec)}|{b:(i,1) for i,(a,b,w) in enumerate(ec)}
 labels=[];eids=[]
 for a,b,w in ec:eids.append(tuple(range(len(labels),len(labels)+len(w))));labels+=list(w)
 seen=set();rr=rotations(canon_es(es))
 if check:
  brute=[]
  for bits in I.product((0,1),repeat=len(cc)-1):
   rot=sum(b<<v for b,v in zip(bits,cc[1:]))
   fs,_=S.faces(es,rot)
   if len(cc)-len(es)+len(fs)==2:brute.append(rot)
  assert sorted(brute)==list(rr),(cc,es,brute,rr)
 for rot in rr:
  fs,mp=S.faces(es,rot);assert len(cc)-len(es)+len(fs)==2
  words=[]
  for f in fs:
   w=[]
   for x in f:
    i,rev=darts[x];w.extend(eids[i][::-1] if rev else eids[i])
   assert len(w)==len(set(w));words.append(tuple(w))
  key=tuple(sorted(min(w[i:]+w[:i] for i in range(len(w))) if w else () for w in words))
  if key in seen:continue
  seen.add(key)
  yield tuple(labels),tuple(words)


def main(N=56):
 rr=C.arithmetic(N);a=N//14;groups=K.defaultdict(list)
 for row in rr:groups[row[:3]].append(row)
 stats=K.Counter();sur=[];rowhist=K.Counter()
 start=time.time()
 for (p,q,l),rows in groups.items():
  loc=K.Counter();st=time.time()
  for cs,roots,aligned,split,nr in C.all_cycle_multisets(p,q,l,a):
   for bm in C.bmatch_counts(split,max(r[3] for r in rows)):
    f0=sum(C.BP[e][0] for e in bm);nr1=nr
    for e in bm:nr1=C.plus(nr1,C.BP[e][2])
    for row in rows:
     extra=row[3]-f0
     if extra<0 or extra%6:continue
     vals=list(C.feasible_stubs(N,cs,bm,extra,row,nr1,roots))
     if not vals:continue
     loc['patterns']+=1
     if loc["patterns"]%10==0:print("progress",(p,q,l),loc,"elapsed",round(time.time()-st,2),flush=True)
     for ee,n,internal in graph_variants(cs,bm,extra):
      loc['graphs']+=1;cc=O.comps(ee,n);opts=[]
      for c in cc:
       out=[]
       for lab,ws in embeddings(ee,c,check=N==42):
        loc['embeddings']+=1
        for ww in allocs(lab,ws):out.append(ww);loc['allocs']+=1
       opts.append(out)
       if not out:break
      if not all(opts) or len(opts)!=len(cc):continue
      for ww in I.product(*opts):
       loc['sur']+=1;sur.append((row,ee,cc,ww,vals,internal));rowhist[row[:4]]+=1
  stats+=loc;print((p,q,l),loc,'total',stats,'sec',round(time.time()-st,3),flush=True)
 print('FINAL',stats,'hist',rowhist,'elapsed',time.time()-start,'cache',masks.cache_info(),flush=True)
 import pickle
 with open(f'fast_sur_{N}.pkl','wb') as f:pickle.dump(sur,f)
if __name__=='__main__':main(int(sys.argv[1]) if len(sys.argv)>1 else 56)
