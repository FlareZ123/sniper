#!/usr/bin/env python3
"""Seeded affine graph algorithm for 2D right-angle flag orthant hulls.
Input compatible with rational_skeleton10.py: vertices, edges, points.
[] is O; [v,r] is a ray point; [u,v,a,b] is a positive quadrant point.
All coordinates are exact integers or rational strings, not floats.
The positive-ray outer/inner radii are computed without repeated pair scans.
"""
from fractions import Fraction as Q
from itertools import combinations
from collections import deque
import json, random, argparse


def q(x):
    if isinstance(x, float):
        raise ValueError('use integer or rational string coordinates')
    return Q(x)


def oriented(p):
    u,v,a,b = p
    return ((u,v,a,b),(v,u,b,a))


def route(p, q0, adj):
    """Unique short unfolded route between two interior inputs, or None.
    Return positive crossed rays and reciprocal radii; [] for same sector.
    """
    if {p[0],p[1]} == {q0[0],q0[1]}:
        return []
    found=[]
    for e,v,a,b in oriented(p):
        for w,u,c,d in oriented(q0):
            if e==w and v!=u:
                found.append([(e,(b+d)/(a*d+b*c))])
            elif e!=w and w in adj[e] and v!=w and u!=e:
                delta=a*c-b*d
                if delta>0:
                    found.append([(e,(b+c)/delta),(w,(a+d)/delta)])
    assert len(found)<=1, (p,q0,found)
    return found[0] if found else None


class AffineHull:
    def __init__(self,n,edges,points):
        if not isinstance(n,int) or n<0:
            raise ValueError('bad vertex count')
        self.n=n
        self.adj=[set() for _ in range(n)]
        for u,v in edges:
            if not (0<=u<n and 0<=v<n and u!=v):
                raise ValueError('bad edge')
            self.adj[u].add(v); self.adj[v].add(u)
        for u in range(n):
            for v in self.adj[u]:
                if self.adj[u]&self.adj[v]:
                    raise ValueError('link must be triangle-free')
        self.ray=[[] for _ in range(n)]
        self.const=[[] for _ in range(n)]
        self.interior=[]
        self.apex=False
        for p in points:
            if not p:
                self.apex=True
            elif len(p)==2:
                v,r=p; r=q(r)
                if not (0<=v<n and r>=0): raise ValueError('bad ray point')
                if r: self.ray[v].append(1/r)
                else: self.apex=True
            elif len(p)==4:
                u,v,a,b=p; a=q(a); b=q(b)
                if not (0<=u<n and v in self.adj[u] and a>=0 and b>=0):
                    raise ValueError('bad quadrant point')
                if a and b: self.interior.append((u,v,a,b))
                elif a: self.ray[u].append(1/a)
                elif b: self.ray[v].append(1/b)
                else: self.apex=True
            else: raise ValueError('bad point')
        self.arcs=[[] for _ in range(n)]  # outgoing (target,a,b)
        for p in self.interior:
            for e,v,a,b in oriented(p):
                for w in self.adj[e]-{v}:
                    self.arcs[w].append((e,a,b))
        for p,q0 in combinations(self.interior,2):
            cs=route(p,q0,self.adj)
            if cs is None: self.apex=True
            else:
                for e,y in cs: self.const[e].append(y)
        self.seeds=[r+c for r,c in zip(self.ray,self.const)]
        self.active={v for v in range(n) if self.seeds[v]}
        fifo=deque(self.active)
        while fifo:
            w=fifo.popleft()
            for e,a,b in self.arcs[w]:
                if e not in self.active:
                    self.active.add(e); fifo.append(e)
        # Every active ray has a positive actual representative, and all
        # refined direction vertices are precisely the input dirs plus these.
        # With >=3 active rays, triangle-freeness forces an antipodal pair.
        if len(self.active)>=3: self.apex=True
        if not self.apex:
            if any(w not in self.adj[e] for e,w in combinations(self.active,2)):
                self.apex=True
            for w in self.active:
                for u,v,a,b in self.interior:
                    if w not in (u,v) and w not in self.adj[u] and w not in self.adj[v]:
                        self.apex=True
        # If all pairs of refined vertices are short, no cycle can occur:
        # any cycle contains >=4 original rays. The support tree has diameter
        # realized at its vertices < pi; its positive cone is convex.

    @staticmethod
    def value(a,b,y):
        return (1+b*y)/a

    def init(self,seeds,choose):
        return [choose(s) if s else None for s in seeds]

    def relax(self,ys,choose,include_const=False):
        zs=list(ys)
        def add(e,y):
            zs[e]=y if zs[e] is None else choose(zs[e],y)
        if include_const:
            for e,cs in enumerate(self.const):
                for y in cs: add(e,y)
        for w,y in enumerate(ys):
            if y is None: continue
            for e,a,b in self.arcs[w]:
                add(e,self.value(a,b,y))
        return zs

    def solve_type(self,choose):
        ys=self.init(self.seeds,choose)
        for _ in range(max(0,len(self.active)-1)):
            nxt=self.relax(ys,choose)
            if nxt==ys: break
            ys=nxt
        assert self.relax(ys,choose)==ys
        assert {i for i,y in enumerate(ys) if y is not None}==self.active
        return ys

    def original_rounds(self):
        """Exact extrema at every original skeleton round; first pruning of
        nonextremal original ray inputs is represented only by the caller.
        """
        outer=self.init(self.ray,min)
        inner=None if self.apex else self.init(self.ray,max)
        states=[(outer,inner)]
        for i in range(len(self.active)+1):
            no=self.relax(outer,min,True)
            ni=None if self.apex else self.relax(inner,max,True)
            if (no,ni)==(outer,inner): return states
            outer,inner=no,ni; states.append((outer,inner))
        raise AssertionError('not stabilized by active-ray bound')

    def simple_path_extremum(self,choose):
        """Exhaustive independent diagnostic for small instances only."""
        ys=[None]*self.n
        def visit(w,y,seen):
            ys[w]=y if ys[w] is None else choose(ys[w],y)
            for e,a,b in self.arcs[w]:
                if e not in seen:
                    visit(e,self.value(a,b,y),seen|{e})
        for v,cs in enumerate(self.seeds):
            for y in cs: visit(v,y,{v})
        return ys

    def output(self):
        outer=self.solve_type(min)
        inner=[None]*self.n if self.apex else self.solve_type(max)
        rays={}
        for v in sorted(self.active):
            rays[str(v)]=[str(0 if self.apex else 1/inner[v]),str(1/outer[v])]
        return {'apex':self.apex,'active_rays':len(self.active),'radii':rays}


