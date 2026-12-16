#!/usr/bin/env python3
'''Finite necessary incidence/actual-label-nerve abstraction for an AM NoBad
pair-viable family with m minima, zero absent, every proper coordinate-zero
face failing pair viability (valid after minimum-dimension reduction or when
all lower counts have been excluded). See accompanying analytic manuscript.
Every variable has an explicit witness interpretation. No sufficiency claim.
'''
import sys,itertools,json
from collections import defaultdict
class CNF:
 def __init__(self):self.n=0;self.cl=[];self.names={};self.T=self.new('true');self.cl.append([self.T])
 def new(self,name=''):
  self.n+=1
  if name:self.names[name]=self.n
  return self.n
 def add(self,*a):
  a=list(dict.fromkeys(a))
  if self.T in a or any(-x in a for x in a):return
  self.cl.append([x for x in a if x!=-self.T])
 def AND(self,a,name=''):
  a=list(dict.fromkeys(x for x in a if x!=self.T))
  if -self.T in a:return -self.T
  if not a:return self.T
  if len(a)==1:return a[0]
  z=self.new(name)
  for x in a:self.add(-z,x)
  self.add(z,*[-x for x in a]);return z
 def OR(self,a,name=''):
  return -self.AND([-x for x in a],name)
 def xor(self,a,b):
  if a==self.T:return -b
  if a==-self.T:return b
  if b==self.T:return -a
  if b==-self.T:return a
  if a==b:return -self.T
  if a==-b:return self.T
  c=self.new();self.add(-a,-b,-c);self.add(a,b,-c);self.add(a,-b,c);self.add(-a,b,c);return c
 def parity(self,a,value,guard=None):
  p=-self.T
  for x in a:p=self.xor(p,x)
  lit=p if value else -p
  self.add(lit) if guard is None else self.add(-guard,lit)
 def write(self,path):
  with open(path,'w')as f:
   print('p cnf',self.n,len(self.cl),file=f)
   for c in self.cl:print(*c,0,file=f)
  with open(path+'.names','w')as f:json.dump(self.names,f)

def subsets(x):
 u=x
 while u:
  yield u;u=(u-1)&x

