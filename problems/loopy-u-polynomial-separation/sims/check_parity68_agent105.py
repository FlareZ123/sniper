#!/usr/bin/env python3
"""Exact modular certificate for the 68-vertex parity-graph construction.
No external libraries. Vertices 0..17 are terminals, 18..32 matchings,
33..47 duads, 48..67 triples. Red/blue vertex weights are 4,3 and
edge weights RR=2, BB=3, mixed=1. See the accompanying proof for the
alternating sum reduction and the 2^68 loopy-polynomial scaling.
"""
from itertools import combinations, permutations
from math import prod

BLOCKS = tuple(range(6))
DECOR = ((), ((0,1),), ((0,2),), ((1,2),), ((0,1),(0,2)), ((0,1),(0,2),(1,2)))
DUADS = tuple(combinations(BLOCKS,2))
TRIPLES = tuple(combinations(BLOCKS,3))

def parity(p):
    return sum(a>b for i,a in enumerate(p) for b in p[i+1:])%2

def matchings(v):
    if not v:
        yield ()
        return
    for b in v[1:]:
        for rest in matchings(tuple(i for i in v if i not in (v[0],b))):
            yield ((v[0],b),)+rest

MATCHINGS=tuple(matchings(BLOCKS))
PERMS=tuple((p,(-1)**parity(p)) for p in permutations(BLOCKS))

def sign(matching,trip):
    if not all(sum(x in trip for x in e)==1 for e in matching):
        return None
    partner = {x:y for a,b in matching for x,y in ((a,b),(b,a))}
    return parity(trip+tuple(partner[x] for x in trip))

def graph(side):
    edges=[]
    def add(a,b):
        assert a!=b
        edges.append(tuple(sorted((a,b))))
    for i,edges_i in enumerate(DECOR):
        for a,b in edges_i:
            add(3*i+a,3*i+b)
    for j,M in enumerate(MATCHINGS):
        for e in M:
            add(18+j,33+DUADS.index(e))
        for k,T in enumerate(TRIPLES):
            if sign(M,T)==side:
                add(18+j,48+k)
    for k,D in enumerate(DUADS):
        for i in D:
            for d in (0,1):add(33+k,3*i+d)
    for k,T in enumerate(TRIPLES):
        for i in T:
            for d in (0,2):add(48+k,3*i+d)
    assert len(edges)==len(set(edges))==293
    adj=[set() for _ in range(68)]
    for a,b in edges:
        adj[a].add(b);adj[b].add(a)
    seen={0};todo=[0]
    while todo:
        u=todo.pop()
        for v in adj[u]-seen:
            seen.add(v);todo.append(v)
    assert len(seen)==68
    assert all(len(adj[u]&set(range(18,33)))==3 for u in range(33,68))
    assert all(len(adj[u])==7 for u in range(18,33))
    return adj

def prepare(side):
    adj=graph(side)
    result=[]
    for u in range(33,68):
        tm=sum(1<<v for v in adj[u] if v<18)
        mm=sum(1<<(v-18) for v in adj[u] if 18<=v<33)
        assert mm.bit_count()==3
        assert len(adj[u])==tm.bit_count()+mm.bit_count()
        result.append((tm,mm.bit_count()+tm.bit_count(),[(r&mm).bit_count() for r in range(1<<15)]))
    return result

def edge_weight(c,e):
    x,y=(bool(c&(1<<i)) for i in e)
    return 2 if x and y else 3 if not x and not y else 1

def determinant(rows):
    # Full signed Leibniz expansion, over exact integers.
    return sum(s*prod(rows[i][p[i]] for i in BLOCKS) for p,s in PERMS)

def hub(C,prepared,p):
    red=sum(c<<(3*i) for i,c in enumerate(C))
    vertex=[pow(4,k,p)*pow(3,15-k,p)%p for k in range(16)]
    values=[vertex[r.bit_count()] for r in range(1<<15)]
    for tm,deg,counts in prepared:
        k=(red&tm).bit_count()
        weight=[(4*pow(2,k+h,p)+3*pow(3,deg-k-h,p))%p for h in range(4)]
        values=[x*weight[h]%p for x,h in zip(values,counts)]
    return sum(values)%p

def run(p,prepared):
    diff=0; report=[]
    for C in combinations(range(8),6):
        k=sum(c.bit_count() for c in C)
        rows=[[prod(edge_weight(c,e) for e in D) for D in DECOR] for c in C]
        d=determinant(rows)
        if d%p==0:continue
        plus=hub(C,prepared[0],p);minus=hub(C,prepared[1],p)
        term=pow(4,k,p)*pow(3,18-k,p)*d*(plus-minus)%p
        diff=(diff+term)%p
        report.append((C,d,plus,minus,term))
    print('mod',p,'profiles',len(report),'difference W',diff,'difference L',diff*pow(pow(2,68,p),-1,p)%p)
    for row in report:print(row)
    return diff

if __name__=='__main__':
    assert len(MATCHINGS)==15 and len(DUADS)==15 and len(TRIPLES)==20
    assert all(sum(sign(m,t)==s for t in TRIPLES)==4 for m in MATCHINGS for s in (0,1))
    assert all(sum(sign(m,t)==s for m in MATCHINGS)==3 for t in TRIPLES for s in (0,1))
    # Check parity transport for every matching, transversal and adjacent transposition;
    # these generate S_6. Nontransversals remain nontransversals.
    for a in range(5):
        def swap(i):return a+1 if i==a else a if i==a+1 else i
        for m in MATCHINGS:
            mm=tuple(tuple(sorted(map(swap,e))) for e in m)
            for t in TRIPLES:
                tt=tuple(sorted(map(swap,t)))
                s=sign(m,t)
                assert sign(mm,tt)==(None if s is None else 1-s)
    prepared=[prepare(0),prepare(1)]
    assert run(11,prepared)==8
    assert run(1000003,prepared)==770236
    print('PASS: simple connected graphs n=68, m=293; exact distinct loopy evaluations')
