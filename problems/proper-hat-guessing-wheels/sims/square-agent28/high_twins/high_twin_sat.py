#!/usr/bin/env python3
"""Fixed-resolution, high-row-twin q25 negative-Lehman relaxation.
Run: python high_twin_sat.py <t> <shape-index> <output.cnf> [second]
Shapes and domains from shapes.py/local_shapes.py. 'second' imposes a second
resolution sharing an actual class, with a genuine new reduced type class.
All constraints are necessary; UNSAT excludes the indicated local shape.
"""
from itertools import combinations
from shapes import shapes
from local_shapes import init
from twohole import bits
import sys
N=25

def neg(a):
 return not a if isinstance(a,bool) else -a
class CNF:
 def __init__(self):self.n=0;self.cl=[]
 def var(self):self.n+=1;return self.n
 def add(self,*xs):
  if any(x is True for x in xs):return
  c=tuple(dict.fromkeys(x for x in xs if x is not False))
  if any(-x in c for x in c):return
  self.cl.append(c)
 def conj(self,a,b):
  if a is False or b is False:return False
  if a is True:return b
  if b is True:return a
  if a==b:return a
  if a==-b:return False
  z=self.var();self.add(-z,a);self.add(-z,b);self.add(-a,-b,z);return z
 def atmost1(self,xs):
  xs=list(xs)
  if any(x is True for x in xs):
   if sum(x is True for x in xs)>1:self.add();return
   for x in xs:
    if x is not True:self.add(neg(x))
   return
  xs=[x for x in xs if x is not False]
  # Sinz sequential at-most-one, exact semantics not needed for auxiliary.
  if len(xs)<=5:
   for a,b in combinations(xs,2):self.add(-a,-b)
  elif xs:
   p=xs[0]
   for a in xs[1:-1]:
    z=self.var();self.add(-p,z);self.add(-a,z);self.add(-p,-a);p=z
   self.add(-p,-xs[-1])
 def exact(self,xs,k):
  xs=list(xs);k-=sum(x is True for x in xs);xs=[x for x in xs if not isinstance(x,bool)]
  if k<0 or k>len(xs):self.add();return
  if k==0:
   for x in xs:self.add(-x)
   return
  if k==len(xs):
   for x in xs:self.add(x)
   return
  if k==1:self.add(*xs);self.atmost1(xs);return
  if len(xs)-k==1:self.exact([-x for x in xs],1);return
  dp=[True]+[False]*(k+1)
  for i,x in enumerate(xs,1):
   nd=[True]
   for j in range(1,k+2):
    if j>i:nd.append(False);continue
    a,b=dp[j],dp[j-1];z=self.var()
    self.add(neg(a),z);self.add(-x,neg(b),z)
    self.add(-z,a,x);self.add(-z,a,b);nd.append(z)
   dp=nd
  self.add(dp[k]);self.add(neg(dp[k+1]))
 def dump(self,path):
  with open(path,'w') as f:
   f.write(f'p cnf {self.n} {len(self.cl)}\n')
   for c in self.cl:f.write(' '.join(map(str,c))+' 0\n')

