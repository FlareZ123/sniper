import itertools as I,pickle,os
Q=range(5);E=list(I.combinations(Q,2));eb={e:1<<i for i,e in enumerate(E)}
def graph(cols):return sum(eb[a,b] for a,b in E if cols[a]&cols[b])
def ind(g,s):return all(not(g>>i&1 and s>>a&1 and s>>b&1) for i,(a,b) in enumerate(E))
def build():
 T=[]
 for g in range(1024):
  good=[s for s in range(32) if ind(g,s)]
  opts=[]
  for c in Q:
   elig=31^(1<<c);a=[s for s in good if s&~elig==0]; opts.append([elig^s for s in a if all(s==t or s&t!=s for t in a)])
  T.append(set(map(graph,I.product(*opts))))
 print('transitions',sum(map(len,T)),flush=True)
 K=[sum(1<<h for h in range(1024) if not g&h) for g in range(1024)];U=K.copy()
 for t in range(1,20):
  new=[]
  for g in range(1024):
   x=0
   for h in T[g]:x|=K[h]
   new.append(x)
  print('K',t,sum(x.bit_count() for x in new), 'monotone',all(a&~b==0 for a,b in zip(K,new)),flush=True)
  U=[a|b for a,b in zip(U,new)]
  if K==new:break
  K=new
 else:raise RuntimeError('no closure')
 bad=[]
 for g,h in I.product(range(1024),repeat=2):
  if U[g]>>h&1:continue
  if all(U[g^(1<<i)]>>h&1 for i in range(10) if g>>i&1) and all(U[g]>>(h^(1<<i))&1 for i in range(10) if h>>i&1):bad.append((g,h))
 print('all length minimal bad',len(bad),flush=True);return bad
if __name__=='__main__':
 pickle.dump(build(),open('allbad.pkl','wb'))
