#!/usr/bin/env python3
"""Exact geodesic hulls in finite 2D right-angle flag orthant complexes.

Input JSON: {"vertices": n, "edges": [[u,v],...], "points": [[],
[u,r], [u,v,x,y], ...]}. [] is the apex; [u,r] is a point on ray u;
[u,v,x,y] is x*e_u+y*e_v in a quadrant. Use integer or string rational
coordinates (not floating-point JSON numbers). Vertices are 0,...,n-1.
Output: apex flag, stabilized original ray endpoints, and cell polygons.
The algorithm uses only rational arithmetic and a polynomial round bound.
"""
from fractions import Fraction as Q
from itertools import combinations
import argparse
import json
import random


def det(a,b):
    return a[0]*b[1]-a[1]*b[0]


def rot(a):
    return -a[1],a[0]


def linear(a,b,x,y):
    return x*a[0]+y*b[0],x*a[1]+y*b[1]


def rat(x):
    if isinstance(x,float):
        raise ValueError('use rational strings rather than JSON floats')
    return Q(x)


def hull2(points):
    pts=sorted(set(points))
    if len(pts)<=1:
        return pts
    def cross(a,b,c):
        return det((b[0]-a[0],b[1]-a[1]),(c[0]-a[0],c[1]-a[1]))
    def chain(p):
        s=[]
        for a in p:
            while len(s)>=2 and cross(s[-2],s[-1],a)<=0:
                s.pop()
            s.append(a)
        return s
    return chain(pts)[:-1]+chain(reversed(pts))[:-1]


