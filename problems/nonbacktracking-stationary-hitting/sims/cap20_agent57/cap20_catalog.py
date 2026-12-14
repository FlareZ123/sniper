"""Sparse missing-graph catalogs for order-20 9|11 cuts.

Canonicalization branches over every vertex in a deterministically selected
refined cell. Only literal twin transpositions, which are automorphisms, are
pruned. Returned values are complete relabeled edge lists, not hashes.
"""
from __future__ import annotations
from collections import Counter
from functools import lru_cache
from itertools import combinations,permutations,product
import argparse,json,time
from pathlib import Path
import lowcut19 as q
OUT_DIR=Path(__file__).resolve().parent

def canonical(n,edges,colors=None):
    E=tuple(sorted(tuple(sorted(e)) for e in edges));adj=[0]*n
    for u,v in E:adj[u]|=1<<v;adj[v]|=1<<u
    cs=(0,)*n if colors is None else tuple(colors)
    groups={}
    for v in range(n):groups.setdefault((cs[v],adj[v].bit_count()),[]).append(v)
    initial=tuple(tuple(groups[key]) for key in sorted(groups))
    def refine(cells):
        while True:
            masks=[sum(1<<v for v in C) for C in cells];out=[]
            for C in cells:
                blocks={}
                for v in C:
                    key=tuple((adj[v]&M).bit_count() for M in masks)
                    blocks.setdefault(key,[]).append(v)
                out.extend(tuple(blocks[key]) for key in sorted(blocks))
            out=tuple(out)
            if len(out)==len(cells):return out
            cells=out
    def visit(cells):
        cells=refine(cells)
        choices=[(len(C),i) for i,C in enumerate(cells) if len(C)>1]
        if not choices:
            order=[C[0] for C in cells];idx={v:i for i,v in enumerate(order)}
            return tuple(cs[v] for v in order),tuple(sorted(tuple(sorted((idx[u],idx[v]))) for u,v in E))
        _,i=min(choices);C=cells[i];seen=[];best=None
        for v in C:
            # Swapping twins fixes every other vertex and every current cell.
            if any((adj[v]&~((1<<v)|(1<<w)))==(adj[w]&~((1<<v)|(1<<w))) for w in seen):continue
            seen.append(v)
            value=visit(cells[:i]+((v,),tuple(w for w in C if w!=v))+cells[i+1:])
            if best is None or value<best:best=value
        return best
    return visit(initial)

