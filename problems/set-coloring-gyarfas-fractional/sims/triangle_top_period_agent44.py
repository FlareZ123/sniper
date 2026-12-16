"""Constructive exact top-segment realizations (p=3).
Requires Python 3 and networkx. Finite tests are diagnostics, not proof premises.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations
from math import comb, ceil
import networkx as nx
from fractional_hull_agent44 import optimum

def top(n):
    if n%2: return F(12,(n-2)*(n+3))
    t=2*(n//6)
    return F(12*t,(n-2)*(n+3*t))

def phi(n,eps):
    if n%2: return n-F(n*(n-2),3)*eps
    return n-1-F((n-1)*(n-2),4)*eps

def fair_partitions(n,rows):
    """Rows contain block sizes summing to n. Split vertices by integral flow."""
    blocks=[[[h,[]] for h in row] for row in rows]
    multiplicities=Counter(h for row in rows for h in row)
    W=len(rows)
    for v in range(n):
        rem=n-v
        by_pattern=defaultdict(list)
        for i,row in enumerate(blocks):
            for j,(h,vs) in enumerate(row):
                k=h-len(vs)
                if k: by_pattern[(h,tuple(vs))].append((i,j))
        G=nx.DiGraph()
        for i in range(W): G.add_node(('f',i),demand=-1)
        low=0
        for pat,ij in by_pattern.items():
            k=pat[0]-len(pat[1]); count=len(ij)
            L=count*k//rem; U=(count*k+rem-1)//rem; low+=L
            node=('p',pat);G.add_node(node,demand=L)
            G.add_edge(node,'sink',capacity=U-L,weight=0)
            for i,j in ij: G.add_edge(('f',i),node,capacity=1,weight=0)
        G.add_node('sink',demand=W-low)
        _,flow=nx.network_simplex(G)
        seen=set()
        for pat,ij in by_pattern.items():
            for i,j in ij:
                if i not in seen and flow[('f',i)].get(('p',pat),0):
                    blocks[i][j][1].append(v);seen.add(i)
        assert len(seen)==W
    parts=[[tuple(vs) for h,vs in row] for row in blocks]
    all_blocks=Counter(B for row in parts for B in row)
    for row in parts:
        assert sorted(v for B in row for v in B)==list(range(n))
    for h,total in multiplicities.items():
        lo=total//comb(n,h); hi=ceil(F(total,comb(n,h)))
        assert all(lo<=all_blocks[B]<=hi for B in combinations(range(n),h))
    return parts

def assign_missing(n,target):
    """Choose one missing pair of every triple, with prescribed balanced counts."""
    G=nx.DiGraph();M=comb(n,3)
    for T in combinations(range(n),3):
        G.add_edge('source',('t',T),capacity=1)
        for e in combinations(T,2): G.add_edge(('t',T),('e',e),capacity=1)
    for e,m in target.items(): G.add_edge(('e',e),'sink',capacity=m)
    value,flow=nx.maximum_flow(G,'source','sink')
    assert value==M
    return {T: next(e for e in combinations(T,2) if flow[('t',T)][('e',e)])
            for T in combinations(range(n),3)}

def construct(n,s,d):
    eps=F(d,s);assert eps<=top(n)
    W=phi(n,eps)*s; assert W.denominator==1;W=int(W)
    M=comb(n,3);N=comb(n,2)
    if n%2==0:
        assert d%2==0
        T=(d//2)*M; tmax=2*(n//6); assert T%2==0 and T<=W*tmax
        rows=[]
        for i in range(W):
            x=min(T,tmax);T-=x;rows.append([3]*x+[2]*((n-3*x)//2))
        assert T==0
    else:
        T=((d+1)//2)*M;assert T<=W
        rows=[[3]+[2]*((n-3)//2) for _ in range(T)]
        rows += [[1]+[2]*((n-1)//2) for _ in range(W-T)]
    parts=fair_partitions(n,rows)
    missing={}
    if n%2 and d%2:
        pair_counts=Counter(B for row in parts for B in row if len(B)==2)
        targets={e:pair_counts[e]+((d+1)//2)*(n-2)-s for e in combinations(range(n),2)}
        assert min(targets.values())>=0 and sum(targets.values())==M
        missing=assign_missing(n,targets)
    path_seen=set();edge_counts=Counter();loss=Counter()
    for row in parts:
        for B in row:
            if len(B)==3:
                edges=list(combinations(B,2))
                if B in missing and B not in path_seen:
                    edges.remove(missing[B]);path_seen.add(B)
                edge_counts.update(edges);loss[B]+=len(edges)-1
            elif len(B)==2: edge_counts[B]+=1
    assert len(parts)==W and all(edge_counts[e]==s for e in combinations(range(n),2))
    assert all(loss[T]==d for T in combinations(range(n),3))
    return W

def main():
    cases=0
    for n in range(3,13):
        for d in [0,1,2,3,4]:
            if d and top(n)==0: continue
            if n%2==0 and d%2: continue
            if n%2 and n*(n-2)*d%3: continue
            s=max(1,ceil(F(d,1)/top(n))) if top(n)>0 else 1
            if n%2:
                while phi(n,F(d,s))*s<((d+1)//2)*comb(n,3): s+=1
            W=construct(n,s,d);cases+=1
            print('construct',n,s,d,W,flush=True)
    for n in range(3,51):
        for eps in [F(0),top(n)/2,top(n)]:
            assert optimum(n,3,3-eps)==phi(n,eps),(n,eps)
    print('PASS',cases,'constructions and',48*3,'fractional formula comparisons')

if __name__=='__main__': main()
