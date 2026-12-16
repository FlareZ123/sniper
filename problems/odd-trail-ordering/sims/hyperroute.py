import sys
from functools import lru_cache
import numpy as np
from scipy.optimize import milp, Bounds, LinearConstraint


def cuts(n, edges):
    allv=(1<<n)-1
    return np.array([[int(bool(e&s) and bool(e&(allv^s))) for e in edges] for s in range(1,1<<(n-1))],dtype=np.int16)


def routes(n, counts, pairs=None, maxnodes=100000):
    if pairs is None: pairs=tuple((i,i+1) for i in range(n-1))
    edges=tuple(e for e,c in sorted(counts.items()) for _ in range(c))
    M=len(edges); remain=(1<<M)-1
    incident=[sum(1<<j for j,e in enumerate(edges) if e>>i&1) for i in range(n)]
    allv=(1<<n)-1
    cbits=[sum(1<<j for j,e in enumerate(edges) if e&s and e&(allv^s)) for s in range(1,1<<(n-1))]
    demand_masks=[sum(1<<j for j,(a,b) in enumerate(pairs) if ((s>>a)^(s>>b))&1) for s in range(1,1<<(n-1))]
    nodes=0
    def bits(x):
        while x:
            y=x&-x;yield y.bit_length()-1;x^=y
    def pathgen(s,t,avail,maxdepth):
        def go(v,visited,used,depth):
            if v==t:
                yield used;return
            if not depth:return
            seen=set()
            for j in bits(incident[v]&avail&~used):
                e=edges[j]
                if e in seen:continue
                seen.add(e)
                if e>>t&1:
                    if depth==1:yield used|(1<<j)
                elif depth>1:
                    for w in bits(e&~visited):
                        yield from go(w,visited|(1<<w),used|(1<<j),depth-1)
        yield from go(s,1<<s,0,maxdepth)
    @lru_cache(None)
    def go(avail,pending):
        nonlocal nodes
        nodes+=1
        if nodes>maxnodes:raise TimeoutError
        if not pending:return True
        for cb,dm in zip(cbits,demand_masks):
            if (cb&avail).bit_count()<(dm&pending).bit_count():return False
        def score(i):
            a,b=pairs[i]; return ((incident[a]&incident[b]&avail).bit_count(), min((incident[a]&avail).bit_count(),(incident[b]&avail).bit_count()))
        i=min(bits(pending), key=score); a,b=pairs[i]
        seen=set()
        for d in range(1,n):
            for p in pathgen(a,b,avail,d):
                if p in seen:continue
                seen.add(p)
                if go(avail^p,pending^(1<<i)):return True
        return False
    try: result=go(remain,(1<<len(pairs))-1)
    except TimeoutError:result=None
    return result,nodes


def experiment(n,trials,seed=93):
    rng=np.random.default_rng(seed); k=n-1
    edges=[e for e in range(1,1<<n) if e.bit_count()>=2]; A=cuts(n,edges)
    con=LinearConstraint(A,k,np.inf); b=Bounds(np.zeros(len(edges)),np.full(len(edges),k))
    stats=[]
    for t in range(trials):
        z=rng.uniform(0.1,2.0,len(edges))*np.array([e.bit_count()**rng.uniform(0.0,2.0) for e in edges])
        res=milp(z,integrality=np.ones(len(edges)),bounds=b,constraints=con,options={'time_limit':0.15,'mip_rel_gap':0.1})
        if res.x is None:continue
        x=np.rint(res.x).astype(int)
        assert min(A@x)>=k
        perm=rng.permutation(len(edges));cx=A@x
        for j in perm:
            while x[j]>0 and np.all(cx-A[:,j]>=k):
                x[j]-=1;cx-=A[:,j]
        counts={e:int(c) for e,c in zip(edges,x) if c}
        ok,nodes=routes(n,counts)
        stats.append((ok,nodes,sum(x)))
        if ok is not True:
            print('DIFFICULT',n,t,ok,nodes,counts,flush=True)
            if ok is False:return stats
        if (t+1)%25==0:print(n,t+1,'tested',len(stats),'max_nodes',max(i[1] for i in stats),'max_edges',max(i[2] for i in stats),flush=True)
    return stats


if __name__=='__main__':
    n=int(sys.argv[1]); trials=int(sys.argv[2]) if len(sys.argv)>2 else 100
    stats=experiment(n,trials,int(sys.argv[3]) if len(sys.argv)>3 else 93)
    print('DONE',n,len(stats),sum(i[0] is True for i in stats),flush=True)
