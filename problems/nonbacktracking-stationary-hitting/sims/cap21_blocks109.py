"""Exact small-block certification for the three cut-4 articulation profiles."""
from fractions import Fraction as F
from itertools import combinations
from functools import lru_cache
import json
import numpy as np
from cap21_profiles109 import graphical, target3

Q=2**24

def edges_with_degrees(deg):
    """Exhaustive labeled graphs, determined by highest remaining degree vertex."""
    n=len(deg)
    def go(d,live):
        if not live:
            yield ();return
        i=max(live,key=lambda z:d[z]);q=d[i]
        if q==0:
            yield ();return
        rem=tuple(j for j in live if j!=i)
        cand=tuple(j for j in rem if d[j]>0)
        for c in combinations(cand,q):
            ds=list(d);ds[i]=0
            for j in c:ds[j]-=1
            if not graphical(tuple(ds[j] for j in rem)):continue
            for tail in go(ds,rem):
                yield tuple((min(i,j),max(i,j)) for j in c)+tail
    if graphical(deg):yield from go(list(deg),tuple(range(n)))

def completion(dc,flags):
    """Ordinary missing graph. Marked v=0 has fixed type. Quotient only by
    permuting vertices within the root-neighbor flag groups, before deleting v.
    Remaining labeled degree-completions are not symmetry-pruned.
    """
    m=len(dc);v=0;d=m-1-dc[v]
    seen=set()
    for neigh in combinations(range(1,m),d):
        key=tuple(sorted(flags[j] for j in neigh))
        if key in seen:continue
        seen.add(key)
        ns=set(neigh);ds=tuple(dc[i]-1+int(i in ns) for i in range(1,m))
        for es in edges_with_degrees(ds):
            missing={(0,j) for j in range(1,m) if j not in ns}
            missing.update((i+1,j+1) for i,j in es)
            yield tuple(e for e in combinations(range(m),2) if e not in missing)

def graph_matrix(n,edges,root):
    rel=[i for i in range(n) if i!=root];idx={v:i for i,v in enumerate(rel)}
    L=np.zeros((n-1,n-1),dtype=np.int64);arcs=[]
    for u,v in edges:
        if u!=root:L[idx[u],idx[u]]+=1;arcs.append((idx[u],idx[v] if v!=root else n-1))
        if v!=root:L[idx[v],idx[v]]+=1;arcs.append((idx[v],idx[u] if u!=root else n-1))
        if u!=root and v!=root:L[idx[u],idx[v]]-=1;L[idx[v],idx[u]]-=1
    return L,arcs

def j0_bound_batch(batch):
    n,root=batch[0][0],batch[0][2];m=n-1
    mats=[];arcs=[]
    for _,es,_ in batch:
        l,a=graph_matrix(n,es,root);mats.append(l);arcs.append(a)
    M=np.stack(mats)
    V=np.linalg.inv(M.astype(float));scaled=V*Q
    if not np.all(np.isfinite(scaled)) or np.max(np.abs(scaled))>(n-1)*Q+1:raise ValueError('bad inverse proposal')
    B=np.rint(scaled).astype(np.int64)
    # all integer products below fit int64, with generous exact guard.
    assert m*int(np.max(np.abs(M)))*int(np.max(np.abs(B)))+Q<2**62
    R=M@B-Q*np.eye(m,dtype=np.int64)
    err=m*m*np.max(np.abs(R),axis=(1,2))
    # Exact upper on every target-entry current. Root row is identically 0.
    B=np.pad(B,((0,0),(0,1),(0,0)))
    out=[]
    for i,arc in enumerate(arcs):
        # Python integers for the squares and their sum.
        z=sum((abs(int(B[i,u,u])-int(B[i,v,u]))+2*int(err[i]))**2 for u,v in arc)
        out.append(F(z,Q*Q))
    return out

def inverse(M):
    n=len(M);a=[[F(x) for x in row]+[F(i==j) for j in range(n)] for i,row in enumerate(M)]
    for j in range(n):
        p=next(i for i in range(j,n) if a[i][j]);a[j],a[p]=a[p],a[j]
        x=a[j][j];a[j]=[z/x for z in a[j]]
        for i in range(n):
            if i==j:continue
            x=a[i][j]
            if x:a[i]=[z-x*w for z,w in zip(a[i],a[j])]
    assert all(a[i][j]==(i==j) for i in range(n) for j in range(n))
    return [r[n:] for r in a]