def lower_example(n):
    assert n>=1
    # e_0,...,e_(n-1), two leaves at e_0, one at every other e_i.
    edges=[(i,i+1) for i in range(n-1)]+[(0,n),(0,n+1)]
    points=[[],[0,n,1,1],[0,n+1,1,1]]
    for i in range(1,n):
        edges.append((i,n+1+i)); points.append([i,n+1+i,1,1])
    return AffineHull(2*n+1,edges,points)


def self_test(seed=94,trials=500):
    for n in range(1,81):
        h=lower_example(n)
        assert h.apex and h.active==set(range(n))
        states=h.original_rounds()
        assert len(states)==n+1,(n,len(states))
        for k,(outer,inner) in enumerate(states):
            assert inner is None
            assert outer==[Q(i+1) if i<k else None for i in range(n)]+[None]*(n+1)
        assert h.solve_type(min)==states[-1][0]
    rng=random.Random(seed)
    no_apex=0; max_round=0
    for _ in range(trials):
        n=rng.randrange(1,9)
        es=list(combinations(range(n),2)); rng.shuffle(es)
        adj=[set() for _ in range(n)]; edges=[]
        for u,v in es:
            if rng.random()<.45 and not adj[u]&adj[v]:
                adj[u].add(v); adj[v].add(u); edges.append((u,v))
        points=[]
        for j in range(rng.randrange(0,8)):
            if edges and rng.random()<.65:
                u,v=rng.choice(edges)
                points.append([u,v,str(Q(rng.randrange(1,8),rng.randrange(1,5))),str(Q(rng.randrange(1,8),rng.randrange(1,5)))])
            else: points.append([rng.randrange(n),str(Q(rng.randrange(1,8),rng.randrange(1,5)))])
        if rng.random()<.1: points.append([])
        h=AffineHull(n,edges,points)
        states=h.original_rounds(); max_round=max(max_round,len(states)-1)
        assert len(states)-1<=len(h.active)
        assert h.solve_type(min)==h.simple_path_extremum(min)==states[-1][0]
        if not h.apex:
            no_apex+=1
            assert len(h.active)<=2
            assert h.solve_type(max)==h.simple_path_extremum(max)==states[-1][1]
    print(f'PASS: exact lower family N=1..80, all round states; {trials} random triangle-free instances vs exhaustive simple paths; no-apex {no_apex}; max random rounds {max_round}')


if __name__=='__main__':
    ap=argparse.ArgumentParser(); ap.add_argument('input',nargs='?'); ap.add_argument('--self-test',action='store_true')
    args=ap.parse_args()
    if args.self_test: self_test()
    else:
        import sys
        data=json.load(open(args.input)) if args.input else json.load(sys.stdin)
        h=AffineHull(data['vertices'],data['edges'],data['points'])
        print(json.dumps(h.output(),indent=2))
