#!/usr/bin/env python3
"""Exact independent small-parameter verification of the bipartite lift family.

Only Python's standard library is needed. Default k=1,...,5. The proof in the
companion manuscript is analytic for every k. This program builds the full graph,
performs exact rational row reduction, and exhausts all ternary assignments to
free *vertex* coordinates, independently of the manuscript's parameterization.
"""
from collections import Counter, deque
from fractions import Fraction
from itertools import product
import argparse
import json

EDGES=((0,4),(0,5),(1,4),(1,5),(1,6),(2,4),(2,5),(2,6),(2,7),(3,4),(3,5),(3,6),(3,7))


def graph(k, positive):
    n=16*k
    def index(v, sheet, j): return (v*2+sheet)*k+j
    negatives={(1,5)} | ({(2,6)} if positive else set())
    adjacency=[set() for _ in range(n)]
    all_edges=set()
    for u,v in EDGES:
        for sheet in range(2):
            for j in range(k):
                x=index(u,sheet,j)
                y=index(v,sheet^int((u,v) in negatives),(j+int((u,v)==(1,6)))%k)
                assert x!=y
                edge=tuple(sorted((x,y)))
                assert edge not in all_edges
                all_edges.add(edge)
                adjacency[x].add(y);adjacency[y].add(x)
    assert len(all_edges)==26*k
    assert Counter(map(len,adjacency))==Counter({2:4*k,3:4*k,4:8*k})
    seen={0};queue=deque([0])
    while queue:
        u=queue.popleft()
        for v in adjacency[u]-seen: seen.add(v);queue.append(v)
    assert len(seen)==n
    assert all((u//(2*k)<4)!=(v//(2*k)<4) for u,v in all_edges)
    edge_set=set(EDGES)
    for u in range(8):
        for v in range(8):
            expected=int(tuple(sorted((u,v))) in edge_set)
            for sheet in range(2):
                for j in range(k):
                    x=index(u,sheet,j)
                    assert sum(y//(2*k)==v for y in adjacency[x])==expected
    matrix=[[int(i==j or j in adjacency[i]) for j in range(n)] for i in range(n)]
    return matrix


def rational_rref(matrix):
    a=[[Fraction(x) for x in row] for row in matrix]
    m=len(a);n=len(a[0]);r=0;pivots=[]
    for c in range(n):
        pivot=next((i for i in range(r,m) if a[i][c]),None)
        if pivot is None:continue
        a[r],a[pivot]=a[pivot],a[r]
        d=a[r][c]
        a[r]=[x/d for x in a[r]]
        for i in range(m):
            if i==r or not a[i][c]:continue
            d=a[i][c]
            a[i]=[x-d*y for x,y in zip(a[i],a[r])]
        pivots.append(c);r+=1
        if r==m:break
    return a,pivots


def census(matrix):
    n=len(matrix);rref,pivots=rational_rref(matrix)
    pset=set(pivots);free=[j for j in range(n) if j not in pset]
    rows=[[(t,-rref[i][j]) for t,j in enumerate(free) if rref[i][j]] for i in range(len(pivots))]
    counts=Counter()
    for values in product((-1,0,1),repeat=len(free)):
        pivot_values=[]
        for row in rows:
            value=sum((coefficient*values[t] for t,coefficient in row),Fraction(0))
            if value not in (-1,0,1):break
            pivot_values.append(int(value))
        else:
            f=[0]*n
            for j,value in zip(free,values):f[j]=value
            for j,value in zip(pivots,pivot_values):f[j]=value
            assert all(sum(a*x for a,x in zip(row,f))==0 for row in matrix)
            counts[sum(f)]+=1
    return len(free),counts


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--max-k',type=int,default=5)
    args=parser.parse_args()
    assert args.max_k>=1
    results=[]
    for k in range(1,args.max_k+1):
        for positive in (False,True):
            matrix=graph(k,positive)
            nullity,counts=census(matrix)
            expected=Counter({-2*k:2**k,0:3**k,2*k:2**k}) if positive else Counter({0:1})
            assert nullity==(k+1 if positive else 1)
            assert counts==expected,(k,positive,counts,expected)
            row={'k':k,'graph':'G+' if positive else 'G0','order':16*k,'edges':26*k,'nullity':nullity,'bdf_weight_counts':dict(sorted(counts.items()))}
            results.append(row)
            print(json.dumps(row),flush=True)
    print(json.dumps({'status':'PASS','graphs_checked':len(results),'method':'full adjacency matrix, rational RREF, exhaustive free-vertex ternary assignment'}))

if __name__=='__main__':main()
