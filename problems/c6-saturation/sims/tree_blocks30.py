from dataclasses import dataclass
from itertools import product,combinations,permutations
from collections import Counter,defaultdict
import networkx as nx
# vertex labels: marks x/y with charge bit; B; F; far leaf f
# block type A (marked group), J (ordinary near connector), F (far connector)
@dataclass(frozen=True)
class Block:
    kind:str
    labels:tuple
    edges:tuple
    cost:int
    far:int
    @property
    def marks(self):return tuple(i for i,v in enumerate(self.labels) if v[0] in 'xy')
    @property
    def size(self):return len(self.labels)

def canonical(labels,edges):
    g=[[] for _ in labels]
    for i,j in edges:g[i].append(j);g[j].append(i)
    def code(v,p):return labels[v]+'('+''.join(sorted(code(w,v) for w in g[v] if w!=p))+')'
    return min(code(i,-1) for i in range(len(g)))

def block(kind,labels,edges,cost,far):
    return Block(kind,tuple(labels),tuple(edges),cost,far)

def group_options(maxk=5,mono=False,eligible=True):
    for a in range(maxk+1):
      for b in range(maxk+1-a):
        if a+b==0 or (mono and a and b):continue
        for p,q in product(range(min(a,1)+1),range(min(b,1)+1)):
          if not eligible and p+q:continue
          yield tuple(['x1']*p+['x0']*(a-p)+['y1']*q+['y0']*(b-q))

def ordinary():
    out={}
    for a in range(2,5):
      for g in nx.nonisomorphic_trees(a):
       for color in 'xy':
        for p in product(range(2),repeat=a):
          r=2*(a-1)-sum(p)
          if not 1<=r<=2:continue
          labels=tuple(color+str(i) for i in p);es=list(g.edges)
          out[canonical(labels,es)]=block('A',labels,es,r,0)
    for j in (1,2):
     for groups in product(list(group_options(4,mono=j==2)),repeat=j):
      if j==2 and len({l[0] for group in groups for l in group})>1:continue
      k=sum(map(len,groups));p=sum(l[1]=='1' for group in groups for l in group)
      if any(len(group)+j-1<2 or (len(group)+j-1==2 and any(l[1]=='1' for l in group)) for group in groups):continue
      r=2*(k-1)-j-p
      if not 1<=r<=2:continue
      ls=['B']*j;es=[(0,1)] if j==2 else []
      for i,group in enumerate(groups):
        for l in group:es.append((i,len(ls)));ls.append(l)
      out[canonical(ls,es)]=block('J',ls,es,r,0)
    return list(out.values())

def arms(leaf=False):
 out=[]
 for b in (1,2):
  for groups in product(list(group_options(5,mono=b==2)),repeat=b):
   if b==2 and len({l[0] for gr in groups for l in gr})>1:continue
   k=sum(map(len,groups));p=sum(l[1]=='1' for gr in groups for l in gr)
   w=2*k-b-p
   if w>(4 if leaf else 3):continue
   # B root loses F edge from core if F is a leaf
   degs=[len(groups[0])+(b-1)+(not leaf)] + ([len(groups[1])+1] if b==2 else [])
   if any(d<2 or d==2 and any(l[1]=='1' for l in gr) for d,gr in zip(degs,groups)):continue
   if leaf and b==2 and degs[1]<3:continue
   colors={l[0] for gr in groups for l in gr}
   out.append((groups,w,colors))
 return out

def farblocks():
 out={};ar=arms();lar=arms(True)
 def build(groupses,far,leaf=False):
    # groupses = list of arm lists, one per F
    ls=['f' if leaf else 'F']*far;es=[(0,1)] if far==2 else [];w=0
    for i,aa in enumerate(groupses):
     for groups,c,colors in aa:
      w+=c;u=len(ls);ls+=['B']*len(groups);es.append((i,u))
      if len(groups)==2:es.append((u,u+1))
      for j,gr in enumerate(groups):
       for l in gr:es.append((u+j,len(ls)));ls.append(l)
    r=w-2-far
    if r>(1 if far==1 else 0):return
    out[canonical(ls,es)]=block('F',ls,es,r,far)
 for a in lar:build([[a]],1,True)
 # both arms attached to same F must be monochromatic opposite
 two=[(a,b) for a,b in product(ar,repeat=2) if len(a[2])==len(b[2])==1 and a[2]!=b[2] and a[1]+b[1]<=4]
 for a,b in two:build([[a,b]],1)
 # two adjacent far core vertices, one or two arms each; total w<=4
 opt=[(a,) for a in ar]+two
 for a,b in product(opt,repeat=2):
  if sum(z[1] for z in a+b)<=4:build([a,b],2)
 return list(out.values())

if __name__=='__main__':
 o=ordinary();f=farblocks();print('ordinary',len(o),Counter((x.kind,x.cost) for x in o));print('arms',len(arms()),len(arms(True)));print('far',len(f),Counter((x.far,x.cost) for x in f));print('min',min(x.cost for x in f))
 for x in f:
  if x.cost<0:print(x)
