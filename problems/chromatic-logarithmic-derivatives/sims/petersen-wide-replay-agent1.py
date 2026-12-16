#!/usr/bin/env python3
"""Independent exact terminal-product replay for the spread-two and min-length-three censuses.
Each kernel edge subset is assigned its cycle rank by union-find, and witnesses are
verified by integer rational-jet evaluation of the untransformed terminal formula.
"""
import ast, collections, itertools, math, re, sys, time
from fractions import Fraction
import numpy as np
import networkx as nx
G=nx.petersen_graph();E=sorted(tuple(sorted(e)) for e in G.edges());p=len(E);h=len(G);b=p-h+1
S=np.arange(1<<p,dtype=np.int32);pop=np.zeros(1<<p,dtype=np.int16)
for i in range(p):pop[1<<i:1<<(i+1)]=pop[:1<<i]+1
rank=np.zeros(1<<p,dtype=np.int32)
for mask in range(1<<p):
 parent=list(range(h));k=h
 def root(a):
  while parent[a]!=a:a=parent[a]
  return a
 for i,(u,v) in enumerate(E):
  if mask>>i&1:
   a,c=root(u),root(v)
   if a!=c:parent[a]=c;k-=1
 rank[mask]=mask.bit_count()-h+k

def mul(a,b):return (a[0]*b[0],a[1]*b[0]+a[0]*b[1],a[2]*b[0]+2*a[1]*b[1]+a[0]*b[2])
def power(a,k):
 r=(1,0,0)
 for i in range(k):r=mul(r,a)
 return r

def bipartite(lengths):
 H=nx.Graph();H.add_nodes_from(G);j=h
 for (u,v),l in zip(E,lengths):
  path=[u]+list(range(j,j+l-1))+[v];j+=l-1;H.add_edges_from(zip(path,path[1:]))
 return nx.is_bipartite(H)

cache={}
def sign(lengths,z):
 y=1/z-1;a,d=y.numerator,y.denominator;M=sum(lengths);A=a+d
 groups=collections.Counter(lengths);L=sorted(groups);rad=[groups[l]+1 for l in L];width=math.prod(rad)
 code=np.zeros(1<<p,dtype=np.int32);stride=1
 for l,r in zip(L,rad):
  mask=sum(1<<i for i,v in enumerate(lengths) if v==l);code+=stride*pop[S&mask];stride*=r
 hist=np.bincount(code+width*rank,minlength=width*(b+1));assert int(hist.sum())==1<<p
 key=(tuple(sorted(groups.items())),a,d)
 if key not in cache:
  # Table indexed by the mixed-radix counts of selected edges by length.
  jets=[];selected=[]
  for code0 in range(width):
   code=code0;v=(1,0,0);s=0
   for l,r in zip(L,rad):
    n=code%r;code//=r;s+=n*l
    u=(A**l-d**l,l*d*A**(l-1),l*(l-1)*d*d*A**(l-2) if l>=2 else 0)
    v=mul(v,power(u,groups[l]-n))
   jets.append(v);selected.append(s)
  vals=[]
  for r in range(b+1):
   q=((-a)**r,-r*d*(-a)**(r-1) if r else 0,r*(r-1)*d*d*(-a)**(r-2) if r>=2 else 0)
   for s,v in zip(selected,jets):
    # The rank r may exceed selected weighted length for impossible histogram cells.
    if s<r:vals.append(None);continue
    vals.append(tuple(x*d**(s-r) for x in mul(q,v)))
  cache[key]=vals
 vals=cache[key];out=[0,0,0]
 for i in np.flatnonzero(hist):
  c=int(hist[i]);v=vals[i];assert v is not None
  for j in range(3):out[j]+=c*v[j]
 f,d1,d2=out;assert f>0
 num=a*a*(f*d2-d1*d1)+(b-1)*d*d*f*f;den=a*a*f*f
 return num,den

def load(path):
 for l in open(path):
  if l.startswith('WITNESS '):
   m=re.search(r' at (\d+/\d+) lengths (\[.*\]) sign (-?\d+)',l);assert m,l
   lengths=tuple(ast.literal_eval(m.group(2)));z=Fraction(m.group(1));assert sum(lengths)==56
   yield lengths,z

def run(paths):
 for path in paths:
  ct=collections.Counter();minv=None;start=time.monotonic()
  for lengths,z in load(path):
   num,den=sign(lengths,z);assert num>0
   ct['witness']+=1;ct['bipartite']+=bipartite(lengths);ct['spread'+str(max(lengths)-min(lengths))]+=1;ct['min'+str(min(lengths))]+=1
   v=Fraction(num,den);minv=v if minv is None else min(minv,v)
   if z!=Fraction(25,32):
    n,d=sign(lengths,Fraction(25,32));ct['not-common']+=n<=0
  print(path,dict(ct),'min curvature approx',float(minv) if minv else None,'seconds',time.monotonic()-start,flush=True)
if __name__=='__main__':run(sys.argv[1:])
