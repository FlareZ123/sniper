#!/usr/bin/env python3
import itertools,sys,os
class CNF:
 def __init__(self):self.n=0;self.c=[]
 def new(self):self.n+=1;return self.n
 def add(self,*l):self.c.append(tuple(dict.fromkeys(l)))
 def or_(self,l):
  l=list(l);q=self.new();self.add(-q,*l)
  for x in l:self.add(q,-x)
  return q
 def and_(self,l):
  l=list(l);q=self.new();self.add(q,*(-x for x in l))
  for x in l:self.add(-q,x)
  return q
 def atleast(self,l,k):
  # exact prefix threshold recurrence
  p=[self.new() for _ in range(k+1)];self.add(p[0]);
  for x in p[1:]:self.add(-x)
  for x in l:
   q=[p[0]]
   for j in range(1,k+1):q.append(self.or_([p[j],self.and_([p[j-1],x])]))
   p=q
  return p[k]
 def lexle(self,A,B,strict=False):
  # prefix equal flag; lex order bit 0<1
  p=self.new();self.add(p)
  for x,y in zip(A,B):
   self.add(-p,-x,y);q=self.new();self.add(-p,x,y,q);self.add(-p,-x,-y,q);p=q
  if strict:self.add(-p)
 def write(self,out):
  with open(out,'w') as f:f.write(f'p cnf {self.n} {len(self.c)}\n');f.writelines(' '.join(map(str,c))+' 0\n' for c in self.c)
def gen(m,d,out,mincoords=11):
 c=CNF();X=[[c.new() for j in range(d)] for i in range(m)];rows=range(m);cols=range(d)
 # Exactly three incidences in each row; at least mincoords nonempty columns.
 for r in X:c.add(c.atleast(r,3));c.add(-c.atleast(r,4))
 C=[[X[i][j] for i in rows] for j in cols];active=[c.or_(v) for v in C];c.add(c.atleast(active,mincoords))
 # Simultaneously sort rows and columns. A lex least flattened matrix
 # in its row/column permutation orbit is sorted in both directions.
 for i in range(m-1):c.lexle(X[i],X[i+1],True)
 for j in range(d-1):c.lexle(C[j],C[j+1])
 # No pair of columns covers every row. Each pair of coordinates belongs
 # to at most two minimum triples.
 for p,q in itertools.combinations(cols,2):
  c.add(*(c.and_([-X[i][p],-X[i][q]]) for i in rows))
  c.add(-c.atleast([c.and_([X[i][p],X[i][q]]) for i in rows],3))
 # Every used coordinate lies in a three-transversal. Every link at a used
 # coordinate has a two-transversal, by the rank-two theorem in its face.
 T={}
 for tri in itertools.combinations(cols,3):T[tri]=c.and_([c.or_(X[i][p] for p in tri) for i in rows])
 for p in cols:
  c.add(-active[p],*(v for t,v in T.items() if p in t))
  L=[]
  for q,r in itertools.combinations([j for j in cols if j!=p],2):L.append(c.and_([c.or_([-X[i][p],X[i][q],X[i][r]]) for i in rows]))
  c.add(-active[p],*L)
 # Clean private triple obstruction, and no three pairwise disjoint triples.
 for I in itertools.combinations(rows,3):
  priv=[]
  for i in I:priv.append(c.or_(c.and_([X[i][p],*(-X[j][p] for j in I if j!=i)]) for p in cols))
  U=[c.or_(X[i][p] for i in I) for p in cols]
  others=[c.and_([c.or_([-X[j][p],U[p]]) for p in cols]) for j in rows if j not in I]
  c.add(*(-v for v in priv),*others)
  c.add(*(c.and_([X[i][p],X[j][p]]) for i,j in itertools.combinations(I,2) for p in cols))
 c.write(out);print(m,d,c.n,len(c.c),flush=True)
if __name__=='__main__':
 m=int(sys.argv[1]);d=3*m;gen(m,d,sys.argv[2],int(sys.argv[3]) if len(sys.argv)>3 else 11)