class OrthantHull:
    def __init__(self,n,edges,points):
        if not isinstance(n,int) or n<0:
            raise ValueError('invalid number of rays')
        self.n=n
        self.edges=set()
        self.adj=[set() for _ in range(n)]
        for u,v in edges:
            if not (0<=u<n and 0<=v<n and u!=v):
                raise ValueError('invalid edge')
            u,v=sorted((u,v))
            self.edges.add((u,v)); self.adj[u].add(v); self.adj[v].add(u)
        if any(self.adj[u]&self.adj[v] for u,v in self.edges):
            raise ValueError('triangle in link: not a 2D flag orthant complex')
        self.direction=[('r',u) for u in range(n)]
        self.ids={d:i for i,d in enumerate(self.direction)}
        self.initial={}
        self.apex_input=False
        for p in points:
            if not p:
                self.apex_input=True; continue
            if len(p)==2:
                u,r=p; r=rat(r)
                if not 0<=u<n or r<0: raise ValueError('invalid ray point')
                if r==0: self.apex_input=True; continue
                k=u; z=1/r
            elif len(p)==4:
                u,v,x,y=p; x=rat(x); y=rat(y)
                if u>v: u,v,x,y=v,u,y,x
                if (u,v) not in self.edges or min(x,y)<0:
                    raise ValueError('invalid quadrant point')
                if x==0 and y==0: self.apex_input=True; continue
                if x==0: k=v; z=1/y
                elif y==0: k=u; z=1/x
                else:
                    d=('i',u,v,y/x)
                    if d not in self.ids:
                        self.ids[d]=len(self.direction); self.direction.append(d)
                    k=self.ids[d]; z=1/x
            else: raise ValueError('invalid point')
            self.initial.setdefault(k,set()).add(z)
        self.routes={}
        for u,v in combinations(range(len(self.direction)),2):
            route=self.short_route(u,v)
            if route is not None: self.routes[u,v]=route
        self.support=self.find_support()
        self.apex=self.has_apex()

    def sides(self,k):
        d=self.direction[k]
        return (d[1],) if k<self.n else (d[1],d[2])

    def vector(self,k,axes):
        d=self.direction[k]
        return axes[d[1]] if k<self.n else linear(axes[d[1]],axes[d[2]],1,d[3])

    def short_route(self,u,v):
        """None if angle >= pi; otherwise tuple of crossed original rays and
        fixed positive coefficients. A same-quadrant chord crosses no ray."""
        su,sv=self.sides(u),self.sides(v)
        union=set(su)|set(sv)
        if len(union)==2 and tuple(sorted(union)) in self.edges:
            return ()
        found=[]
        for a in su:
            for b in sv:
                if a==b: seq=(a,)
                elif b in self.adj[a]: seq=(a,b)
                else: continue
                # Exclude an angular reversal into the endpoint sector.
                if len(seq)==2:
                    if u>=self.n and b in su: continue
                    if v>=self.n and a in sv: continue
                if u>=self.n and v>=self.n and len(seq)==1 and su==sv:
                    continue
                # Every nonbacktracking candidate uses at most 3 quadrants.
                axes={}
                if u<self.n:
                    axes[a]=(1,0)
                else:
                    axes[a]=(0,1); axes[next(r for r in su if r!=a)]=(1,0)
                if len(seq)==2:
                    axes[b]=rot(axes[a])
                if v>=self.n:
                    last=next(r for r in sv if r!=b)
                    if last in axes and axes[last]!=rot(axes[b]):
                        # A short path cannot revisit an earlier direction.
                        continue
                    axes[last]=rot(axes[b])
                x,y=self.vector(u,axes),self.vector(v,axes)
                delta=det(x,y)
                if delta<=0: continue
                entries=[]
                for r in seq:
                    if r==u or r==v: continue
                    acoef,bcoef=Q(det(axes[r],y),delta),Q(det(x,axes[r]),delta)
                    assert min(acoef,bcoef)>0
                    entries.append((r,acoef,bcoef))
                found.append(tuple(entries))
        # Uniqueness of short paths in a triangle-free all-right link.
        assert len(found)<=1,(u,v,found)
        return found[0] if found else None

    def find_support(self):
        B=set(self.initial)
        while True:
            C=set(B)
            for u,v in combinations(sorted(B),2):
                path=self.routes.get((u,v))
                if path is not None: C.update(r for r,_,_ in path)
            if B==C: return B
            B=C

    def has_apex(self):
        if self.apex_input: return True
        B=self.support
        if any((u,v) not in self.routes for u,v in combinations(sorted(B),2)):
            return True
        # All input-refined interior vertices are already in B. Detect cycles
        # in the induced refined link. A cycle contains two directions with
        # angular distance >= pi, even if its marked vertices are closer.
        parent={k:k for k in B}
        def root(k):
            while parent[k]!=k:
                parent[k]=parent[parent[k]]; k=parent[k]
            return k
        for u,v in self.edges:
            middle=sorted((i for i in range(self.n,len(self.direction))
                           if self.sides(i)==(u,v)),key=lambda i:self.direction[i][3])
            seq=[u]+middle+[v]
            for a,b in zip(seq,seq[1:]):
                if a not in B or b not in B: continue
                x,y=root(a),root(b)
                if x==y: return True
                parent[x]=y
        return False

    def prune(self,S):
        return {k:({min(vs)} if self.apex else {min(vs),max(vs)})
                    if k<self.n else set(vs) for k,vs in S.items()}

    def step(self,S):
        T={k:set(vs) for k,vs in S.items()}
        for u,v in combinations(sorted(S),2):
            path=self.routes.get((u,v))
            if path is None: continue
            for r,a,b in path:
                vals=T.setdefault(r,set())
                for x in S[u]:
                    for y in S[v]: vals.add(a*x+b*y)
        return self.prune(T)

    def solve(self):
        S={k:set(vs) for k,vs in self.initial.items()}
        bound=max(1,self.n if self.apex else 2*self.n)+1
        for i in range(bound+1):
            T=self.step(S)
            if T==S:
                return i,S
            S=T
        raise AssertionError('linear round bound exceeded')

    def polygons(self,S):
        result={}
        for u,v in sorted(self.edges):
            pts=[(Q(0),Q(0))] if self.apex else []
            pts.extend((1/z,Q(0)) for z in S.get(u,()))
            pts.extend((Q(0),1/z) for z in S.get(v,()))
            for k,vs in S.items():
                if k>=self.n and self.sides(k)==(u,v):
                    pts.extend((1/z,self.direction[k][3]/z) for z in vs)
            result[f'{u},{v}']=hull2(pts)
        return result

    def output(self):
        rounds,S=self.solve()
        return {'apex':self.apex,'rounds':rounds,
                'ray_radii':{str(k):[str(1/z) for z in sorted(vs,reverse=True)]
                             for k,vs in S.items() if k<self.n},
                'polygons':{k:[[str(x),str(y)] for x,y in vs]
                            for k,vs in self.polygons(S).items()}}


