"""Exact independent generation of all structural families and direct singleton closure."""
from itertools import product, permutations
from collections import Counter

def cyclic(m): return list(range(m)),lambda a,b:(a+b)%m
def dihedral(m):
 return list(product(range(m),range(2))),lambda a,b:((a[0]+(-1 if a[1] else 1)*b[0])%m,a[1]^b[1])
def quaternion():
 return list(product(range(4),range(2))),lambda a,b:((a[0]+(-1 if a[1] else 1)*b[0]+2*(a[1]&b[1]))%4,a[1]^b[1])
def sym(m):
 return list(permutations(range(m))),lambda a,b:tuple(a[b[i]] for i in range(m))
def direct(A,B):
 ga,ma=A;gb,mb=B
 return list(product(ga,gb)),lambda a,b:(ma(a[0],b[0]),mb(a[1],b[1]))
def semidirect(m,k,r):
 assert pow(r,k,m)==1
 return list(product(range(m),range(k))),lambda a,b:((a[0]+pow(r,a[1],m)*b[0])%m,(a[1]+b[1])%k)
def elems(M):
 while M:
  x=M&-M;M-=x;yield x.bit_length()-1
class Group:
 def __init__(self,A):
  g,mul=A;idx={x:i for i,x in enumerate(g)};self.g=g;self.n=len(g);self.mul=[[idx[mul(a,b)] for b in g]for a in g];self.inv=[r.index(0) for r in self.mul];self.all=(1<<len(g))-1
  assert self.mul[0]==list(range(len(g)))
  self.involutions=[a for a in range(1,self.n) if self.inv[a]==a]
 def trans(self,g,S):return sum(1<<self.mul[g][x] for x in elems(S))
 def inverse(self,S):return sum(1<<self.inv[x] for x in elems(S))
 def equality(self,S):
  W=self.all^S;rows=[self.trans(g,S) for g in range(self.n)]
  while W:
   old=W
   for row in rows:
    x=row&W
    if x and x&(x-1)==0:W^=x
   if W==old:return False
  return True
 def subsets(self,blocks):
  sets=[0]
  for p in blocks:sets +=[x|p for x in sets]
  return sets
 def inverse_closed(self):
  return self.subsets([(1<<a)|(1<<self.inv[a]) for a in range(1,self.n) if a<=self.inv[a]])[1:]
 def subgroup(self,gen):
  X=1;todo=[0]
  while todo:
   x=todo.pop()
   for a in gen:
    y=self.mul[x][a]
    if not X>>y&1:X|=1<<y;todo.append(y)
  return X
 def subgroups(self):
  ss={1};todo=[1]
  while todo:
   H=todo.pop();gen=list(elems(H))
   for a in elems(self.all^H):
    K=self.subgroup(gen+[a])
    if K not in ss:ss.add(K);todo.append(K)
  return ss
 def cosets2(self,h):
  blocks=[];lab=[-1]*self.n
  for x in range(self.n):
   if lab[x]>=0:continue
   y=self.mul[x][h];assert y!=x and lab[y]<0
   lab[x]=lab[y]=len(blocks);blocks.append((x,y))
  return blocks,lab
 def closure(self,F,h,s,plus):
  blocks,lab=self.cosets2(h);q=len(blocks);allQ=(1<<q)-1
  X=[];Y=[]
  for x,y in blocks:
   fx=self.trans(x,F);fy=self.trans(y,F);assert fx==fy
   nx={lab[z] for z in elems(fx)};assert fx.bit_count()==2*len(nx)
   ny={lab[self.mul[x][s]],lab[self.mul[y][s]]};assert len(ny)==2
   X.append(nx);Y.append(ny)
  assert all(u not in X[u] and u not in Y[u] for u in range(q))
  assert all(u in Y[v] for u in range(q) for v in Y[u])
  assert all((X[u].isdisjoint(Y[u]) if plus else Y[u]<=X[u]) for u in range(q))
  arcs=[(u,v,sum(1<<w for w in X[u] if plus or w!=v)) for u in range(q) for v in Y[u]]
  C=next(D for u,v,D in arcs if u==0 and v==lab[s]);trace=[C]
  while True:
   active=[0]*q
   for u,v,D in arcs:
    if D&~C==0:active[v]+=1
   add=0
   for z in range(q):
    if active[z]==2:add|=1<<z
   for u,w,D in arcs:
    R=D&~C
    if (C>>w&1) and R and R&(R-1)==0 and active[R.bit_length()-1]==1:add|=R
   C2=C|add
   if C2==C:return C==allQ,trace
   C=C2;trace.append(C)
 def predict(self):
  pred={};details={};trials=Counter()
  def mark(S,kind):pred.setdefault(S,set()).add(kind)
  # Type A: proper symmetric interval in a cyclic subgroup.
  for t in range(1,self.n):
   h=[0];x=t
   while x:h.append(x);x=self.mul[x][t]
   for r in range((len(h)-2)//2+1):
    B=sum(1<<h[i%len(h)] for i in range(-r,r+1));mark(self.all^B,'A')
  # Type B: subgroup with an involution.
  for L in self.subgroups():
   for s in self.involutions:
    if L>>s&1:mark((self.all^L)|(1<<s),'B')
  # Type C: H-double-coset unions (inverse-paired), exact stabilizer H.
  for h in self.involutions:
   H=1|(1<<h);seen=H;parts=[]
   for g in range(1,self.n):
    if seen>>g&1:continue
    C=0
    for a,b in product([0,h],repeat=2):C|=1<<self.mul[self.mul[a][g]][b]
    C|=self.inverse(C);assert not C&seen;seen|=C;parts.append(C)
   assert seen==self.all
   bad=[s for s in self.involutions if self.mul[s][h]!=self.mul[h][s]]
   for F in self.subsets(parts):
    if any(self.trans(g,F)==F for g in elems(self.all^H)):continue
    for s in bad:
     plus=not bool(F>>s&1);trials['plus' if plus else 'minus']+=1
     ok,trace=self.closure(F,h,s,plus)
     if ok:
      S=F^(1<<s);mark(S,'C+' if plus else 'C-');details.setdefault(S,(h,s,F,trace))
  return pred,details,trials

def test(name,A):
 G=Group(A);pred,details,trials=G.predict();cnt=Counter();examples={};total=0
 for S in G.inverse_closed():
  total+=1;actual=G.equality(S);assert actual==(S in pred),(name,S,actual,pred.get(S))
  if actual:
   assert (G.n-S.bit_count())%2==1
   key=','.join(sorted(pred[S]));cnt[key]+=1;examples.setdefault(key,S)
 print(name,'sets',total,'equality',sum(cnt.values()),'types',dict(cnt),'C_trials',dict(trials),flush=True)
 for kind,S in examples.items():
  if 'A' not in kind and 'B' not in kind:
   h,s,F,trace=details[S];print('  ',kind,'h=',G.g[h],'s=',G.g[s],'S=',[G.g[x] for x in elems(S)],'C sizes',[x.bit_count() for x in trace],flush=True)
 return total,len(pred),sum(trials.values())
if __name__=='__main__':
 groups=[(f'C{n}',cyclic(n))for n in range(2,17)]
 groups += [(f'D{2*m}',dihedral(m))for m in range(3,10)]
 groups += [('Q8',quaternion()),('S4',sym(4)),('S3xC3',direct(sym(3),cyclic(3))),('D8xC3',direct(dihedral(4),cyclic(3))),('D10xC2',direct(dihedral(5),cyclic(2))),('C7:C3',semidirect(7,3,2)),('C5:C4',semidirect(5,4,2)),('C3:C4',semidirect(3,4,2))]
 tot=[0,0,0]
 for name,A in groups:
  tot=[x+y for x,y in zip(tot,test(name,A))]
 print('TOTAL',len(groups),tot,flush=True)
