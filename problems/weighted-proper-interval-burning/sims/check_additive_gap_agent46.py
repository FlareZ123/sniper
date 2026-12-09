#!/usr/bin/env python3
"""Finite diagnostics for the additive-gap reduction; not the universal proof."""
from itertools import product
import random, heapq


def construct(formula, C):
    L, R = 3*C+1, 4*C+1
    m = len(formula)
    variables = sorted({abs(lit) for clause in formula for lit in clause})
    M, V, T = L*m, L*len(variables), 3*L*m*R
    low, B = T+V, 2*T+V
    W = B+C+1
    layers, weights, gadgets = [], [], []
    def layer(size, w):
        ids = list(range(len(weights), len(weights)+size))
        weights.extend([w]*size)
        layers.append(ids)
        return ids
    for copy in range(L):
        for v in variables:
            pairs, markers = [], [layer(1,W)]
            occ = [(copy*m+j, lit>0) for j, clause in enumerate(formula)
                   for lit in clause if abs(lit)==v for _ in range(R)]
            for i,(j,sign) in enumerate(occ):
                lo, hi = low+3*R*j, low+3*R*j+R
                a = layer(1,lo if sign else hi)[0]
                markers.append(layer(2,W))
                b = layer(1,hi if sign else lo)[0]
                markers.append(layer(1 if i+1==len(occ) else 2,W))
                pairs.append((a,b,j))
            gadgets.append((v,pairs,markers))
    N=len(weights)
    assert N==6*T
    adj=[set() for _ in weights]
    for i,ids in enumerate(layers):
        for u in ids:
            adj[u].update(x for x in ids if x!=u)
            if i: adj[u].update(layers[i-1])
            if i+1<len(layers): adj[u].update(layers[i+1])
    assert max(map(len,adj))<=4
    assert max(len(a)+len(b) for a,b in zip(layers,layers[1:]))<=3
    assert all(v in adj[u] for v,neigh in enumerate(adj) for u in neigh)
    return B,T,V,R,M,low,W,weights,adj,gadgets


def witness(formula,C,truth):
    B,T,V,R,M,low,W,weights,adj,gadgets=construct(formula,C)
    active=[[] for _ in range(M)]
    rest=[]
    for v,pairs,markers in gadgets:
        val=truth[v]
        for a,b,j in pairs:
            active[j].append(a if val else b)
            rest.append(b if val else a)
        rest.extend(markers[-1] if val else markers[0])
    assert len(rest)==low
    assigned=list(zip(rest,range(low)))
    for j,ids in enumerate(active):
        ids.sort(key=lambda i: weights[i])
        for i,r in zip(ids,range(low+3*R*j,low+3*R*(j+1))):
            assert weights[i]<=r
            assigned.append((i,r))
    assert len(assigned)==B and len(set(r for _,r in assigned))==B
    # Simulate earliest arrival, in a directed graph with departure cost.
    dist=[B+1]*len(weights)
    heap=[]
    for i,r in assigned:
        t=B-r
        assert dist[i]==B+1
        dist[i]=t
        heapq.heappush(heap,(t,i))
    while heap:
        t,i=heapq.heappop(heap)
        if t!=dist[i]: continue
        for j in adj[i]:
            d=t+weights[i]
            if d<dist[j] and d<=B:
                dist[j]=d; heapq.heappush(heap,(d,j))
    assert max(dist)<=B
    # Each scheduled source is unburned earlier than its assigned time.
    assert all(dist[i]==B-r for i,r in assigned)
    return len(weights)


def defects(bits):
    A=sum(bits)
    Q=sum(not(a or b) for a,b in zip(bits,bits[1:]))
    Z=sum(a and b for a,b in zip(bits,bits[1:]))
    P=2*Q+int(not bits[0])+int(not bits[-1])
    D=sum(not(a or b) for a,b in zip(bits[::2],bits[1::2]))
    assert P+2*A==len(bits)+1+Q+Z
    assert D<=Q
    if Q+Z==0:
        assert all(a==bits[0] and b!=a for a,b in zip(bits[::2],bits[1::2]))
    return A,P,Q,Z


def exact_small(formula,C,budget):
    B,T,V,R,M,low,W,weights,adj,gadgets=construct(formula,C)
    assert 2*T<=20
    connectors=[i for v,pairs,markers in gadgets for a,b,j in pairs for i in (a,b)]
    for bits in product((False,True),repeat=2*T):
        P=0; pos=0
        for v,pairs,markers in gadgets:
            k=2*len(pairs)
            P+=defects(bits[pos:pos+k])[1]
            pos+=k
        if 2*T+P>budget: continue
        # Assign active demands to largest available radii. Remaining
        # sources may become active as well, which can only help coverage.
        demands=sorted((weights[i] for i,b in zip(connectors,bits) if b),reverse=True)
        if all(d<=budget-1-j for j,d in enumerate(demands)):
            return True
    return False


def main():
    count=0
    for t in range(1,10):
        for bits in product((False,True),repeat=2*t):
            defects(bits); count+=1
    rng=random.Random(46)
    vertices=0
    for _ in range(100):
        n=rng.randrange(1,8); m=rng.randrange(1,8); C=rng.randrange(4)
        truth={i:rng.choice((False,True)) for i in range(1,n+1)}
        formula=[]
        for j in range(m):
            cl=[rng.choice((-1,1))*rng.randrange(1,n+1) for _ in range(3)]
            if not any(truth[abs(x)]==(x>0) for x in cl): cl[0]*=-1
            formula.append(cl)
        vertices+=witness(formula,C,truth)
    sat=[(1,1,1),(1,-1,-1)]
    unsat=[(1,1,1),(-1,-1,-1)]
    B=construct(sat,0)[0]
    assert exact_small(sat,0,B) and not exact_small(sat,0,B-1)
    assert not exact_small(unsat,0,B)
    print(f'PASS {count} local masks; 100 constructed satisfiable schedules ({vertices} vertices); 3 exact small gap tests')

if __name__=='__main__': main()