def self_test(seed=10,trials=300):
    # Flat quadrant, geodesic through a right-angle two-edge fan, square link,
    # and disconnected rays. No assertion relies on numerical approximations.
    a=OrthantHull(2,[(0,1)],[[0,1,1,1],[0,2],[1,2]])
    assert not a.apex and a.output()['polygons']['0,1']==[['0','2'],['2','0']]
    a=OrthantHull(3,[(0,1),(1,2)],[[0,1,1,1],[1,2,1,1]])
    assert not a.apex and a.output()['ray_radii']['1']==['1']
    a=OrthantHull(4,[(0,1),(1,2),(2,3),(3,0)],[[0,1],[2,1]])
    assert a.apex and a.output()['ray_radii']=={'0':['1'],'2':['1']}
    a=OrthantHull(2,[],[[0,1],[1,2]])
    assert a.apex
    # Independent route cross-check via exact symbolic angle sums over the
    # fully refined link. No trigonometry, no reuse of short_route logic.
    rng=random.Random(seed)
    max_rounds=0
    for _ in range(trials):
        n=rng.randrange(1,10)
        edges=[(u,v) for u in range(n//2) for v in range(n//2,n) if rng.random()<.45]
        points=[]
        for _ in range(rng.randrange(1,12)):
            if edges and rng.random()<.7:
                u,v=rng.choice(edges); points.append([u,v,rng.randrange(1,8),rng.randrange(1,8)])
            else: points.append([rng.randrange(n),rng.randrange(1,8)])
        h=OrthantHull(n,edges,points)
        adj=[[] for _ in h.direction]
        for u,v in edges:
            middle=sorted((k for k in range(n,len(h.direction)) if h.sides(k)==(u,v)),
                          key=lambda k:h.direction[k][3])
            seq=[u]+middle+[v]
            vec=[(1,0)]+[(1,h.direction[k][3]) for k in middle]+[(0,1)]
            for a,b,x,y in zip(seq,seq[1:],vec,vec[1:]):
                angle=(x[0]*y[0]+x[1]*y[1],det(x,y))
                adj[a].append((b,angle)); adj[b].append((a,angle))
        for u in range(len(adj)):
            found={u:()}
            stack=[(u,(1,0),())]
            while stack:
                a,(x,y),path=stack.pop()
                for b,(c,d) in adj[a]:
                    if b==u or b in path: continue
                    X,Y=x*c-y*d,x*d+y*c
                    if Y<=0: continue
                    new=path+(b,)
                    assert b not in found
                    found[b]=new
                    stack.append((b,(X,Y),new))
            for v in range(u+1,len(adj)):
                route=h.routes.get((u,v))
                assert (v in found)==(route is not None),(u,v,found,route)
                if route is not None:
                    assert [r for r,_,_ in route]==[r for r in found[v][:-1] if r<n]
        rounds,S=h.solve(); max_rounds=max(max_rounds,rounds)
        assert rounds<=max(1,n if h.apex else 2*n)
        assert h.step(S)==S
    print(f'PASS: four exact fixtures and {trials} random exact route/stabilization checks; max rounds {max_rounds}')


if __name__=='__main__':
    p=argparse.ArgumentParser(); p.add_argument('input',nargs='?'); p.add_argument('--self-test',action='store_true')
    args=p.parse_args()
    if args.self_test: self_test()
    else:
        if args.input:
            with open(args.input) as f: data=json.load(f)
        else:
            import sys
            data=json.load(sys.stdin)
        print(json.dumps(OrthantHull(data['vertices'],data['edges'],data['points']).output(),indent=2))
