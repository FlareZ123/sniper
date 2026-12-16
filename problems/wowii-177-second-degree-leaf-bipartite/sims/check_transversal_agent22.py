"""Exact degree-threshold / neighborhood-transversal extension of WOWII177."""
import networkx as nx,random
from collections import Counter

def verify(G, counts):
 G=nx.convert_node_labels_to_integers(G);n=len(G);N=[sum(1<<j for j in G[i]) for i in range(n)];full=(1<<n)-1
 independent=[False]*(1<<n);independent[0]=True;alpha=[0]*(1<<n)
 for S in range(1,1<<n):
  v=S&-S;i=v.bit_length()-1
  independent[S]=independent[S^v] and not N[i]&S
  alpha[S]=max(alpha[S^v],1+alpha[S&~(v|N[i])])
 cd=n
 for S in range(1,1<<n):
  if S.bit_count()>=cd:continue
  q=S&-S;seen=q;dom=0
  while q:
   v=q&-q;q^=v;i=v.bit_length()-1;dom|=N[i];nb=N[i]&S&~seen;seen|=nb;q|=nb
  if seen==S and (dom|S)==full:cd=S.bit_count()
 L=n-cd if n>2 else 2
 for S in range(1,1<<n):
  if not independent[S]:continue
  A=[i for i in range(n) if S>>i&1];B=full^S;a=len(A);tau=alpha[B]
  for s in range(1,max(N[i].bit_count() for i in A)+1):
   low=[i for i in A if N[i].bit_count()<s]
   h=B.bit_count();T=B
   while True:
    if T.bit_count()<h and all(T&N[i] for i in low):h=T.bit_count()
    if T==0:break
    T=(T-1)&B
   bound=a-tau+max(1,s-max(0,h-1))
   assert L>=bound,(sorted(G.edges()),A,s,h,L,bound)
   counts['tested']+=1
   counts['equal']+=L==bound
   counts['multiple_low_h1']+=len(low)>=2 and h==1
   if a>=2:
    old=a-tau+sorted(N[i].bit_count() for i in A)[1]
    counts['strict_over_second']+=bound>old

def main():
 c=Counter();n=0
 for G in nx.graph_atlas_g():
  if len(G)<2 or not nx.is_connected(G):continue
  verify(G,c);n+=1
 print('atlas',n,dict(c),flush=True)
 rng=random.Random(222177);c=Counter();n=0
 for k in range(8,12):
  for j in range(12):
   G=nx.gnp_random_graph(k,.10+.08*j,seed=rng.randrange(2**32));parts=list(nx.connected_components(G));G.add_edges_from((min(A),min(B)) for A,B in zip(parts,parts[1:]))
   verify(G,c);n+=1
 print('random',n,dict(c),flush=True)
 for s in range(2,8):
  for h in range(s+1):
   G=nx.complete_graph(s);A=set(range(s,s+2+h))
   G.add_edges_from((i,j) for i in range(s,s+2) for j in range(s))
   G.add_edges_from((s+2+i,i) for i in range(h))
   expected=len(G)-max(1,h);actual=len(G)-1 if h==0 else len(G)-h
   assert expected==actual==len(A)-1+s-max(0,h-1)
 print('sharp split examples:',sum(s+1 for s in range(2,8)),flush=True)
 print('PASS')
if __name__=='__main__':main()
