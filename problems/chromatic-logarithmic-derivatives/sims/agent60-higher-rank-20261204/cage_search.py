from compiled_search import *
import random,math,time

def lcf(seq,repeats):
 n=len(seq)*repeats;G=[set() for _ in range(n)]
 for i in range(n):
  for j in [(i+1)%n,(i+seq[i%len(seq)])%n]:G[i].add(j);G[j].add(i)
 return G

def cost(G):
 w,t=prep(G)
 def c(t):return 3**len(t[0])+sum(c(s) for s in t[3])
 return w,c(t)

def improve_order(G,rng,reps=200):
 best=cost(G);bestG=G
 for j in range(reps):
  perm=list(range(len(G)));rng.shuffle(perm);H=[set() for _ in G]
  for u,nb in enumerate(G):H[perm[u]]={perm[v] for v in nb}
  co=cost(H)
  if co<best:best=co;bestG=H
 return bestG,best

rng=random.Random(60651204);bests={};total=0
for name,G in [('heawood',lcf([5,-5],7)),('pappus',lcf([5,7,-7,7,-7,-5],3)),('moebiuskantor',gp(8,3)),('desargues',gp(10,3)),('mcgee',lcf([12,7,-7],8)),('tuttecoxeter',lcf([-13,-9,7,-7,9,13],5))]:
 G,c=improve_order(G,rng);print('BUILD',name,c,flush=True)
 if c[0]>8:continue
 calc,E,w,g=compile_graph(G);M=50+len(E)-len(G);print('COMPILED',name,w,g,flush=True)
 best=-1e9
 for epoch in range(8):
  ls=[M//len(E)]*len(E)
  for i in rng.sample(range(len(E)),M%len(E)):ls[i]+=1
  y=.25+len(G)*.01;cur=calc(ls,y)
  steps=6000
  for t in range(steps):
   oldls=ls[:];oldy=y
   if rng.random()<.30:y=max(.06,min(.9,y+rng.gauss(0,.04*(1-t/steps)+.003)))
   else:
    a,b=rng.sample(range(len(E)),2)
    if ls[a]==1:continue
    ls[a]-=1;ls[b]+=1
   val=calc(ls,y);total+=1;T=.3*(1-t/steps)**2+.002
   if val>cur or rng.random()<math.exp(max(-500,(val-cur)/T)):cur=val
   else:ls=oldls;y=oldy
   if cur>best:
    best=cur;data={'name':name,'order':50,'curvature':best,'nbase':len(G),'width':w,'ngate':g,'edges':E,'lengths':ls[:],'y':y,'evaluations':total}
    bests[name]=data;(D/'cage-bests.json').write_text(json.dumps(bests))
    if best>0:print('HIT',json.dumps(data),flush=True);(D/'cage-hit.json').write_text(json.dumps(data));raise SystemExit
  print('EPOCH',name,epoch,'best',best,'evals',total,flush=True)
print('DONE',json.dumps(bests),flush=True)
