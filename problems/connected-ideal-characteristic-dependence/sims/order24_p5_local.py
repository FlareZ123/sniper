import json,networkx as nx,collections as C,itertools as I
J=json.load(open('/tmp/order24_bad.json')); A=json.load(open('/tmp/order24_p5_exact.json'))
def rank(B,p=5):
 if not B:return 0
 B=[list(map(lambda x:x%p,row)) for row in B];r=0
 for j in range(len(B[0])):
  k=next((k for k in range(r,len(B)) if B[k][j]),None)
  if k is None:continue
  B[r],B[k]=B[k],B[r];B[r]=[(v*pow(B[r][j],-1,p))%p for v in B[r]]
  for i in range(r+1,len(B)):B[i]=[(v-B[i][j]*w)%p for v,w in zip(B[i],B[r])]
  r+=1
 return r
def nb_cycles(E,B,maxl=6):
 G=nx.Graph(E); rr=rank(B); out=[]
 for cy in nx.simple_cycles(G,length_bound=maxl):
  x=[0]*len(E)
  for u,v in zip(cy,cy[1:]+cy[:1]): x[E.index(tuple(sorted((u,v))))]=1 if u<v else -1
  if rank(B+[x])>rr:out.append(cy)
 return out
D={(0,0):5,(2,0):7,(4,0):8,(6,0):9,(0,1):9,(2,1):9,(4,1):10,(0,2):9,(2,2):10,(0,3):10}
def pen(d):return (d-6)*(d-7)//2
out=[];reasons=C.Counter()
for a in A:
 r=J[a['i']]; E=[tuple(e) for e in r['edges']]; G=nx.Graph(E); Q=nx.Graph(r['E']); F=nx.Graph(r['F']); q={v:(Q.degree(v) if v in Q else 0,F.degree(v) if v in F else 0) for v in G}; p0=sum(pen(D[q[v]]) for v in G); bud=90-7*r['S']-13*r['T']; B=a['fixed']+a['cols']; cy=nb_cycles(E,B,5); eliminated=[]
 for v in G:
  if q[v]!=(2,1) or p0+pen(10)-pen(9)<=bud:continue
  x,y=Q.neighbors(v)
  for c in cy:
   if len(c)!=5 or v not in c:continue
   j=c.index(v)
   if set([c[j-1],c[(j+1)%5]])=={x,y}:eliminated.append((v,c))
 if eliminated:
  reasons[(r['S'],r['T'])]+=1;print('eliminate',a['i'],a['j'], 'unsat',any(a['spare']),eliminated)
 else:out.append(a)
print('count',len(out),reasons,'unsat',sum(any(a['spare']) for a in out));json.dump(out,open('/tmp/p5_local_survivors.json','w'))
