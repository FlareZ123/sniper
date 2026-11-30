#!/usr/bin/env python3
"""Exhaustive prescribed equitable-data comparison for n<=9."""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import combinations, product, permutations
from pathlib import Path

@lru_cache(None)
def regular_graphs(n):
    edges=list(combinations(range(n),2)); out=defaultdict(list)
    for mask in range(1<<len(edges)):
        deg=[0]*n
        for k,(i,j) in enumerate(edges):
            if mask>>k&1:deg[i]+=1;deg[j]+=1
        if len(set(deg))==1:out[deg[0]].append(tuple(e for k,e in enumerate(edges) if mask>>k&1))
    return out

@lru_cache(None)
def biregular_graphs(a,b):
    out=defaultdict(list)
    for r in range(b+1):
        if a*r%b:continue
        c=a*r//b
        opts=list(combinations(range(b),r))
        for rows in product(opts,repeat=a):
            if any(sum(j in row for row in rows)!=c for j in range(b)):continue
            out[r,c].append(tuple((i,j) for i,row in enumerate(rows) for j in row))
    return out

def partitions(n,lo=2):
    yield ()
    for i in range(lo,n+1):
        for tail in partitions(n-i,i):yield (i,)+tail

@lru_cache(None)
def skeletons(sizes):
    m=sum(sizes);cells=[];start=0
    for a in sizes:cells.append(tuple(range(start,start+a)));start+=a
    edge_id={e:k for k,e in enumerate(combinations(range(m),2))};edges=list(edge_id)
    blocks=[]
    for i,a in enumerate(sizes):
        opts=[]
        for d,graphs in regular_graphs(a).items():
            opts.append((d,[sum(1<<edge_id[cells[i][u],cells[i][v]] for u,v in g) for g in graphs]))
        blocks.append(opts)
    for i,a in enumerate(sizes):
        for j in range(i+1,len(sizes)):
            opts=[]
            for d,graphs in biregular_graphs(a,sizes[j]).items():
                opts.append((d,[sum(1<<edge_id[cells[i][u],cells[j][v]] for u,v in g) for g in graphs]))
            blocks.append(opts)
    maps=[]
    for chunks in product(*(permutations(c) for c in cells)):
        p=sum(chunks,())
        maps.append(tuple(1<<edge_id[tuple(sorted((p[u],p[v])))] for u,v in edges))
    out=[];quotients=0;orbitcounts=0
    for data in product(*blocks):
        quotients+=1
        masks=set(map(sum,product(*(x[1] for x in data))))
        if len(masks)==1:continue
        reps=[]
        while masks:
            x=masks.pop();reps.append(x)
            bits=[k for k in range(len(edges)) if x>>k&1]
            for pm in maps:masks.discard(sum(pm[k] for k in bits))
        if len(reps)>1:
            orbitcounts+=len(reps)
            out.append((tuple(x[0] for x in data),[tuple(e for k,e in enumerate(edges) if mask>>k&1) for mask in sorted(reps)]))
    return cells,out,quotients,orbitcounts

def matrix_rank(A,p=1000000007):
    a=[list(r) for r in A];n=len(a);m=len(a[0]);k=0
    for j in range(m):
        pivot=next((i for i in range(k,n) if a[i][j]%p),None)
        if pivot is None:continue
        a[k],a[pivot]=a[pivot],a[k];v=pow(a[k][j],-1,p)
        for i in range(k+1,n):
            b=a[i][j]*v%p
            if b:a[i]=[(x-b*y)%p for x,y in zip(a[i],a[k])]
        k+=1
        if k==n:break
    return k

def quotient_of(rows,cells):
    return [[len(rows[cells[j][0]]&set(cells[i])) for j in range(len(cells))] for i in range(len(cells))]

