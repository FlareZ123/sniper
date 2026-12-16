"""All-order shifted reflection construction. Optional NetworkX for one-winding branch."""
from math import gcd
from collections import Counter

def orders(n,s):
 R=[0]+[v for k in range(2,n,2) for v in (k,n-k)]
 return R,[(x+s)%n for x in R]

EXCEPTIONS = {
 (11,4): [[0],[2],[6,7,3],[10]],
 (17,7): [[1],[0],[14],[5,9,10,6,13]],
 (19,8): [[1],[0],[16,11,6],[5,10,15]],
 (27,12): [[1],[0],[24,19,6],[5,10,14,15,11,18,23]],
 (41,15): [[0],[1],[31,20,11],[10,21,30]],
 (43,16): [[0],[1],[33,22,11],[10,21,32]],
}

def one(n,s):
 h=(n+2*(s+1)-1)//(2*(s+1))
 return h if 2*(s-1)*h<=n else None

def even_fraction(n,s):
 for k in range(1,(n-1)//4+1,2):
  l=((s-1)*k+n-1)//n
  if l*n<=(s+1)*k:
   d=gcd(l,k); return l//d,k//d
 return None

def cover_even(n,s,l,k):
 assert k%2==1 and 4*k<n and gcd(l,k)==1 and (s-1)*k<=l*n<=(s+1)*k
 c=int(l*n<s*k)
 grid=[i*n//k for i in range(k)]
 F={(g+d)%n for g in grid for d in (-1,0,1,2)}
 t=next(t for t in range(n) if (c-2*t)%n not in F)
 A={2*(t+g)%n for g in grid};B={(2*c-x)%n for x in A}
 C={2*(t+1+g)%n for g in grid};D={(2*c-x)%n for x in C}
 assert len(A|B|C|D)==4*k
 return [A,B,C,D,set(range(n))-A-B-C-D]

def good(A,C):
 p=[i for i,x in enumerate(C) if x in A]
 return bool(p) and all((b-a)%2 for a,b in zip(p,p[1:]+[p[0]+len(C)]))

def check(n,s,C):
 assert len(C)==5 and sum(map(len,C))==n and set.union(*C)==set(range(n)),(n,s,C)
 R,B=orders(n,s)
 assert all(good(A,R) and good(A,B) for A in C),(n,s,C)

def cover(n,s):
 if s==0 or s==1:
  C=[{0},{2},{3},{(n-1)%n}]
  return C+[set(range(n))-set.union(*C)],'common'
 f=even_fraction(n,s)
 if f:return cover_even(n,s,*f),'grid'
 h=one(n,s)
 if h==1:
  C=[{0},{1},{s},{s+1}];return C+[set(range(n))-set.union(*C)],'common'
 if h:
  r=(2*(s+1)*h-1-n)//2
  if r<=h:
   W=[0,1]
   for j in range(1,h):
    z=2*(s+1)*j-2*min(j,r)-1;W.extend((z,n-z))
   if r==0:L=[[0],[1],[2],list(range(3,2*h))]
   elif r<h:L=[[0],[2],[1]+list(range(3,2*r+1)),list(range(2*r+1,2*h))]
   else:L=[[0],[2],[2*h-1],[1]+list(range(3,2*h-1))]
   C=[{W[i] for i in A} for A in L];return C+[set(range(n))-set(W)],'direct'
  b=r-h;W={0,1}
  for j in range(1,h):
   z=2*s*j-2*min(j-1,b)-1;W.update((z,n+2*(j<=b)-z))
  R,B=orders(n,s);R=R[-1:]+R[:-1]
  sr={x:1-2*(i%2) for i,x in enumerate(R)};sb={x:1-2*(i%2) for i,x in enumerate(B)}
  assert len(W)==2*h and len({sr[x]*sb[x] for x in W})==1
  return split_four([x for x in R if x in W],[x for x in B if x in W],sr)+[set(range(n))-W],'flow'
 C=[set(A) for A in EXCEPTIONS[n,s]]
 return C+[set(range(n))-set.union(*C)],'exception'

# Integral two-path circulation criterion of Agent6/A102.
def circulation(n,E):
 import networkx as nx
 G=nx.MultiDiGraph();G.add_nodes_from(range(n),demand=0)
 for i,(u,v,lo,hi) in enumerate(E):
  assert 0<=lo<=hi
  G.nodes[u]['demand']+=lo;G.nodes[v]['demand']-=lo
  G.add_edge(u,v,key=i,capacity=hi-lo,weight=0)
 _,F=nx.network_simplex(G)
 return [lo+F[u][v][i] for i,(u,v,lo,hi) in enumerate(E)]

def aggregate(R,B,sg,a,b):
 m=len(R);E=[];ids={}
 for Q in (R,B):
  z=0
  for j,x in enumerate(Q[:-1]):
   z+=sg[x];u,v=(j,j+1) if Q is R else (m+j+1,m+j)
   E.append((u,v,max(0,z),min(a,z+b)))
 E.append((m-1,2*m-1,a,a));pos={x:m+i for i,x in enumerate(B)}
 for i,x in enumerate(R):
  u,v=(pos[x],i) if sg[x]==1 else (i,pos[x]);ids[x]=len(E);E.append((u,v,0,1))
 return E,ids,circulation(2*m,E)

def two_positive(R,B,sg):
 E,ids,F=aggregate(R,B,sg,2,0)
 Q=[(u,v,int(f==2),int(f>0)) for (u,v,_,_),f in zip(E,F)]
 g=circulation(2*len(R),Q);A={x for x in R if g[ids[x]]}
 return [A,set(R)-A]

def split_four(R,B,sg):
 E,ids,F=aggregate(R,B,sg,2,2);A={x for x in R if F[ids[x]]};Z=set(R)-A
 out=[]
 for T,k in [(A,1),(Z,-1)]:
  out+=two_positive([x for x in R if x in T],[x for x in B if x in T],{x:k*sg[x] for x in T})
 return out

if __name__=='__main__':
 import sys
 limit=int(sys.argv[1]) if len(sys.argv)>1 else 501
 count=Counter()
 for n in range(5,limit+1,2):
  for s in range((n-1)//2+1):
   C,branch=cover(n,s);check(n,s,C);count[branch]+=1
 print('all literal covers PASS',dict(count),sum(count.values()))
