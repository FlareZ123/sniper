#!/usr/bin/env python3
"""Exact local certificates for reciprocal 1/4 marks with common 2,3.

Profiles have one row (A,B,D,C) per label; all entries are nonnegative.
Enumerate every allocation of the specified finite stock, make the bipartite
literal content graph, and use BFS to return paths of equal-shore allocations.
This is a finite lemma checker, not a census of unbounded shapes/alphabet sizes.
Run: python3 mixed14_certificate_agent39.py [--lean FILE]
"""
from collections import defaultdict, deque
from functools import lru_cache
from itertools import product
from pathlib import Path
import sys

W = ((1,4),(4,1),(2,2),(3,3))
O = (0,0)
def E(p=0,q=0): return (p,q,0,0)
def D(p=0,q=0): return (p,q,1,0)
def C(p=0,q=0,n=1): return (p,q,0,n)
def DC(p=0,q=0): return (p,q,1,1)

def stock(rows): return tuple(sum(r[j] for r in rows) for j in range(4))
def contents(rows, h): return tuple(sum(r[j]*W[j][h] for j in range(4)) for r in rows)
def mirror(rows): return tuple((q,p,d,c) for p,q,d,c in rows)
@lru_cache(None)
def compositions(n,k):
    if k==1: return ((n,),)
    return tuple((i,)+u for i in range(n+1) for u in compositions(n-i,k-1))

def goal(rows,kind):
    if kind==0: return any(d>=2 for p,q,d,c in rows) # weight-four buffer
    if kind==1: return any(d and c for p,q,d,c in rows) # co-label
    if kind==2: return any(d and c and p+q for p,q,d,c in rows) # pivot
    raise ValueError(kind)

@lru_cache(None)
def graph(t,k):
    adj=defaultdict(list)
    for columns in product(*(compositions(n,k) for n in t)):
        rows=tuple(zip(*columns));x=(0,contents(rows,0));y=(1,contents(rows,1))
        adj[x].append((y,rows));adj[y].append((x,rows))
    return adj

def bfs(adj,start,stop):
    parent={start:None}; todo=deque([start])
    while todo:
        v=todo.popleft()
        for w,rows in adj[v]:
            if stop(w,rows):
                out=[rows];cur=v
                while parent[cur] is not None:
                    cur,step=parent[cur];out.append(step)
                return out[::-1]
            if w not in parent:
                parent[w]=(v,rows);todo.append(w)
    raise AssertionError(('unreachable',start))

def check_path(path):
    assert path
    for u,v in zip(path,path[1:]):
        assert len(u)==len(v) and stock(u)==stock(v)
        assert contents(u,0)==contents(v,0) or contents(u,1)==contents(v,1)

def local_path(rows,kind):
    rows=tuple(rows);adj=graph(stock(rows),len(rows))
    path=[rows]+bfs(adj,(0,contents(rows,0)),lambda v,r:goal(r,kind))
    check_path(path);assert goal(path[-1],kind);return path

# Every larger forbidden pattern contains one of these selected subpatterns,
# after possibly swapping A/B and permuting labels. Omitted slots are fixed.
# For all rules the selected marks may be unbalanced; paths preserve stock.
def local_rules():
    # Two or more common twos: consequences of D+C co-labelled.
    yield 'DC plus marked D',0,(DC(),D(1))
    for p in range(4):
        yield 'DC plus D plus three marks',0,(DC(),D(),E(p,3-p))
    yield 'DC both marks plus D plus another mark',0,(DC(1,1),D(),E(1))
    yield 'DC both marks plus D plus another mark (mirror)',0,(DC(1,1),D(),E(0,1))
    # A C-bearing label cannot carry two marks of the same kind.
    yield 'separate C with two same marks',1,(D(),C(2))
    # Two common twos: a marked C forces every D unmarked and other labels <=2 marks.
    for p,q in ((1,0),(0,1)):
        yield 'marked C plus any marked D and other D',1,(C(1),D(p,q),D())
    for p in range(4):
        yield 'marked C plus two D plus three marks',1,(C(1),D(),D(),E(p,3-p))
    # Two common threes at one label force D unmarked and others <=2 marks.
    yield 'two C plus marked D',1,(C(n=2),D(1))
    for p in range(4):
        yield 'two C plus D plus three marks',1,(C(n=2),D(),E(p,3-p))
    # C alone bounds D and the non-D/non-C marks for the two-D case.
    yield 'C alone plus D both marks',1,(C(),D(1,1))
    yield 'C alone plus D plus 3+1 marks',1,(C(),D(),E(3,1))
    # Single common two: unmarked D+C is a pivot after these moves.
    yield 'DC plus six same marks',2,(DC(),E(6))
    yield 'DC plus mixed three marks',2,(DC(),E(2,1))
    yield 'DC plus three A and two B on separate labels',2,(DC(),E(3),E(0,2))
    # Single common two, separate C: eliminate marked C.
    yield 'C(A) plus D(B)',1,(C(1),D(0,1))
    yield 'C(A) plus D(A) plus two B',1,(C(1),D(1),E(0,2))
    yield 'C(A) plus empty D plus three B',1,(C(1),D(),E(0,3))
    yield 'C(A) plus empty D plus mixed marks',1,(C(1),D(),E(1,1))
    for p in range(4):
        yield 'C(A,B) plus empty D plus three marks',1,(C(1,1),D(),E(p,3-p))

def base(k,t):
    adj=graph(t,k);seen=set();comps=0
    for v in list(adj):
        if v in seen:continue
        comps+=1;nodes={v};todo=deque([v]);seen.add(v)
        while todo:
            u=todo.popleft()
            for w,_ in adj[u]:
                if w not in seen:seen.add(w);nodes.add(w);todo.append(w)
        for h,x in nodes: assert (1-h,x) in nodes,(k,t,h,x)
    n=sum(t[j]*W[j][0] for j in range(4))
    assert sum(v[0]==0 for v in adj)==len(compositions(n,k))
    assert sum(v[0]==1 for v in adj)==len(compositions(n,k))
    print(f'base k={k} stock={t}: {len(adj)} vertices; {comps} aligned components; {sum(map(len,adj.values()))//2} literal allocations')

def lean_rows(rows): return '['+','.join('('+','.join(map(str,r))+')' for r in rows)+']'

def lean_data(certs):
    return '\n'.join('  ('+str(kind)+',['+','.join(lean_rows(rows) for rows in path)+'])'+(',' if i<len(certs)-1 else '') for i,(kind,path) in enumerate(certs))

def main():
    certs=[]
    for name,kind,rows in local_rules():
        path=local_path(rows,kind);certs.append((kind,path))
        print(f'{name}: {len(path)-1} moves')
    # Binary one-pair catalyst: with D,C at either marked label, swapping A/B
    # is possible, without changing D/C. One representative + symmetries.
    rows=(DC(1),E(0,1));other=mirror(rows);adj=graph(stock(rows),2)
    path=[rows]+bfs(adj,(0,contents(rows,0)),lambda v,r:r==other)
    check_path(path);assert path[-1]==other
    print(f'pivot mirror: {len(path)-1} moves')
    certs.append((3,path))
    base(4,(3,3,2,1));base(4,(4,4,1,1))
    if '--lean' in sys.argv:
        Path(sys.argv[sys.argv.index('--lean')+1]).write_text(lean_data(certs)+'\n')
    print(f'PASS: {len(certs)} literal paths, {sum(len(p)-1 for k,p in certs)} moves, two complete bases.')

if __name__=='__main__':main()