def has_positive(rows):
    n=len(rows);m=n//2
    def image(x,off):return tuple(sum(x[j-off] for j in row if off<=j<off+len(x)) for row in rows)
    best={}
    for x in product((-1,0,1),repeat=m):
        v=image(x,0);best[v]=max(best.get(v,-n),sum(x))
    for y in product((-1,0,1),repeat=n-m):
        if best.get(tuple(-z for z in image(y,m)),-n)+sum(y)>0:return True
    return False

def connected(rows):
    seen={0};todo=[0]
    while todo:
        v=todo.pop()
        for w in rows[v]-seen:seen.add(w);todo.append(w)
    return len(seen)==len(rows)

def full_rows(n,es):
    rows=[{i} for i in range(n)]
    for i,j in es:rows[i].add(j);rows[j].add(i)
    return rows

def evaluate(n,sizes):
    m=sum(sizes);cells,groups,qcount,orbitcount=skeletons(sizes)
    allcells=cells+[(v,) for v in range(m,n)]
    extblocks=[tuple((v,w) for w in C) for v in range(m,n) for C in cells]+[(e,) for e in combinations(range(m,n),2)]
    checked=possible=0
    for sig,reps in groups:
        for mask in range(1<<len(extblocks)):
            ext=sum((block for k,block in enumerate(extblocks) if mask>>k&1),())
            R=full_rows(n,reps[0]+ext)
            C=quotient_of(R,allcells);CT=list(zip(*C))
            checked+=1
            if matrix_rank(CT)==matrix_rank([list(r)+[1] for r in CT]):continue
            possible+=1
            seen={}
            for rep in reps:
                rows=full_rows(n,rep+ext)
                if not connected(rows):continue
                value=has_positive(rows);seen[value]=rep
                if len(seen)>1:return (sig,seen,ext),checked,possible,qcount,len(groups),orbitcount
    return None,checked,possible,qcount,len(groups),orbitcount

def witness():
    from runpy import run_path
    helper=Path(__file__).with_name('review-layer-pair-agent10.py')
    if not helper.exists():helper=Path(__file__).with_name('review_layer_pair_agent10.py')
    census=run_path(str(helper))['census']
    M=((2,1,1,1,1),(1,1,0,2,0),(1,0,1,1,0),(1,2,1,1,0),(1,0,0,0,1))
    cells=[(2*i,2*i+1) for i in range(5)]
    for N,expected in [(set(),{-2:2,0:3,2:2}),({(2,3)},{0:1})]:
        E=[]
        for i in range(5):
            if M[i][i]==2:E.append(cells[i])
            for j in range(i+1,5):
                if M[i][j]==1:
                    E.extend((2*i+e,2*j+(e^((i,j) in N))) for e in range(2))
                elif M[i][j]==2:E.extend(product(cells[i],cells[j]))
        rows=full_rows(10,E)
        assert connected(rows)
        for i in range(5):
            for v in cells[i]:
                assert tuple(len(rows[v]&set(C)) for C in cells)==M[i]
        got=census(rows);assert got==expected
        print('10-vertex witness',sorted(N),dict(sorted(got.items())))

def main():
    assert all(1000000007%d for d in range(2,31623))
    assert 82**9 < 1000000007**2
    expected={6:(14,0,14),7:(86,0,16),8:(3036,108,1880),9:(63408,1392,2136)}
    for n in range(1,10):
        N=Counter()
        for sizes in partitions(n):
            if not sizes or max(sizes)>7:continue
            ans,chk,pos,q,g,o=evaluate(n,sizes)
            if g:print(n,sizes,'quotients',q,'ambiguous',g,'orbits',o,'extensions',chk,'real-positive-possible',pos,flush=True)
            N.update({'checked':chk,'possible':pos,'groups':g})
            if ans:raise AssertionError(('COUNTEREXAMPLE',n,sizes,ans))
        assert (N['checked'],N['possible'],N['groups'])==expected.get(n,(0,0,0))
        print('TOTAL',n,dict(N),flush=True)
    witness()
    print('PASS: sharp order 10 for connected equitable-data counterexample pairs')
if __name__=='__main__':main()
