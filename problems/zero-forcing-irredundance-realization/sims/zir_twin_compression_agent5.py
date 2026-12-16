#!/usr/bin/env python3
"""Exact small-graph checks for twin compression."""
import itertools
import networkx as nx

def closure_table(N):
 n=len(N); C=[0]*(1<<n)
 for s in range((1<<n)-1,-1,-1):
  C[s]=s;b=s
  while b:
   bit=b&-b;b-=bit;w=N[bit.bit_length()-1]&~s
   if w and not w&(w-1):C[s]=C[s|w];break
 return C

def census(G,h):
 N=[sum(1<<j for j in G[i]) for i in range(len(G))];C=closure_table(N);n=len(G);full=(1<<n)-1;t=n-h;T=full^((1<<h)-1)
 irr=[False]*(full+1);zf=[];zmax=0;zlow=n;K=[-100]*4
 for s in range(full+1):
  b=s
  while b:
   x=b&-b;b-=x
   if C[s^x]&x:break
  else:
   irr[s]=True;zmax=max(zmax,s.bit_count());k=(s&T).bit_count();i=0 if k==0 else 1 if k<t-1 else 2 if k==t-1 else 3
   K[i]=max(K[i],(s&~T).bit_count())
   if C[s]==full:zf.append(s.bit_count())
 for s in range(full+1):
  if not irr[s]:continue
  k=s.bit_count()
  if k>=zlow:continue
  b=full^s
  while b:
   x=b&-b;b-=x
   if irr[s|x]:break
  else:zlow=k
 return min(zf),max(zf),zmax,zlow,K

def twins(H,A,t,clique):
 G=H.copy();h=len(H);G.add_nodes_from(range(h,h+t));G.add_edges_from((x,a) for x in range(h,h+t) for a in A)
 if clique:G.add_edges_from(itertools.combinations(range(h,h+t),2))
 return G

def test_twins():
 count=0;paired=0;wf=0
 for H in nx.graph_atlas_g():
  h=len(H)
  if not 1<=h<=5:continue
  H=nx.convert_node_labels_to_integers(H)
  for mask in range(1,1<<h):
   A=[i for i in range(h) if mask>>i&1]
   for clique in (False,True):
    g2=twins(H,A,2,clique)
    if not nx.is_connected(g2):continue
    vals=[census(twins(H,A,t,clique),h) for t in (2,3,4,5)]
    for t,(z,u,m,l,K) in zip((2,3,4,5),vals):
     assert z==vals[0][0]+t-2 and u==vals[0][1]+t-2
     assert m==max(K[0],t-2+K[1],t-1+K[2],t+K[3])
     if t>=3:
      assert K==vals[1][4]
      assert (l==1)==(vals[1][3]==1) and (l==2)==(vals[1][3]==2)
      assert m-z<=vals[1][2]-vals[1][0]
     if t>=3 and l==2 and z==u and z>=3:paired+=1
     if z==u:wf+=1
     count+=1
 print('twin exact cases',count,'well-forced',wf,'well-forced zir=2<Z',paired,'PASS')

if __name__=='__main__':test_twins()
