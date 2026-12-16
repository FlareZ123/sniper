#!/usr/bin/env python3
"""Exact rational fixed matching-graph reembedding certificate.
Standard library and existing verify_overlap_repair_agent14.py only.
"""
from collections import defaultdict, Counter
from fractions import Fraction
from math import gcd,lcm
from itertools import combinations, product
from verify_overlap_repair_agent14 import figure, matching

CERTIFICATES = {'5:1:1': {'signs': [[3, [-1, -17, -4], [0, -12, -4], 'x'], [1, [-3, 1, 2], [-3, 2, 2], 'y'], [4, [4, 0, 0], [4, 6, 1], 'z']], 'pairs': []}, '5:1:2': {'signs': [[3, [-1, -17, -4], [0, -12, -4], 'x'], [1, [0, -17, -1], [0, -16, -1], 'y'], [4, [4, 0, 0], [4, 6, 1], 'z']], 'pairs': [[[-3, -22, -4], [-3, -18, -4]]]}, '5:2:3': {'signs': [[3, [0, 10, -1], [1, 15, -1], 'x'], [1, [1, -11, -3], [1, -10, -3], 'y'], [4, [4, 0, 0], [4, 6, 1], 'z']], 'pairs': [[[3, 18, 1], [3, 21, 1]]]}, '5:3:4': {'signs': [[3, [0, 10, -1], [1, 15, -1], 'x'], [1, [1, -11, -3], [1, -10, -3], 'y'], [4, [4, 0, 0], [4, 6, 1], 'z']], 'pairs': [[[3, 1, -2], [3, 3, -2]]]}, '5:4:5': {'signs': [[3, [0, 10, -1], [1, 15, -1], 'x'], [1, [-1, 18, 1], [-1, 19, 1], 'y'], [2, [4, 15, 0], [4, 15, 1], 'z'], [2, [3, 0, -1], [3, 0, 0], 'z'], [4, [4, 0, 0], [4, 6, 1], 'z']], 'pairs': [[[-3, -18, -4], [-3, -18, -2]], [[3, 5, -1], [3, 5, 1]], [[3, 13, 1], [3, 14, 1]]]}, '6:1:1': {'signs': [[3, [-1, 21, 0], [0, 27, 0], 'x'], [3, [0, 8, 5], [1, 14, 5], 'x'], [0, [1, 14, 2], [2, 14, 2], 'x'], [3, [1, 13, 1], [2, 19, 1], 'x'], [1, [-3, -25, 0], [-3, -24, 0], 'y'], [1, [-1, 14, 2], [-1, 15, 2], 'y'], [2, [3, 0, 0], [3, 0, 1], 'z']], 'pairs': []}, '6:1:2': {'signs': [[3, [1, -7, -2], [2, -1, -2], 'x'], [3, [2, -6, -1], [3, 0, -1], 'x'], [1, [3, -7, -4], [3, -6, -4], 'y'], [1, [-1, -9, -3], [-1, -8, -3], 'y'], [2, [3, 0, 0], [3, 0, 1], 'z']], 'pairs': [[[-3, -31, -5], [-3, -26, -5]], [[-1, -31, -1], [-1, -26, -1]]]}, '6:2:3': {'signs': [[3, [-3, 3, 1], [-2, 9, 1], 'x'], [3, [2, 21, 3], [3, 27, 3], 'x'], [1, [3, 13, -2], [3, 14, -2], 'y'], [1, [-3, -11, -1], [-3, -10, -1], 'y'], [2, [3, 0, 0], [3, 0, 1], 'z']], 'pairs': [[[-3, -31, -4], [-3, -27, -4]], [[3, 27, 4], [3, 31, 4]]]}, '6:3:4': {'signs': [[3, [-3, 3, 1], [-2, 9, 1], 'x'], [3, [2, 21, 3], [3, 27, 3], 'x'], [1, [3, 13, -2], [3, 14, -2], 'y'], [1, [-3, -11, -1], [-3, -10, -1], 'y'], [2, [3, 0, 0], [3, 0, 1], 'z']], 'pairs': [[[-3, -24, -4], [-3, -21, -4]], [[3, 21, 4], [3, 24, 4]]]}, '6:4:5': {'signs': [[3, [2, 21, 3], [3, 27, 3], 'x'], [1, [-2, -13, 0], [-2, -12, 0], 'y'], [4, [3, 6, 0], [3, 13, 1], 'z'], [2, [3, 0, 0], [3, 0, 1], 'z']], 'pairs': [[[-4, -25, -4], [-4, -11, -2]], [[-4, -20, 0], [-4, -6, 2]], [[-3, -10, -1], [-3, -8, -1]]]}, '7:1:1': {'signs': [[3, [0, -28, 0], [1, -21, 0], 'x'], [3, [0, -21, -2], [1, -14, -2], 'x'], [1, [-4, -29, -1], [-4, -28, -1], 'y'], [1, [1, -15, 0], [1, -14, 0], 'y'], [1, [1, 15, 2], [1, 16, 2], 'y'], [2, [-1, 14, 2], [-1, 14, 3], 'z'], [2, [0, 23, 3], [0, 23, 4], 'z'], [2, [1, -14, -3], [1, -14, -2], 'z'], [4, [0, -15, -2], [0, -7, -1], 'z'], [4, [0, 7, 1], [0, 15, 2], 'z'], [2, [0, 30, 2], [0, 30, 3], 'z'], [2, [3, 6, -1], [3, 6, 0], 'z'], [2, [3, 0, 0], [3, 0, 1], 'z']], 'pairs': []}, '7:1:2': {'signs': [[3, [0, -28, 0], [1, -21, 0], 'x'], [1, [1, 28, 0], [1, 29, 0], 'y'], [2, [3, 0, 0], [3, 0, 1], 'z']], 'pairs': [[[-3, -36, -5], [-3, -30, -5]]]}, '7:2:3': {'signs': [[3, [-3, 3, 1], [-2, 10, 1], 'x'], [1, [-4, -5, 2], [-4, -4, 2], 'y'], [1, [-3, 0, 1], [-3, 1, 1], 'y'], [2, [3, 0, 0], [3, 0, 1], 'z']], 'pairs': [[[-3, -36, -4], [-3, -31, -4]], [[3, -1, 1], [3, 4, 1]]]}, '7:3:4': {'signs': [[3, [-3, 3, 1], [-2, 10, 1], 'x'], [1, [-4, -5, 2], [-4, -4, 2], 'y'], [1, [-3, 0, 1], [-3, 1, 1], 'y'], [2, [3, 0, 0], [3, 0, 1], 'z']], 'pairs': [[[-3, -28, -4], [-3, -24, -4]], [[3, 0, 1], [3, 4, 1]]]}, '7:4:5': {'signs': [[3, [-3, 9, 2], [-2, 16, 2], 'x'], [1, [-3, 0, 1], [-3, 1, 1], 'y'], [4, [3, 13, -2], [3, 21, -1], 'z'], [4, [1, -5, 1], [1, 3, 2], 'z'], [2, [3, 0, 0], [3, 0, 1], 'z']], 'pairs': [[[-4, -29, -4], [-4, -13, -2]], [[0, -17, 1], [0, -4, 3]], [[-3, -12, -2], [-3, -9, -2]], [[-3, -12, -1], [-3, -9, -1]]]}}

