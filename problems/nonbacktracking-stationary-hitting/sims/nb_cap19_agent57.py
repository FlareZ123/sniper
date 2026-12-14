"""Exact order-19 genuine D=8 cap certificate.

Every graph is reconstructed from a 9/10 shore cut of size 2,4,6.
Missing-edge graphs are generated as multisets of connected component shapes.
Connected shapes are obtained from all unlabeled trees by adding edges, with
literal degree/color preserving canonical relabeling. NumPy proposes inverses
only; integer residuals certify each accepted score.
"""
from __future__ import annotations
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, permutations, product
from pathlib import Path
import argparse, json, time
import numpy as np

C=F(1156379,17539800); M=F(-4172173,26309700); Q=1<<30
def target(n,k):return (n-1)*(F(1,8)+C)+(k//2)*M
def proved_bound(k):return F(1255,403) if k==4 else target(19,k)
A_TYPES={2:[[(0,1)]],4:[[(0,1),(2,3)],[(0,1),(1,2)]],
         6:[[(0,1),(2,3),(4,5)],[(0,1),(1,2),(3,4)],[(0,1),(1,2),(2,3)],
            [(0,1),(0,2),(0,3)],[(0,1),(1,2),(0,2)]]}

def graph_check(n,k,a,E):
    assert len(set(E))==len(E) and all(0<=u<v<n for u,v in E)
    L=np.zeros((n,n),dtype=np.int64)
    for u,v in E:L[u,u]+=1;L[v,v]+=1;L[u,v]-=1;L[v,u]-=1
    assert all(int(L[i,i])==(k if i==a else 8) for i in range(n))
    return L

def j0_upper(n,k,a,E,L=None):
    if L is None:L=graph_check(n,k,a,E)
    ids=[i for i in range(n) if i!=a];G=L[np.ix_(ids,ids)]
    proposal=Q*np.linalg.inv(G.astype(float))
    assert np.isfinite(proposal).all()
    A=np.rint(proposal).astype(np.int64)
    # These entrywise comparisons precede all integral products and avoid
    # the signed-minimum abs-overflow trap in a validator.
    assert np.all(A>=-n*Q) and np.all(A<=n*Q)
    assert int(np.max(np.sum(np.abs(G),axis=1)))<=16
    R=G@A-Q*np.eye(n-1,dtype=np.int64)
    err=(n-1)**2*int(np.max(np.abs(R)))
    P=np.zeros((n,n),dtype=np.int64);P[np.ix_(ids,ids)]=A
    score=0
    for u,v in E:
        score+=(abs(int(P[u,u])-int(P[v,u]))+2*err)**2
        score+=(abs(int(P[v,v])-int(P[u,v]))+2*err)**2
    return F(score,Q*Q)

def paired_minimal_root2_caps(E):
    """Recognize the unique k=4 equality type without an isomorphism oracle."""
    A=[set() for _ in range(19)]
    for u,v in E:A[u].add(v);A[v].add(u)
    if len(A[0])!=4:return False
    remaining=set(range(1,19));parts=[]
    while remaining:
        first=min(remaining);remaining.remove(first);S={first};todo=[first]
        while todo:
            u=todo.pop()
            for v in A[u]&remaining:remaining.remove(v);S.add(v);todo.append(v)
        parts.append(S)
    if sorted(map(len,parts))!=[9,9]:return False
    for S in parts:
        missing=[(u,v) for u,v in combinations(sorted(S),2) if v not in A[u]]
        if len(missing)!=1 or A[0]&S!=set(missing[0]):return False
    return True

def canonical(n,edges,colors=None):
    E=set(tuple(sorted(e)) for e in edges);ds=[0]*n
    for u,v in E:ds[u]+=1;ds[v]+=1
    cs=(0,)*n if colors is None else tuple(colors)
    groups={}
    for i in range(n):groups.setdefault((cs[i],ds[i]),[]).append(i)
    keys=sorted(groups);blocks=[groups[x] for x in keys]
    best=None
    for pp in product(*(permutations(b) for b in blocks)):
        order=tuple(v for block in pp for v in block);idx={v:i for i,v in enumerate(order)}
        es=tuple(sorted(tuple(sorted((idx[u],idx[v]))) for u,v in E))
        if best is None or es<best:best=es
    cc=tuple(x[0] for x in keys for _ in groups[x])
    return cc,best

@lru_cache(None)
def uncolored_shapes():
    """All connected simple graph shapes with <=7 edges and <=8 vertices."""
    trees={1:{()}}
    for n in range(2,9):
        ts=set()
        for E in trees[n-1]:
            for v in range(n-1):ts.add(canonical(n,E+((v,n-1),))[1])
        trees[n]=ts
    ans=[]
    for n in range(2,9):
        cur=trees[n]
        for e in range(n-1,min(7,n*(n-1)//2)+1):
            ans.extend((n,E) for E in sorted(cur))
            nxt=set()
            if e<min(7,n*(n-1)//2):
                for E in cur:
                    for uv in combinations(range(n),2):
                        if uv not in E:nxt.add(canonical(n,E+(uv,))[1])
            cur=nxt
    return tuple(ans)

@lru_cache(None)
def colored_shapes(maxedges):
    seen=set()
    for n,E in uncolored_shapes():
        if len(E)>maxedges:continue
        for mask in range(1<<n):
            cs=tuple((mask>>i)&1 for i in range(n))
            seen.add(canonical(n,E,cs))
    # color 0 is root-missing, color 1 root-adjacent.
    return tuple(sorted(seen,key=lambda x:(len(x[1]),len(x[0]),x)))

@lru_cache(None)
def component_multisets(edges,n0,n1,allow_isolated0=True,allow_isolated1=False):
    shapes=colored_shapes(edges)
    ss=[(cs,E,cs.count(0),cs.count(1)) for cs,E in shapes
        if cs.count(0)<=n0 and cs.count(1)<=n1]
    out=[]
    def go(start,e,r,b,parts):
        if e==0:
            if (r==0 or allow_isolated0) and (b==0 or allow_isolated1):
                cs=[];es=[]
                for pc,pe,_,_ in parts:
                    off=len(cs);cs.extend(pc);es.extend((u+off,v+off) for u,v in pe)
                cs.extend([0]*r+[1]*b)
                # All zero vertices first; this sends the missing-root star
                # to a fixed representative while keeping the component edges.
                order=sorted(range(len(cs)),key=lambda i:(cs[i],i));idx={v:i for i,v in enumerate(order)}
                out.append(tuple(sorted(tuple(sorted((idx[u],idx[v]))) for u,v in es)))
            return
        for j in range(start,len(ss)):
            c,E,a0,a1=ss[j]
            if len(E)>e:break
            if a0<=r and a1<=b:go(j,e-len(E),r-a0,b-a1,parts+[ss[j]])
    go(0,edges,n0,n1,[])
    # Different canonical components are disjoint; no full-graph isomorphism
    # deduction is used. Duplicates are harmless, exact edge tuples are removed.
    return tuple(sorted(set(out)))

@lru_cache(None)
def uncolored_multisets(edges,vertices):
    ss=[(n,E) for n,E in uncolored_shapes() if len(E)<=edges and n<=vertices]
    ss.sort(key=lambda x:(len(x[1]),x[0],x[1]));out=[]
    def go(start,e,v,parts):
        if e==0:
            if v==0:
                es=[];off=0
                for n,E in parts:es.extend((u+off,w+off) for u,w in E);off+=n
                out.append(tuple(es))
            return
        for j in range(start,len(ss)):
            n,E=ss[j]
            if len(E)>e:break
            if n<=v:go(j,e-len(E),v-n,parts+[ss[j]])
    go(0,edges,vertices,[])
    return tuple(out)

def deg(n,E):
    a=[0]*n
    for u,v in E:a[u]+=1;a[v]+=1
    return a

def rooted_missing(n,k,K):
    baseline=n-1-8;rootbaseline=n-1-k
    total=(n*baseline+8-k+K)//2
    assert 2*total==n*baseline+8-k+K
    for r in range(rootbaseline,min(n-1,total)+1):
        e=total-r
        # A nonroot vertex has required cross degree
        # deg_H + 1[root-missing] - baseline.
        for H in component_multisets(e,r,n-1-r,True,baseline==0):
            E=tuple((0,i+1) for i in range(r))+tuple((u+1,v+1) for u,v in H)
            ds=deg(n,E);cross=[ds[0]-rootbaseline]+[x-baseline for x in ds[1:]]
            assert min(cross)>=0 and sum(cross)==K,(n,k,K,r,H,cross)
            yield E,cross

def free_missing(n,K):
    if n==9:
        for E in A_TYPES[K]:yield tuple(E),deg(n,E)
    else:
        assert n==10
        for E in uncolored_multisets((10+K)//2,10):
            ds=[d-1 for d in deg(n,E)];assert min(ds)>=0 and sum(ds)==K
            yield E,ds

def cross_graphs(a,b):
    rows=sorted([i for i in range(len(a)) if a[i]],key=lambda i:(-a[i],i));b=list(b)
    def rec(t,E):
        if t==len(rows):
            if not any(b):yield tuple(E)
            return
        u=rows[t]
        for S in combinations([v for v in range(len(b)) if b[v]],a[u]):
            for v in S:b[v]-=1
            yield from rec(t+1,E+[(u,v) for v in S])
            for v in S:b[v]+=1
    yield from rec(0,[])

def graph_iter(k,K,root_shore):
    nr=root_shore;nf=19-nr
    for R,rd in rooted_missing(nr,k,K):
        er=[e for e in combinations(range(nr),2) if e not in R]
        for A,ad in free_missing(nf,K):
            ea=[(u+nr,v+nr) for u,v in combinations(range(nf),2) if (u,v) not in A]
            for X in cross_graphs(rd,ad):
                yield er+ea+[(u,v+nr) for u,v in X]

def connected(n,E):
    A=[set() for _ in range(n)]
    for u,v in E:A[u].add(v);A[v].add(u)
    seen={0};todo=[0]
    while todo:
        v=todo.pop()
        for u in A[v]-seen:seen.add(u);todo.append(u)
    return len(seen)==n

def run(kvals=(2,4,6),cuts=(2,4,6),shores=(9,10),maxgraphs=0,out='research/lowcut19_results.json'):
    start=time.time();counts={};worst=None;failed=[]
    for k in kvals:
        for K in cuts:
            for nr in shores:
                count=0;best=None;equalities=0;disconnected=0;shapes=len(tuple(rooted_missing(nr,k,K)));fshapes=len(tuple(free_missing(19-nr,K)))
                print('START',k,K,nr,'rooted shapes',shapes,'free shapes',fshapes,flush=True)
                for E in graph_iter(k,K,nr):
                    # The target class is connected. Keep an exact reachability
                    # filter: a rooted shore may contain an isolated root.
                    G=graph_check(19,k,0,E)
                    if not connected(19,E):disconnected+=1;continue
                    equality=(k==4 and paired_minimal_root2_caps(E))
                    if equality:
                        # Target x or y in one minimal cap contributes17/52;
                        # its seven other targets contribute4/31 each.
                        exact=2*(2*F(17,52)+7*F(4,31))
                        assert exact==proved_bound(4)==F(1255,403)
                        assert target(19,4)-exact==F(463189,85506525)>0
                        equalities+=1;v=F(0)
                    else:v=proved_bound(k)-j0_upper(19,k,0,E,G)
                    if not equality and v<=0:
                        failed.append(dict(k=k,K=K,nr=nr,margin=str(v),edges=E))
                        print('FAIL',k,K,nr,v,E,flush=True)
                        if len(failed)>=5:break
                    if not equality and (best is None or v<best):best=v
                    count+=1
                    if maxgraphs and count>=maxgraphs:break
                key=f'{k},{K},{nr}';counts[key]=dict(count=count,minimum_strict_margin=str(best),bound=str(proved_bound(k)),sharp_equalities=equalities,disconnected=disconnected,rooted_shapes=shapes,free_shapes=fshapes)
                if best is not None and (worst is None or best<worst):worst=best
                print('DONE',key,counts[key], 'elapsed',time.time()-start,flush=True)
                Path(out).write_text(json.dumps(dict(complete=False,kvals=kvals,cuts=cuts,shores=shores,counts=counts,worst_strict_margin=str(worst),failed=failed,elapsed=time.time()-start),indent=2)+'\n')
                if failed:raise AssertionError('unresolved graph')
    Path(out).write_text(json.dumps(dict(complete=not maxgraphs,kvals=kvals,cuts=cuts,shores=shores,counts=counts,worst_strict_margin=str(worst),failed=failed,elapsed=time.time()-start),indent=2)+'\n')
    print('PASS' if not maxgraphs else 'PARTIAL',sum(x['count'] for x in counts.values()),'worst',worst,'seconds',time.time()-start,flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--k',default='2,4,6');p.add_argument('--cuts',default='2,4,6');p.add_argument('--shores',default='9,10');p.add_argument('--maxgraphs',type=int,default=0);p.add_argument('--out',default='research/lowcut19_results.json');a=p.parse_args()
    run(tuple(map(int,a.k.split(','))),tuple(map(int,a.cuts.split(','))),tuple(map(int,a.shores.split(','))),a.maxgraphs,a.out)