def solve(M,b):
    n=len(M);a=[[F(x) for x in row]+[F(b[i])] for i,row in enumerate(M)]
    for j in range(n):
        p=next(i for i in range(j,n) if a[i][j]);a[j],a[p]=a[p],a[j]
        x=a[j][j];a[j]=[z/x for z in a[j]]
        for i in range(n):
            if i==j:continue
            x=a[i][j]
            if x:a[i]=[z-x*w for z,w in zip(a[i],a[j])]
    x=[r[-1] for r in a]
    assert all(sum(M[i][j]*x[j] for j in range(n))==b[i] for i in range(n))
    return x

@lru_cache(None)
def exact_cross(n,edges,root):
    L,arcs=graph_matrix(n,edges,root);m=n-1
    G=inverse(L.tolist());G=[row+[F(0)] for row in G]+[[F(0)]*n]
    # (6/7)*(I - (B^T G B)/7)^(-1) original star currents.
    out=F(0)
    for v in range(m):
        nb=[w for u,w in arcs if u==v]
        p=[G[v][v]-G[w][v] for w in nb]
        assert sum(p)==1
        C=[[F(int(i==j))-F(1,7)*(G[v][v]-G[v][w]-G[u][v]+G[u][w])
            for j,w in enumerate(nb)] for i,u in enumerate(nb)]
        y=solve(C,p)
        q=[F(6,7)*z for z in y];assert sum(q)==1
        out+=sum(a*b for a,b in zip(p,q))
    return out

def j0_exact(n,edges,root):
    L,arcs=graph_matrix(n,edges,root);G=inverse(L.tolist());G.append([F(0)]*(n-1))
    return sum((G[u][u]-G[v][u])**2 for u,v in arcs)

def scores(graphs,threshold):
    """Use certified J0 where sufficient; exact Jcross only for failing bounds."""
    count=fail=exact=0;maxval=F(0);witness=None;batch=[]
    def handle(batch):
        nonlocal count,fail,exact,maxval,witness
        vals=j0_bound_batch(batch)
        for g,z in zip(batch,vals):
            count+=1
            if z>=threshold:
                exact+=1;z=exact_cross(*g)
            if z>=threshold:fail+=1;witness=(g,str(z))
            maxval=max(maxval,z)
    for g in graphs:
        batch.append(g)
        if len(batch)==256:handle(batch);batch=[]
    if batch:handle(batch)
    return dict(count=count,exact_fallback=exact,fails=fail,max_bound=str(maxval),margin=str(threshold-maxval),witness=witness)

def low_block_cases():
    target=target3(2)/3
    # A: sole cut vertex v=0 with four crossing neighbors. Other shore
    # is K9 minus a matching of size 2, add v with those four neighbors.
    eB=tuple(e for e in combinations(range(9),2) if e not in ((0,1),(2,3)))
    H=(10,eB+tuple((i,9) for i in range(4)),9)
    zB=exact_cross(*H)
    def gA():
        for es in completion((7,3)+(2,)*9,(1,1)+(0,)*9):
            yield 12,es+((0,11),(1,11)),11
    r=scores(gA(),target-zB)
    print('case A',json.dumps({'other_score':str(zB),**r}),flush=True)
    assert r['count']==8880 and r['fails']==0 and F(r['margin'])>0
    # B: root r has one crossing edge and its internal neighbor v carries
    # the other three. Removing the articulation v isolates A\{v,r}.
    # Its local block has order 11, root v degree 4, everyone else degree 8.
    def gB():
        for es in completion((6,)+(2,)*10,(1,)+(0,)*10):yield 11,es,0
    zBs=[]
    for miss,crossv,crossr in [(((0,1),(2,3)),(1,2,3),0),(((0,1),(0,2)),(0,1,2),0)]:
        e=tuple(e for e in combinations(range(9),2) if e not in miss)
        H=(11,e+tuple((i,9) for i in crossv)+((crossr,10),(9,10)),10)
        zBs.append(exact_cross(*H))
    r=scores(gB(),target-max(zBs))
    print('case B',json.dumps({'other_scores':list(map(str,zBs)),**r}),flush=True)
    assert r['count']==5625 and r['fails']==0 and F(r['margin'])>0
    return r

if __name__=='__main__':low_block_cases()
