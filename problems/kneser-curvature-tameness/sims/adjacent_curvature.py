from math import comb
from functools import lru_cache
import networkx as nx

def weights(k,t):
 return [comb(k,i)*comb(t,i) for i in range(t+1)]
def predicted(k,t):
 w=weights(k,t); h=k-t; L=(t-1)//2; mid=w[t//2] if t%2==0 else 0
 a=sum(w[1:L+1]); b=sum(w[j] for j in range(t//2+1,t+1) if j>=h)
 c=sum(w[j] for j in range(t//2+1,t) if j<h)
 return 3*a+2*mid+b+min(a,c)
def actual(k,t):
 w=weights(k,t); h=k-t; p=sum(w[1:]); G=nx.DiGraph()
 for i in range(1,t+1):
  G.add_node(('L',i),demand=-w[i]);G.add_node(('R',i),demand=w[i])
 for i in range(1,t+1):
  for j in range(1,t+1):
   s=2 if i+j<=t else int(min(i,j)>=h)
   G.add_edge(('L',i),('R',j),weight=-s,capacity=p)
 return -nx.network_simplex(G)[0]
if __name__=='__main__':
 cnt=0
 for k in range(2,61):
  for t in range(1,k):
   a,b=predicted(k,t),actual(k,t)
   assert a==b,(k,t,a,b)
   cnt+=1
 print('all',cnt,'edge formulas match exact min-cost flow')