def gen(t,i,second=True,dual=True,direct=True):
 shape=shapes(t)[i]
 ed,blocks,cls,masks,dom=init(shape)
 types=[(2*e,2*e+1) for e in range(t)]+[(j,) for j in range(2*t,N)]
 typ=[j//2 if j<2*t else j-t for j in range(N)]
 nty=N-t
 s=CNF()
 if not all(dom):s.add();return s,(),(),(),(),(),shape
 # Exact V column domains using per-type bit variables and one-hot mask selectors.
 # Only necessary fixed-resolution and twin-endpoint constraints used to prune domains.
 v=[]
 for e,ty in enumerate(types):
  row=[]
  for h in range(N):
   vals={bool(m>>ty[0]&1) for m in dom[h]}
   row.append(vals.pop() if len(vals)==1 else s.var())
  v.append(row)
 for h in range(N):
  choices=[s.var() for m in dom[h]]
  s.exact(choices,1)
  for p,m in zip(choices,dom[h]):
   for e,ty in enumerate(types):s.add(-p,v[e][h] if m>>ty[0]&1 else neg(v[e][h]))
 for e,ty in enumerate(types):s.exact(v[e],5)
 # K row twin common part, with diagonals and paired zeros fixed.
 q=[]
 for e,ty in enumerate(types):
  row=[]
  for h in range(N):row.append(False if len(ty)==2 and h in ty else s.var())
  q.append(row);s.exact(row,5 if len(ty)==2 else 6)
 def V(i,j):return v[typ[i]][j]
 def A(i,j):return False if i==j else V(i,j)
 def K(i,j):return True if i==j and i<2*t else q[typ[i]][j]
 for h in range(N):
  # For the fixed resolution, one K row label per class, with an extra in the hole's class.
  for a,bl in enumerate(blocks):s.exact([K(j,h) for j in bl],1+int(cls[h]==a))
 for e in range(t):
  x,y=2*e,2*e+1
  for f in range(nty):
   if f!=e:s.add(neg(v[f][x]),neg(v[f][y]))
  for j in range(N):s.add(neg(K(j,x)),neg(K(j,y)))
 # AK <= J-I via pair overlap switches; column regularity forces equality.
 for h in range(N):
  for j in range(N):s.add(neg(A(h,j)),neg(K(j,h)))
 for j,k in combinations(range(N),2):
  o=s.var()
  for h in range(N):
   s.add(neg(A(h,j)),neg(A(h,k)),o)
   s.add(neg(K(j,h)),neg(K(k,h)),-o)
 if direct:
  # Additional compressed exact AK equations: cancel the twin partner's own unit.
  for e,ty in enumerate(types):
   for h in range(N):
    if len(ty)==2:
     xs=[q[e][h]]+[s.conj(v[e][j],K(j,h)) for j in range(N) if j not in ty]
     s.exact(xs,int(h not in ty))
    else:
     i=ty[0];s.exact([s.conj(A(i,j),K(j,h)) for j in range(N)],int(i!=h))
 if dual:
  # KA <= J-I, valid from AK exact and invertibility. It strengthens propagation.
  for h in range(N):
   for j in range(N):s.add(neg(K(h,j)),neg(A(j,h)))
  for j,k in combinations(range(N),2):
   o=s.var()
   for h in range(N):
    s.add(neg(K(h,j)),neg(K(h,k)),o)
    s.add(neg(A(j,h)),neg(A(k,h)),-o)
 z=[]
 if second:
  # One shared class (Q_0), one genuinely new class (Q_1). Q is a full resolution.
  share=[s.var() for _ in range(5)];s.exact(share,1)
  z=[[share[cls[j]] for j in range(N)]]+[[s.var() for j in range(N)] for _ in range(4)]
  for j in range(N):s.exact([z[a][j] for a in range(5)],1)
  for a in range(1,5):
   s.exact(z[a],5)
   for h in range(N):
    s.exact([s.conj(z[a][j],V(j,h)) for j in range(N)],1)
    # K identity sum_{j in Q_a} K_jh=1+[h in Q_a].
    s.exact([s.conj(z[a][j],K(j,h)) for j in range(N)]+[neg(z[a][h])],2)
   for e in range(t):s.add(-z[a][2*e],-z[a][2*e+1])
  for bl in blocks:
   ts={typ[j] for j in bl}
   s.add(*(z[1][j] for j in range(N) if typ[j] not in ts))
 return s,v,q,z,types,blocks,shape

def read_model(path):return {int(x) for l in open(path) if l.startswith('v ') for x in l.split()[1:] if int(x)>0}
def verify(t,i,out,second=True,dual=True,direct=True):
 s,v,q,z,types,blocks,shape=gen(t,i,second,dual,direct);truth=read_model(out)
 def val(x):return int(x if isinstance(x,bool) else x in truth)
 typ=[j//2 if j<2*t else j-t for j in range(N)]
 V=[[val(v[typ[i]][j]) for j in range(N)]for i in range(N)]
 A=[[V[i][j]-int(i==j) for j in range(N)]for i in range(N)]
 K=[[1 if i==j and i<2*t else val(q[typ[i]][j]) for j in range(N)]for i in range(N)]
 for M,d in [(V,5),(A,4),(K,6)]:
  assert all(set(r)<={0,1} and sum(r)==d for r in M)
  assert all(sum(M[i][j] for i in range(N))==d for j in range(N))
 for i in range(N):
  for j in range(N):
   assert sum(A[i][k]*K[k][j] for k in range(N))==int(i!=j)
   assert sum(K[i][k]*A[k][j] for k in range(N))==int(i!=j)
 for bl in blocks:assert all(sum(V[j][h] for j in bl)==1 for h in range(N))
 if second:
  qbl=[[j for j in range(N) if val(row[j])] for row in z]
  assert sorted(j for bl in qbl for j in bl)==list(range(N))
  assert all(len(bl)==5 and all(sum(V[j][h] for j in bl)==1 for h in range(N)) for bl in qbl)
  assert qbl[0] in blocks
  assert {typ[j] for j in qbl[1]} not in [{typ[j] for j in bl} for bl in blocks]
  print('Q',qbl)
 print('verified relaxed V,K; P',blocks)
 for M in (V,K):print(' '.join(str(sum(x<<j for j,x in enumerate(row)))for row in M))

if __name__=='__main__':
 t,i,path=int(sys.argv[1]),int(sys.argv[2]),sys.argv[3]
 second='second' in sys.argv;dual='nodual' not in sys.argv;direct='nodirect' not in sys.argv
 if 'check' in sys.argv:verify(t,i,path,second,dual,direct)
 else:
  s,*_=gen(t,i,second,dual,direct);s.dump(path);print(t,i,s.n,len(s.cl))