def build(m,homology='all'):
 c=CNF();ALL=(1<<m)-1;R=range(1,ALL+1);pc=int.bit_count
 X={t:c.new(f'type:{t}')for t in R if pc(t)<=m-2}
 # If exactly two minima omit t, pair viability makes them disjoint;
 # their union excludes t, hence the pair is clean globally. Impossible.
 for t,x in X.items():
  if pc(t)==m-2:c.add(-x)
 # Antichain closure, common-coordinate and two-coordinate cover predicates.
 C={};H={0:c.T};H2={0:c.T}
 for J in R:
  C[J]=c.AND([c.OR([x for t,x in X.items()if t>>k&1 and not t&J])for k in range(m)if not J>>k&1])
  H[J]=c.OR([x for t,x in X.items()if t&J==J])
 for J in R:
  H2[J]=c.OR([c.AND([x,H[J&~t]])for t,x in X.items()if t&J])
 c.add(-H2[ALL])
 for i in range(m):c.add(C[1<<i]);c.add(H[1<<i])
 # Every proper closed subclutter has a <=2-coordinate transversal.
 # This is valid for a dimension-minimal counterexample (restrict coordinates
 # to the union of its minima; proper J closed excludes some used coordinate).
 for J in R:
  if J!=ALL:c.add(-C[J],H2[J])
 # Equivalent necessary covering-triple condition, useful redundant clauses.
 for t,x in X.items():c.add(-x,H2[ALL&~t])
 # Clean disjoint and clean private triple obstructions.
 for J in R:
  if pc(J)==2:c.add(-C[J],H[J])
  if pc(J)==3:c.add(-C[J],*[-C[J^(1<<i)]for i in range(m)if J>>i&1])
 # Relative-face strengthening. Given two or three distinct minima P, fix
 # their common intersection I. Every potential extra minimum in their union
 # must arise from D contained in the union, with D union I not containing
 # any of the chosen minima. Existence of such a D is necessary whenever
 # a third minimum contains I (pair case), or every chosen min has a private
 # coordinate relative to the other two (triple case).
 for P in R:
  if pc(P) not in (2,3):continue
  rows=[i for i in range(m)if P>>i&1]
  extra=[]
  for k in range(m):
   if P>>k&1:continue
   # D=M_k subset union P, and for each i in P a coordinate of M_i
   # omitted by D and outside I. Thus D union I contains no M_i.
   inside=-c.OR([x for t,x in X.items()if t>>k&1 and not t&P])
   nondom=[c.OR([x for t,x in X.items()if t>>i&1 and not t>>k&1 and t&P!=P])for i in rows]
   extra.append(c.AND([inside,*nondom]))
  if len(rows)==2:
   for k in range(m):
    if P>>k&1:continue
    c.add(*[x for t,x in X.items()if t&P==P and not t>>k&1],*extra)
  else:
   private=[c.OR([x for t,x in X.items()if t&P==1<<i])for i in rows]
   c.add(*[-p for p in private],*extra)
 # Optional symmetry break: highest-cardinality present type can be chosen
 # to be the first k rows. At least one type exists by antichainhood.
 for k in range(1,m-1):
  c.add(*[x for t,x in X.items()if pc(t)>k],*[-c.OR([x for t,x in X.items()if pc(t)==k])],X[(1<<k)-1])
 if homology=='incidence':return c
 # W[J,K]: in the closed down-face on union J, some actual support has
 # exactly the contained-minimum set K. Only nonempty K subset J.
 W={(J,K):c.new(f'w:{J}:{K}')for J in R for K in subsets(J)}
 for (J,K),w in W.items():
  c.add(-w,C[J]);c.add(-w,C[K]);c.add(-w,H2[K])
  if pc(K)==1:c.add(-C[J],w)
  if pc(K)==2:c.add(-C[J],-C[K],w) # clean pair union actual
  for L in subsets(ALL^J):
   J2=J|L;c.add(-w,-C[J2],W[J2,K])
 # Clean-pair intersection implication: any witness containing A intersect B
 # contains A or B. For each realized label set K disjoint from the pair,
 # some coordinate of the intersection is outside the union of K.
 for P in R:
  if pc(P)!=2:continue
  for K in subsets(ALL^P):
   c.add(-C[P],-W[ALL,K],*[x for t,x in X.items()if t&P==P and not(t&K)])
 # Meet closure when two actual witnesses share a contained minimum.
 for J in R:
  ss=list(subsets(J))
  for K,L in itertools.combinations(ss,2):
   if K&L and K&L not in (K,L):c.add(-W[J,K],-W[J,L],W[J,K&L])
 # If two label sets coexist and one is proper subset, the smaller must
 # have a common coordinate, by meet closure + no-common invariance.
 for J in R:
  for K in subsets(J):
   if K!=J:c.add(-W[ALL,J],-W[ALL,K],H[K])
 # For each realized closed label set K there is a least actual upper
 # witness x_K (intersection of all upper witnesses, by relative meet).
 # Every downward step from x_K loses at least one minimum; otherwise
 # it is a smaller upper witness. A[K,L] records which nonempty proper
 # retained-label sets occur after one such deletion.
 for K in R:
  if pc(K)<2:continue
  avail={L:c.new()for L in subsets(K)if L!=K}
  for L,a in avail.items():
   c.add(-a,W[ALL,K]);c.add(-a,H[L])
   c.add(-a,*[x for t,x in X.items()if t&K==K^L])
   for J in R:
    if K&J==K:c.add(-a,-W[J,K],W[J,L])
  # For every realized proper subset A of K, the least witness x_A lies
  # below x_K (which is an upper witness of A). Thus it is available in
  # every closed downface containing x_K, even when x_A has extra bits
  # outside union K. A first downward step must retain at least A.
  for A in subsets(K):
   if A!=K:
    c.add(-W[ALL,K],-W[ALL,A],*[a for L,a in avail.items()if L&A==A])
    for J in R:
     if J&K==K:c.add(-W[J,K],-W[ALL,A],W[J,A])
  # Retained-label sets of available downward directions are Helly:
  # a pairwise-intersecting collection with empty total intersection
  # has a minimal subcollection of >=3. All proper deletions are actual
  # by relative meet, but the full deletion is absent (no minimum),
  # yielding a forbidden literal 3-puncture. Equivalent triple test:
  # for every triple of labels, all sets meeting >=2 have common label.
  for P in subsets(K):
   if pc(P)!=3:continue
   common=[c.AND([-a for L,a in avail.items()if pc(L&P)>=2 and not L&r])for r in (1<<i for i in range(m)if K>>i&1)]
   c.add(*common)
 # Actual nerve edges/triangles; homology of every closed down-face is zero.
 for J in R:
  ids=[i for i in range(m)if J>>i&1]
  if len(ids)<2:continue
  # For k=2, all clean pairs already connected.
  E={a:c.OR([W[J,K]for K in subsets(J)if a&K==a])for a in subsets(J)if pc(a)==2}
  T={a:c.OR([W[J,K]for K in subsets(J)if a&K==a])for a in subsets(J)if pc(a)==3}
  # Connectivity via every nontrivial cut (take side containing least row).
  root=1<<ids[0]
  for A in subsets(J):
   if A!=J and A&root:c.add(-C[J],*[e for a,e in E.items()if pc(a&A)==1])
  if len(ids)<3 or homology=='none' or (homology=='global' and J!=ALL):continue
  # For every row i choose an edge chain from root to i. Each edge must
  # exist in the actual nerve. An edge cycle P_i+edge_ij+P_j is the
  # boundary of an existing-triangle chain. Necessary and sufficient H1=0
  # for connected finite nerve, so no additional restriction is introduced.
  paths={i:{a:c.new()for a in E}for i in ids[1:]}
  paths[ids[0]]={a:-c.T for a in E}
  for i in ids[1:]:
   for a,p in paths[i].items():c.add(-p,E[a])
   for j in ids:c.parity([p for a,p in paths[i].items()if a>>j&1],j in (i,ids[0]),C[J])
  for a,e in E.items():
   i,j=[k for k in ids if a>>k&1]
   fill={b:c.new()for b in T}
   for b,f in fill.items():c.add(-f,T[b]);c.add(-f,e)
   for q in E:
    c.parity([paths[i][q],paths[j][q]]+[f for b,f in fill.items()if q&b==q],q==a,e)
 return c

if __name__=='__main__':
 m=int(sys.argv[1]);out=sys.argv[2];h=sys.argv[3]if len(sys.argv)>3 else 'all'
 c=build(m,h);print('variables',c.n,'clauses',len(c.cl),flush=True);c.write(out)
