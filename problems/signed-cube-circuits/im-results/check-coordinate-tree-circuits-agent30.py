#!/usr/bin/env python3
from collections import Counter,defaultdict
from itertools import product,combinations
from fractions import Fraction
from pathlib import Path
import importlib.util
spec=importlib.util.spec_from_file_location('two_port',Path(__file__).with_name('check-two-port-clique-circuits-agent30.py'))
mod=importlib.util.module_from_spec(spec);spec.loader.exec_module(mod)
null_ray=mod.null_ray

def partitions(seq):
    if not seq:
        yield ()
        return
    x,*rest=seq
    for p in partitions(rest):
        yield ((x,),)+p
        for i in range(len(p)):
            yield p[:i]+((x,)+p[i],)+p[i+1:]

def tree_partitions(n,edges):
    inc=[[k for k,e in enumerate(edges) if i in e] for i in range(n)]
    for pp in product(*(list(partitions(s)) for s in inc)):
        par=list(range(len(edges)))
        def root(i):
            while par[i]!=i:i=par[i]
            return i
        for p in pp:
            for b in p:
                for k in b[1:]:par[root(k)]=root(b[0])
        groups={}
        for k in range(len(edges)):groups.setdefault(root(k),[]).append(k)
        yield list(groups.values())

def matching_circuits(n,edges,weights):
    eps=[0]*n;eps[0]=1
    while 0 in eps:
        for i,j in edges:
            if eps[i]:eps[j]=-eps[i]
            elif eps[j]:eps[i]=-eps[j]
    seen=set();counts=Counter();w=[x*x for x in weights]
    for gs in tree_partitions(n,edges):
        W=[{} for _ in range(n)]
        for k,g in enumerate(gs):
            for e in g:
                i,j=edges[e];W[i][k]=W[i].get(k,0)+w[j];W[j][k]=W[j].get(k,0)+w[i]
        support=[[i for i in range(n) if k in W[i]] for k in range(len(gs))]
        for mat in product(*support):
            if len(set(mat))!=len(mat):continue
            v={}
            while len(v)<len(gs):
                changed=False
                for k,i in enumerate(mat):
                    if k not in v and all(l in v for l in W[i] if l!=k):
                        v[k]=(eps[i]-sum(W[i][l]*v[l] for l in W[i] if l!=k))/Fraction(W[i][k]);changed=True
                assert changed
            if not all(v.values()) or any(len(set(v[k] for k in row))!=len(row) for row in W):continue
            key=tuple(v[next(k for k,g in enumerate(gs) if e in g)] for e in range(len(edges)))
            if key in seen:continue
            seen.add(key)
            wedge=sum(sum(d*(d-1)//2 for d in Counter(next(k for k,g in enumerate(gs) if e in g) for e,edge in enumerate(edges) if i in edge).values()) for i in range(n))
            pins=sum(sum(W[i][k]*v[k] for k in W[i])==eps[i] for i in range(n))
            counts[wedge+pins]+=1
    return counts

def direct(n,edges,weights):
    E=[0]+[(1<<i)|(1<<j) for i,j in edges];rows={}
    for k,x in enumerate(E):
        for i,w in enumerate(weights):
            z=x^(1<<i);r=rows.setdefault(z,[0]*len(E));r[k]=(-1)**((x&((1<<i)-1)).bit_count())*w
    rs=[r for r in rows.values() if sum(bool(x) for x in r)>1];found=set();out=Counter()
    for ids in combinations(range(len(rs)),len(E)-1):
        v=null_ray([rs[i] for i in ids],len(E))
        if v is None:continue
        miss=tuple(i for i,r in enumerate(rs) if sum(x*y for x,y in zip(v,r))==0)
        if miss not in found:found.add(miss);out[len(miss)]+=1
    return out

def path_dp(m):
    H=[h for h in range(-2*m,2*m+1) if h]
    dp={(h,h==2):Counter({int(h==2):1}) for h in H}
    def plus(dst,src,shift):
        for d,c in src.items():dst[d+shift]+=c
    for i in range(1,m):
        e=(-1)**i;D=defaultdict(Counter)
        for (h,p),poly in dp.items():
            for k in H:
                if h==k:plus(D[k,p or h==e],poly,1+int(h==e))
                elif h+k==2*e:plus(D[k,p],poly,1)
                elif p:plus(D[k,False],poly,0)
        dp=D
    ans=Counter()
    for (h,p),poly in dp.items():
        pin=h==2*(-1)**m
        if p or pin:plus(ans,poly,int(pin))
    return ans

if __name__=='__main__':
    shapes=[[(0,1)],[(0,1),(1,2)],[(0,1),(1,2),(2,3)],[(0,1),(0,2),(0,3)],[(0,1),(1,2),(1,3),(3,4)],[(0,1),(1,2),(2,3),(3,4)],[(0,1),(0,2),(0,3),(0,4)],[(0,1),(1,2),(2,3),(3,4),(4,5)],[(0,1),(1,2),(1,3),(3,4),(3,5)]]
    for es in shapes:
        n=len(es)+1
        for w in [[1]*n,list(range(1,n+1))]:
            P=matching_circuits(n,es,w);Q=direct(n,es,w);assert P==Q,(es,w,P,Q)
            print('tree',es,w,dict(sorted(P.items())),flush=True)
    for m in range(1,11):
        p=path_dp(m)
        if m<=7:assert p==matching_circuits(m+1,[(i,i+1) for i in range(m)],[1]*(m+1)),(m,p)
        print('path',m,sum(p.values()),dict(sorted(p.items())),flush=True)
