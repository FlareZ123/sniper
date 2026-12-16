"""Integer weighted-savings formulas.  No external dependency for formulas."""
from math import comb
from functools import lru_cache

def data(k,t,s):
 m=k-s; R=s+t; I=range(min(t,m)+1)
 d=lambda c:min(2*((k-c+t-1)//t),2*((c+t-1)//t)+1)
 D=d(s); rho=[d(m-i)-D for i in I]; w=[comb(m,i)*comb(R,t-i) for i in I]
 return D,rho,w

def mind(k,t,s,i,j):
 m=k-s
 return min(2*((m-min(i,j)+t-1)//t), 2*((max(0,s-t+i+j)+t-1)//t)+1)

def interval_formula(k,t,s):
 D,rho,w=data(k,t,s); n=len(w)
 # q_i=-1+r/2. Threshold level r=0 includes all; r=1..4 are nested.
 elig=[[i for i in range(n) if 2*rho[i]>=r-2] for r in range(5)]
 pref=[]
 for E in elig:
  W=[0]
  for i in range(n): W.append(W[-1]+(w[i] if i in E else 0))
  pref.append(W)
 @lru_cache(None)
 def okay(r,a,b,l,c,d):
  target=2*D+r+l-4
  # exact doubled distances, avoiding roundoff
  ev=4*((k-s-min(b,d)+t-1)//t)
  od=4*((max(0,s-t+a+c)+t-1)//t)+2
  return min(ev,od)>=target
 def best(choices):
  r=len(choices)
  if r==5:return 0
  a,b=choices[-1]; E=[i for i in elig[r] if a<=i<=b]
  value=0
  for l,c in enumerate(E):
   for d in E[l:]:
    if not okay(r,c,d,r,c,d):continue
    if not all(okay(r,c,d,p,x,y) for p,(x,y) in enumerate(choices)):continue
    value=max(value,pref[r][d+1]-pref[r][c]+best(choices+((c,d),)))
  return value
 W=best(((0,n-1),)); v=sum(w)
 return (2*v-W,v*D)

def actual(k,t,s):
 import networkx as nx
 D,rho,w=data(k,t,s); v=sum(w); G=nx.DiGraph()
 for i,p in enumerate(w):
  G.add_node(('L',i),demand=-p);G.add_node(('R',i),demand=p)
 for i in range(len(w)):
  for j in range(len(w)):
   saving=max(0,D+rho[i]+rho[j]-mind(k,t,s,i,j))
   G.add_edge(('L',i),('R',j),weight=-saving,capacity=v)
 M=-nx.network_simplex(G)[0]
 return -2*sum(a*b for a,b in zip(w,rho))+M,v*D

def edge_closed(k,t):
 D,rho,w=data(k,t,0); h=k-t; L=(t-1)//2; mid=w[t//2] if t%2==0 else 0
 A=sum(w[1:L+1]); B=sum(w[j] for j in range(t//2+1,t+1) if j>=h)
 C=sum(w[j] for j in range(t//2+1,t) if j<h)
 M=3*A+2*mid+B+min(A,C)
 v=sum(w); return 4-2*v+M,v

def boundary_closed(k,s):
 if s==0:return edge_closed(k,k-1)
 D,rho,w=data(k,k-1,s); m=k-s; H=m-1
 M=2*sum(w[i] for i in range((H+1)//2))+(w[H//2] if H%2==0 else 0)
 return 2*w[m]+M,2*sum(w)

if __name__=='__main__':
 import argparse
 ap=argparse.ArgumentParser();ap.add_argument('--max-k',type=int,default=10);a=ap.parse_args()
 n=0
 for k in range(2,a.max_k+1):
  for t in range(1,k+3):
   for s in range(k):
    x,y=interval_formula(k,t,s),actual(k,t,s)
    assert x==y,(k,t,s,x,y)
    if s==0 and t<k:assert x==edge_closed(k,t),(k,t,x,edge_closed(k,t))
    if t==k-1:assert x==boundary_closed(k,s),(k,s,x,boundary_closed(k,s))
    n+=1
 print('Exact interval formula vs integer min-cost flow:',n,'pair orbits')
 print('O_6:',[(s,interval_formula(5,1,s)) for s in range(5)])
