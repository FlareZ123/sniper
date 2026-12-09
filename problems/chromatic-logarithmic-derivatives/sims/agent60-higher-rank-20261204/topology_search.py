from compiled_search import *
import random, math, sys, json, time

def tune(calc,ls,y,rng,steps=400,temp=.04):
 ls=ls[:];cur=calc(ls,y);best=cur;bls=ls[:];by=y
 for i in range(steps):
  oldls=ls[:];oldy=y
  if rng.random()<.30:y=max(.06,min(.9,y+rng.gauss(0,.018)))
  else:
   a,b=rng.sample(range(len(ls)),2)
   if ls[a]<=1:continue
   ls[a]-=1;ls[b]+=1
  v=calc(ls,y);T=temp*(1-i/steps)+.001
  if v>cur or rng.random()<math.exp(max(-500,(v-cur)/T)):cur=v
  else:ls=oldls;y=oldy
  if cur>best:best=cur;bls=ls[:];by=y
 return best,bls,by

def mutate(G,L,rng):
 E=edges(G)
 for _ in range(30):
  a,b=rng.sample(range(len(E)),2);u,v=E[a];w,x=E[b]
  if len({u,v,w,x})<4:continue
  if rng.randrange(2):w,x=x,w
  if w in G[u] or x in G[v]:continue
  H=[set(nb) for nb in G]
  for aa,bb in [(u,v),(w,x)]:H[aa].remove(bb);H[bb].remove(aa)
  for aa,bb in [(u,w),(v,x)]:H[aa].add(bb);H[bb].add(aa)
  seen={0};todo=[0]
  while todo:
   for vv in H[todo.pop()]:
    if vv not in seen:seen.add(vv);todo.append(vv)
  if len(seen)!=len(H):continue
  old=dict(zip(E,L));la,lb=L[a],L[b]
  del old[E[a]];del old[E[b]];old[tuple(sorted((u,w)))]=la;old[tuple(sorted((v,x)))]=lb
  LL=[old[e] for e in edges(H)]
  return H,LL
 return None,None

rng=random.Random(60651204);globalbest=-1e9
for epoch in range(12):
 for m,k in [(6,2),(7,2),(8,3),(9,2),(10,3)]:
  n=2*m;G=gp(m,k) if epoch==0 else random_regular(n,200+epoch)
  calc,E,w,g=compile_graph(G);M=50+len(E)-n
  L=[M//len(E)]*len(E)
  for i in rng.sample(range(len(E)),M%len(E)):L[i]+=1
  cur,L,y=tune(calc,L,.3+.02*(n-12),rng,steps=8000,temp=.5)
  for turn in range(400):
   H,LL=mutate(G,L,rng)
   if H is None:continue
   ww,tt=prep(H)
   if ww>6:continue
   newcalc,EE,ww,gg=compile_graph(H)
   val,LL,yy=tune(newcalc,LL,y,rng,steps=400,temp=.04)
   T=.10*(1-turn/400)+.01
   if val>cur or rng.random()<math.exp(max(-500,(val-cur)/T)):
    G,L,y,cur,calc=H,LL,yy,val,newcalc
   if val>globalbest:
    globalbest=val;data={'order':50,'nbase':n,'epoch':epoch,'turn':turn,'width':ww,'ngate':gg,'curvature':val,'y':yy,'edges':EE,'lengths':LL}
    print('BEST',json.dumps(data),flush=True);(D/'topology-best.json').write_text(json.dumps(data))
    if val>0:(D/'topology-hit.json').write_text(json.dumps(data));raise SystemExit
  print('DONE',n,epoch,'best',globalbest,'current',cur,flush=True)