def add_scaled(a, b, scale):
    out = a.copy()
    for key, v in b.items():
        n = out.get(key, 0) + scale*v
        if n:
            out[key] = n
        else:
            out.pop(key, None)
    return out

def diff(a,b):
    return add_scaled({a: Fraction(1)}, {b: Fraction(1)}, -1)

class LinearSystem:
    """Triangular elimination, with formal RHS in the selected signs."""
    def __init__(self):
        self.pivots = {}
        self.conditions = []

    def reduce(self, lhs, rhs):
        lhs, rhs = lhs.copy(), rhs.copy()
        for key in sorted(self.pivots):
            v = lhs.get(key, 0)
            if v:
                pl, pr = self.pivots[key]
                lhs = add_scaled(lhs, pl, -v)
                rhs = add_scaled(rhs, pr, -v)
        return lhs, rhs

    def insert(self, lhs, rhs):
        lhs, rhs = self.reduce(lhs, rhs)
        if not lhs:
            if rhs:
                self.conditions.append(rhs)
            return
        k = min(lhs)
        v = lhs[k]
        self.pivots[k] = ({i: n/v for i,n in lhs.items()},
                          {i: n/v for i,n in rhs.items()})

    def forced_difference(self, a, b):
        lhs, rhs = self.reduce(diff(a,b), {})
        return None if lhs else rhs

def component_map(S, edges, omitted):
    adj = defaultdict(list)
    for i, pairs in enumerate(edges):
        if i not in omitted:
            for v,w in pairs:
                adj[v].append(w)
                adj[w].append(v)
    component = {}
    count = 0
    for v in sorted(S):
        if v in component:
            continue
        stack = [v]
        component[v] = count
        for w in stack:
            for q in adj[w]:
                if q not in component:
                    component[q] = count
                    stack.append(q)
        count += 1
    return component,count

def source_graph(seed):
    S = figure(seed)
    directions = [(1,0,0),(0,1,0),(0,0,1),(1,seed,0),(0,seed+1,1)]
    edges = [matching(S,d) for d in directions]
    maps = [component_map(S,edges,omit) for omit in ({0,3},{1,3,4},{2,4})]
    coordinates = {v: tuple((a,comp[v]) for a,(comp,n) in enumerate(maps)) for v in S}
    return S,edges,coordinates,tuple(n for comp,n in maps)

def value(row, signs):
    return sum(coeff*signs[i] for i,coeff in row.items())

