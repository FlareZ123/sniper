"""Literal weighted deletion enumeration on the cubic ladder skeleton.
Each path can lose at most one edge. Connectivity after such deletions
is exactly connectivity of the retained skeleton. No duality is used.
"""
from math import prod

def count(a,b,d,c):
 r=len(a); assert len(b)==r and len(d)==r-1
 # 0,1 are end vertices; 2..r and r+1..2r-1 are rail interiors.
 A=[0]+list(range(2,r+1))+[1]
 B=[0]+list(range(r+1,2*r))+[1]
 edges=[(A[i],A[i+1],a[i]) for i in range(r)] + [(B[i],B[i+1],b[i]) for i in range(r)] + [(A[i],B[i],d[i-1]) for i in range(1,r)] + [(0,1,c)]
 m=len(edges); assert m==3*r and len({tuple(sorted((u,v))) for u,v,w in edges})==m
 P=[[0]*(r+2) for _ in range(2)]
 for mask in range(1<<m):
  k=mask.bit_count()
  if k>r+1:continue
  parent=list(range(2*r));components=2*r;weight=1
  def find(v):
   while parent[v]!=v:v=parent[v]
   return v
  for j,(u,v,w) in enumerate(edges):
   if mask>>j&1:weight*=w
   else:
    x,y=find(u),find(v)
    if x!=y:parent[x]=y;components-=1
  if components==1:P[mask>>(m-1)][k]+=weight
 return P

if __name__=='__main__':
 a=[3,1,3,1,1,5];b=[2,1,1,3,1,2];d=[1]*5;c=1
 A,B=count(a,b,d,c)
 assert A==[1,29,385,3087,16335,57233,122391,122500]
 assert B==[0,1,29,361,2489,10079,22831,22783]
 n=sum(a)+sum(b)+sum(d)+c-len(a)
 assert n==24
 print('vertices',n,'edges',n+len(a),'A',A,'B',B)
 print('largest rank',max(x+y for x,y in zip(A,B)),'mixed antichain',A[7]+B[6])
 assert A[7]+B[6]>max(x+y for x,y in zip(A,B))