@lru_cache(None)
def rooted_components(K):
    """All connected components that can occur after deleting root of11shore."""
    trees={1:{()}}
    for n in range(2,11):
        out=set()
        for E in trees[n-1]:
            ds=q.deg(n-1,E)
            for v in range(n-1):
                if ds[v]<K+2:out.add(canonical(n,E+((v,n-1),))[1])
        trees[n]=out
    out=set();statistics={}
    for n in list(range(2,9))+[10]:
        limit=min(n*(n-1)//2,n+(K-max(0,n-6))//2)
        current=trees[n]
        for e in range(n-1,limit+1):
            statistics[f'{n},{e}']=len(current)
            for E in current:
                ds=q.deg(n,E);leaves={i for i,d in enumerate(ds) if d==1}
                optional=[i for i,d in enumerate(ds) if 2<=d<=K+1]
                low=max(len(leaves),n-6,2*n-2*e)
                high=min(n,K+2*n-2*e)
                for r in range(low,high+1):
                    take=r-len(leaves)
                    if not 0<=take<=len(optional):continue
                    for S in combinations(optional,take):
                        R=leaves|set(S);cs=tuple(0 if i in R else 1 for i in range(n))
                        defect=sum(ds[i]-2+(i in R) for i in range(n))
                        assert 0<=defect<=K
                        out.add(canonical(n,E,cs))
            if e<limit:
                nxt=set()
                for E in current:
                    ds=q.deg(n,E)
                    for u,v in combinations(range(n),2):
                        if (u,v) not in E and max(ds[u],ds[v])<K+2:
                            nxt.add(canonical(n,E+((u,v),))[1])
                current=nxt
    print('ROOT_COMPONENTS',K,len(out),'uncolored',sum(statistics.values()),flush=True)
    return tuple(sorted(out,key=lambda x:(len(x[1]),len(x[0]),x)))

@lru_cache(None)
def rooted_residuals(K,edges,nR,nB):
    ss=[(cs,E,cs.count(0),cs.count(1)) for cs,E in rooted_components(K)
        if cs.count(0)<=nR and cs.count(1)<=nB and len(E)<=edges]
    ans=[]
    def rec(start,e,r,b,parts):
        if e==0:
            if r==b==0:
                cs=[];es=[]
                for colors,E,_,_ in parts:
                    off=len(cs);cs.extend(colors);es.extend((u+off,v+off) for u,v in E)
                order=sorted(range(len(cs)),key=lambda i:(cs[i],i));idx={v:i for i,v in enumerate(order)}
                ans.append(tuple(sorted(tuple(sorted((idx[u],idx[v]))) for u,v in es)))
            return
        for j in range(start,len(ss)):
            colors,E,a,c=ss[j]
            if len(E)>e:break
            if a<=r and c<=b:rec(j,e-len(E),r-a,b-c,parts+[ss[j]])
    rec(0,edges,nR,nB,[])
    return tuple(sorted(set(ans)))

def rooted_eleven(k,K):
    for root_cross in range(min(k,K)+1):
        r=10-k+root_cross
        if r>10:continue
        e=5+(k+K)//2-root_cross
        for H in rooted_residuals(K,e,r,10-r):
            E=tuple((0,i+1) for i in range(r))+tuple((u+1,v+1) for u,v in H)
            ds=q.deg(11,E);cross=[ds[0]-(10-k)]+[d-2 for d in ds[1:]]
            if min(cross)<0 or sum(cross)!=K:raise AssertionError((k,K,r,H,cross))
            yield E,cross

def partitions(total,least=1):
    if total==0:yield ()
    for x in range(least,total+1):
        for tail in partitions(total-x,x):yield (x,)+tail

def kernel_canonical(degrees,counts):
    n=len(degrees);groups={}
    for v,d in enumerate(degrees):groups.setdefault(d,[]).append(v)
    best=None
    for pp in product(*(permutations(groups[d]) for d in sorted(groups))):
        order=[v for part in pp for v in part]
        code=tuple(counts.get(tuple(sorted((order[i],order[j]))),0) for i in range(n) for j in range(i,n))
        if best is None or code<best:best=code
    pairs=[(i,j) for i in range(n) for j in range(i,n)]
    return n,tuple((u,v,m) for (u,v),m in zip(pairs,best) if m)

@lru_cache(None)
def kernels(excess):
    out=set()
    for parts in partitions(excess):
        ds=tuple(x+2 for x in parts);n=len(ds);rem=list(ds);counts={}
        def rec(v):
            if v==n:
                if any(rem):return
                seen={0};todo=[0]
                while todo:
                    u=todo.pop()
                    for a,b in counts:
                        if a==b:continue
                        if a==u and b not in seen:seen.add(b);todo.append(b)
                        if b==u and a not in seen:seen.add(a);todo.append(a)
                if len(seen)==n:out.add(kernel_canonical(ds,counts))
                return
            original=rem[v]
            for loops in range(original//2+1):
                rem[v]=original-2*loops
                if loops:counts[v,v]=loops
                def distribute(w,left):
                    if w==n:
                        if left==0:
                            rem[v]=0;rec(v+1)
                        return
                    for amount in range(min(left,rem[w])+1):
                        rem[w]-=amount
                        if amount:counts[v,w]=amount
                        distribute(w+1,left-amount)
                        rem[w]+=amount
                        counts.pop((v,w),None)
                distribute(v+1,rem[v])
                counts.pop((v,v),None)
            rem[v]=original
        rec(0)
    return tuple(sorted(out))

def nondecreasing_lengths(m,budget,minimum,allow_one_zero):
    if m==0:yield ();return
    for x in range(minimum,budget//m+1):
        nextmin=max(1,x) if allow_one_zero else x
        for tail in nondecreasing_lengths(m-1,budget-x,nextmin,allow_one_zero):yield (x,)+tail

@lru_cache(None)
def free_components(K,n):
    """Enumerate all min-degree-two missing graphs with total excess K.

    A disconnected graph may have several positive-excess components.  Compose
    an arbitrary multiset of connected kernels (and cycle components), rather
    than assuming one positive-excess kernel plus cycles.
    """
    assert K >= 0 and K % 2 == 0
    pieces=set()
    for v in range(3,n+1):
        E=tuple(sorted((min(i,(i+1)%v),max(i,(i+1)%v)) for i in range(v)))
        pieces.add((0,v,E))
    for h in range(2,K+1,2):
        for kernel in kernels(h):
            for E,off in subdivisions(kernel):
                if off<=n:
                    pieces.add((h,off,tuple(sorted(E))))
    pieces=sorted(pieces)
    out=set()
    def rec(start,hleft,nleft,offset,edges):
        if hleft==0 and nleft==0:
            graph=tuple(sorted(edges))
            assert 2*len(graph)-2*n==K
            out.add(graph)
            return
        for i in range(start,len(pieces)):
            h,v,E=pieces[i]
            if h>hleft or v>nleft:
                continue
            shifted=[(u+offset,w+offset) for u,w in E]
            rec(i,hleft-h,nleft-v,offset+v,edges+shifted)
    rec(0,K,n,0,[])
    return sorted(out)
def free_eleven(K):
    ss=[]
    for n in range(3,12):
        E=tuple(sorted(tuple(sorted((i,(i+1)%n))) for i in range(n)))
        ss.append((n,0,E))
    for excess in range(2,K+1,2):ss.extend((n,excess,E) for n,E in free_components(excess))
    ss.sort();out=[]
    def rec(start,vertices,extra,parts):
        if vertices==0:
            if extra==0:
                E=[];off=0
                for n,_,edges in parts:E.extend((u+off,v+off) for u,v in edges);off+=n
                ds=[d-2 for d in q.deg(11,E)]
                assert min(ds)>=0 and sum(ds)==K
                out.append((tuple(E),ds))
            return
        for j in range(start,len(ss)):
            n,excess,E=ss[j]
            if n>vertices:break
            if excess<=extra:rec(j,vertices-n,extra-excess,parts+[ss[j]])
    rec(0,11,K,[])
    return tuple(out)

def estimate(K):
    start=time.time();counts={}
    free=free_eleven(K);print('FREE11',K,len(free),'seconds',time.time()-start,flush=True)
    for k in (2,4,6):
        roots=list(q.rooted_missing(9,k,K));root11=list(rooted_eleven(k,K))
        nine=sum(cross_count(tuple(sorted(d for d in rd if d)),tuple(sorted(d for d in ad if d))) for _,rd in roots for _,ad in free)
        eleven=sum(cross_count(tuple(sorted(d for d in rd if d)),tuple(sorted(d for d in ad if d))) for _,rd in root11 for _,ad in q.free_missing(9,K))
        counts[str(k)]=dict(rooted9=len(roots),free11=len(free),rooted11=len(root11),root9_assemblies=nine,root11_assemblies=eleven)
        print('ESTIMATE',K,k,counts[str(k)],'seconds',time.time()-start,flush=True)
    (OUT_DIR/f'cap20_cut{K}_estimate.json').write_text(json.dumps(dict(K=K,counts=counts,seconds=time.time()-start),indent=2)+'\n')

@lru_cache(None)
def cross_count(a,b):return sum(1 for _ in q.cross_graphs(a,b))

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--cut',type=int,default=4);a=p.parse_args();estimate(a.cut)
