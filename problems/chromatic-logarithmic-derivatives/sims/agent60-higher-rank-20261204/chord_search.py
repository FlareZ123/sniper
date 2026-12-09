from compiled_search import *
from scipy.optimize import minimize_scalar
import json,sys,time,itertools

def expand(data):
 E=data['edges'];ls=data['lengths'];n=max(max(e) for e in E)+1;G=[set() for _ in range(n)]
 for (u,v),ell in zip(E,ls):
  prev=u
  for _ in range(ell-1):
   nxt=len(G);G.append(set());G[prev].add(nxt);G[nxt].add(prev);prev=nxt
  G[prev].add(v);G[v].add(prev)
 return G

def graphdata(G,cc,y,val,**kw):return dict({'order':len(G),'curvature':val,'y':y,'edges':edges(G),'lengths':[1]*len(edges(G))},**kw)

rng=random.Random(60651204);data=json.load(open(D/'topology-best.json'));G=expand(data);n=len(G);print('START',n,len(edges(G)),flush=True)
calc,E,w,g=compile_graph(G);y0=data['y'];val0=calc([1]*len(E),y0);print('BASE',val0,flush=True)
best=(-1e9,None);count=0
for u,v in itertools.combinations(range(n),2):
 if v in G[u]:continue
 H=[set(nb) for nb in G];H[u].add(v);H[v].add(u);ww,_=prep(H)
 if ww>7:continue
 cc,EE,ww,gg=compile_graph(H);ls=[1]*len(EE)
 # Optimize on the same broad peak, checking endpoints too.
 vals=[(cc(ls,y),y) for y in [y0,.25,.35,.4,.45,.5]];val,yy=max(vals)
 if val>-.25:
  rr=minimize_scalar(lambda yy:-cc(ls,yy),bounds=(max(.08,yy-.07),min(1.0,yy+.07)),method='bounded',options={'xatol':1e-8});val,yy=-rr.fun,rr.x
 count+=1
 if val>best[0]:
  dd=graphdata(H,cc,yy,val,chord=[u,v],width=ww,gates=gg,count=count);best=(val,dd);(D/'chord-best.json').write_text(json.dumps(dd));print('BEST',json.dumps({k:dd[k] for k in ['curvature','y','chord','width','gates','count']}),flush=True)
  if val>0:(D/'chord-hit.json').write_text(json.dumps(dd));raise SystemExit
 if count%100==0:print('DONE',count,'best',best[0],flush=True)
print('FINISHED',count,'best',best[0],flush=True)
