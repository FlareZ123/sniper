"""Exact phase-pair clique screen for H5 degrees 3,4,5."""
from collections import Counter,defaultdict
from itertools import combinations
import json,concurrent.futures as cf,time
from fast_graph import graph,dec
from prepare import g
from functools import lru_cache

@lru_cache(None)
def typ(w):return w.count('a'),w.count('b')
def bits(z):
    while z:
        t=z&-z;yield t.bit_length()-1;z^=t

def partition(mask,bad,order):
    G=[]
    while mask:
        H=[];m=mask
        for i in order:
            if m>>i&1:H.append(i);m&=bad[i]
            if not m:break
        assert H
        for i in H:mask^=1<<i
        G.append(H)
    return G

def colors(c,bad):
    N=len(c);d=[r.bit_count() for r in bad];w=[sum(c[j] for j in bits(r)) for r in bad];m=(1<<N)-1
    keys=[lambda i:(-d[i],-c[i],i),lambda i:(-c[i],-d[i],i),lambda i:(-w[i],-c[i],i),lambda i:(-c[i]*d[i],-c[i],i),lambda i:i,lambda i:-i]
    for key in keys:
        G=partition(m,bad,sorted(range(N),key=key));U=sum(max(c[i] for i in H) for H in G)
        yield U,G

def job(t):
    root,ids,S,B,orientation=t;base=[dec(i) for i in ids];F=[w for w in base if w!='bb']
    if orientation=='column':F=[w[::-1] for w in F]
    V,bad=graph(F,S);out=dict(root=root,degree=S,orientation=orientation,budget=B)
    if V is None:return dict(out,status='PHASE_CONFLICT')
    c=[g(5-typ(w)[0],S-typ(w)[1]) for w in V];out['pool']=len(V)
    if sum(c)<=B:return dict(out,status='DIRECT',bound=sum(c))
    U=min(u for u,G in colors(c,bad))
    if U<=B:return dict(out,status='COLOR',bound=U)
    return dict(out,status='RESIDUAL',bound=U)

def jobs():
    J=json.load(open('prepare.json'));out=[]
    for root,(ids,B,D) in enumerate(J):
        base=[dec(i) for i in ids];sym=set(base)==set(w[::-1] for w in base)
        for s in (3,4,5):
            if str(s) in D:continue
            for orient in ('row',) if sym else ('row','column'):out.append((root,ids,s,B[str(s)],orient))
    return out
if __name__=='__main__':
    J=jobs();print('jobs',len(J),flush=True);cnt=Counter();t=time.monotonic()
    with cf.ProcessPoolExecutor(max_workers=4) as ex,open('screen.jsonl','w',buffering=1) as f:
        for i,r in enumerate(ex.map(job,J,chunksize=20)):
            cnt[r['degree'],r['status']]+=1;f.write(json.dumps(r)+'\n')
            if (i+1)%1000==0:print(i+1,dict(cnt),round(time.monotonic()-t,1),flush=True)
    print('done',dict(cnt),round(time.monotonic()-t,1),flush=True)