def verify_case(seed,b,c,cert,graph):
    S,edges,coords,sizes = graph
    L = LinearSystem()
    for i,slope,axis in [(3,b,0),(4,c,2)]:
        for v,w in edges[i]:
            lhs = add_scaled(diff(coords[w][1],coords[v][1]),
                             diff(coords[w][axis],coords[v][axis]),-slope)
            L.insert(lhs,{})
    edge_sets = [set(pairs) for pairs in edges]
    for j,(i,v,w,kind) in enumerate(cert['signs']):
        v,w = tuple(v),tuple(w)
        assert (v,w) in edge_sets[i], (seed,i,v,w)
        axis = 'xyz'.index(kind)
        assert (i in (0,3) and axis==0 or i==1 and axis==1 or i in (2,4) and axis==2)
        L.insert(diff(coords[w][axis],coords[v][axis]),{j:Fraction(1)})
    differences=[]
    for v,w in cert['pairs']:
        v,w=tuple(v),tuple(w)
        assert v in S and w in S and v!=w
        differences.append([L.forced_difference(a,d) for a,d in zip(coords[v],coords[w])])
    counts=Counter()
    for signs in product((-1,1), repeat=len(cert['signs'])):
        if any(value(row,signs) for row in L.conditions):
            counts['inconsistent'] += 1
            continue
        for i,forms in enumerate(differences,1):
            if all(row is not None and value(row,signs)==0 for row in forms):
                counts[f'collision{i}'] += 1
                break
        else:
            raise AssertionError(('unexcluded sign assignment',seed,b,c,signs))
    print(f'{seed} -> ({b},{c}): components {sizes}; {len(cert["signs"])} signs, '
          f'{len(cert["pairs"])} pairs, {dict(counts)} PASS')
    return sum(counts.values())

def normalize(t):
    den = lcm(*(x.denominator for x in t))
    a = tuple(int(x*den) for x in t)
    g = gcd(*a)
    if g:
        a = tuple(x//g for x in a)
    if next((x for x in a if x),0) < 0:
        a = tuple(-x for x in a)
    return a

def verify_adjacent(seed, graph):
    # Rescale x'=b*x,z'=c*z,y'=y. Coupling rows are slope-independent.
    S,edges,coords,sizes = graph
    L = LinearSystem()
    for i,axis in [(3,0),(4,2)]:
        for v,w in edges[i]:
            L.insert(add_scaled(diff(coords[w][1],coords[v][1]),
                                diff(coords[w][axis],coords[v][axis]),-1),{})
    cert = CERTIFICATES[f'{seed}:1:1']
    kinds = []
    for j,(i,v,w,kind) in enumerate(cert['signs']):
        v,w = tuple(v),tuple(w)
        axis = 'xyz'.index(kind)
        assert (v,w) in set(edges[i])
        assert (i in (0,3) and axis==0 or i==1 and axis==1 or i in (2,4) and axis==2)
        L.insert(diff(coords[w][axis],coords[v][axis]),{j:Fraction(1)})
        kinds.append({'x':0,'z':1,'y':2}[kind])
    counts = Counter()
    for signs in product((-1,1), repeat=len(kinds)):
        rows = set()
        for row in L.conditions:
            t = [Fraction(0)]*3
            for j,k in row.items():
                t[kinds[j]] += k*signs[j]
            rows.add(normalize(t))
        if any(A>=0 and B>=0 and A+B+C>0 for A,B,C in rows):
            counts['impossible'] += 1
        elif any(t in {(1,-1,1),(1,-1,-1)} for t in rows):
            counts['adjacent'] += 1
        else:
            raise AssertionError(('nonadjacent not excluded',seed,signs,rows))
    print(seed, 'parametric necessity',dict(counts),'PASS')

def verify_positive_lift(seed, graph):
    S,edges,coords,sizes=graph
    adj=defaultdict(list)
    for i,pairs in enumerate(edges):
        for v,w in pairs:
            k=int(i in (3,4))
            adj[v].append((w,k));adj[w].append((v,-k))
    h={};components=0
    for v in sorted(S):
        if v in h:continue
        components+=1;h[v]=0;queue=[v]
        for w in queue:
            for q,k in adj[w]:
                if q in h:assert h[q]==h[w]+k
                else:h[q]=h[w]+k;queue.append(q)
    assert components==1
    groups=defaultdict(list)
    for v in S:groups[(v[0],v[2])].append(v)
    roots=set()
    for group in groups.values():
        for v,w in combinations(group,2):
            d=h[v]-h[w];r=w[1]-v[1]
            if d and r%d==0:roots.add(seed+r//d)
    assert roots==set(range(-6,5)),(seed,roots)
    for b in (5,6,7,30):
        T={(x,y+(b-seed)*h[(x,y,z)],z) for x,y,z in S}
        assert len(T)==len(S)
        for d in [(1,0,0),(0,1,0),(0,0,1),(1,b,0),(0,b+1,1)]:
            assert len(matching(T,d))*2==len(T)
    print(seed,'positive lift exact collision roots',sorted(roots),'PASS')

def main():
    total=0
    for seed in (5,6,7):
        graph=source_graph(seed)
        verify_adjacent(seed,graph)
        verify_positive_lift(seed,graph)
        for b,c in ((1,1),(1,2),(2,3),(3,4),(4,5)):
            key=f'{seed}:{b}:{c}'
            total+=verify_case(seed,b,c,CERTIFICATES[key],graph)
    print('15 exact cases;',total,'sign assignments PASS')
if __name__=='__main__':
    main()
