#!/usr/bin/env python3
"""Independent exact finite diagnostics for A58's visibility-forest and
odd-height wedge reflection. Not a finite substitute for the universal proof.
Python standard library only; the fixed RNG seed is for stress examples.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from random import Random
import argparse

DIRS = [(1, 0), (1, 1), (0, 1), (-1, 0), (-1, -1), (0, -1)]
DIR = {d:i for i,d in enumerate(DIRS)}

def sub(a,b): return a[0]-b[0], a[1]-b[1]
def add(a,b): return a[0]+b[0], a[1]+b[1]
def edge(a,b): return tuple(sorted((a,b)))
def area2(poly):
    return sum(a[0]*b[1]-a[1]*b[0] for a,b in zip(poly,poly[1:]+poly[:1]))

def faces(edges):
    adj=defaultdict(list)
    for a,b in edges:
        adj[a].append(b); adj[b].append(a)
    if not adj: return None
    seen={next(iter(adj))}; stack=list(seen)
    while stack:
        for v in adj[stack.pop()]:
            if v not in seen: seen.add(v); stack.append(v)
    if len(seen)!=len(adj): return None
    for a in adj: adj[a].sort(key=lambda b:DIR[sub(b,a)])
    todo={(a,b) for a in adj for b in adj[a]}
    out=[]
    while todo:
        a,b=start=min(todo); walk=[]
        while True:
            assert (a,b) in todo
            todo.remove((a,b)); walk.append(a)
            nbs=adj[b]; a,b=b,nbs[(nbs.index(a)-1)%len(nbs)]
            if (a,b)==start: break
        out.append((area2(walk),walk))
    outer=[w for s,w in out if s<=0]
    if len(outer)!=1 or any(s!=1 or len(w)!=3 for s,w in out if s>0):
        return None
    w=list(reversed(outer[0]))  # filled region on the left
    assert len(w)+len(out)-1+2==2*len(adj)
    return w, len(out)-1

def runs(walk,marks):
    ds=[sub(b,a) for a,b in zip(walk,walk[1:]+walk[:1])]
    p=len(ds)
    starts={i for i in range(p) if ds[i]!=ds[i-1]} | set(marks)
    assert starts
    ss=sorted(starts)
    result=[]
    for i,j in zip(ss,ss[1:]+[ss[0]+p]):
        d=ds[i]; l=j-i; a=walk[i]; b=walk[j%p]
        assert add(a,(l*d[0],l*d[1]))==b
        result.append((a,b,d,l,[edge(walk[k%p],walk[(k+1)%p]) for k in range(i,j)]))
    return result

def test_runs(rs,stat):
    nonvert=[i for i,r in enumerate(rs) if r[2][0]]
    lifetimes=defaultdict(list)
    for k in range(min(min(r[0][0],r[1][0]) for r in rs),max(max(r[0][0],r[1][0]) for r in rs)):
        hits=[]
        for i in nonvert:
            a,b,(dx,dy),_,_=rs[i]
            if min(a[0],b[0])<=k<max(a[0],b[0]):
                y2=2*a[1]+(2*k+1-2*a[0])*dy*dx
                hits.append((y2,-dx,i))  # enter before leave at bridge tie
        hits.sort()
        assert len(hits)%2==0
        for x,y in zip(hits[::2],hits[1::2]):
            assert x[1]==-1 and y[1]==1, (rs,k,hits)
            a,b=sorted((x[2],y[2])); lifetimes[a,b].append(k)
            if x[0]==y[0]: stat['zero_slice_pairs']+=1
    mass=Counter(); parent=list(range(len(rs)))
    def root(a):
        while parent[a]!=a:
            parent[a]=parent[parent[a]]; a=parent[a]
        return a
    for (a,b),ks in lifetimes.items():
        assert ks==list(range(ks[0],ks[-1]+1)), (rs,a,b,ks)
        mass[a]+=len(ks); mass[b]+=len(ks)
        u,v=root(a),root(b)
        assert u!=v, ('cycle in visibility graph',rs,lifetimes)
        parent[u]=v
    assert all(mass[i]==rs[i][3] for i in nonvert)
    # Bridge and nonbridge steps can lie in the same straight run.
    ec=Counter(e for r in rs for e in r[4])
    if any(v==2 for v in ec.values()): stat['bridge_runs']+=1
    if any(any(ec[e]==1 for e in r[4]) and any(ec[e]==2 for e in r[4]) for r in rs):
        stat['mixed_runs']+=1
    stat['marked_run_checks']+=1
    stat['visibility_edges']+=len(lifetimes)

def transform(edges,k):
    fs=[lambda p:p,lambda p:(p[1],p[0]),lambda p:(p[0],p[0]-p[1])]
    f=fs[k]
    return {edge(f(a),f(b)) for a,b in edges}

def test_graph(edges,rng,stat,all_axes=True):
    ff=faces(edges)
    if ff is None: return False
    stat['valid_graphs']+=1
    if ff[1]: stat['graphs_with_triangles']+=1
    for k in range(3 if all_axes else 1):
        ff=faces(transform(edges,k)); assert ff is not None
        w,_=ff
        test_runs(runs(w,[]),stat)
        test_runs(runs(w,rng.sample(range(len(w)),min(6,len(w)))),stat)
    return True

def grid_edges(w,h):
    V={(x,y) for x in range(w) for y in range(h)}
    return sorted({edge(a,add(a,d)) for a in V for d in DIRS if add(a,d) in V})

def graph_tests(full,rng):
    stat=Counter()
    es=grid_edges(3,3)
    for mask in range(1,1<<len(es)):
        if not full and mask%17: continue
        E={e for k,e in enumerate(es) if mask>>k&1}
        test_graph(E,rng,stat,all_axes=False)
    # Stress connected growth with dangling bridges, repeated visits, and holes
    # (holes are rejected by the exact face condition, not by heuristic tests).
    for _ in range(4000 if full else 800):
        E=set(); V={(0,0)}
        for __ in range(rng.randint(3,65)):
            a=rng.choice(sorted(V)); d=rng.choice(DIRS); b=add(a,d)
            E.add(edge(a,b)); V.add(b)
            if rng.randrange(3)==0:
                c=add(a,DIRS[(DIR[d]+rng.choice([-1,1]))%6])
                V.add(c); E.add(edge(a,c)); E.add(edge(b,c))
        if rng.randrange(2):
            E|={edge(a,add(a,d)) for a in V for d in DIRS if add(a,d) in V and rng.randrange(3)}
        test_graph(E,rng,stat)
    # Explicit long single-run to multiple opposite runs, plus mixed bridge steps.
    for k in range(2,30):
        E=set(grid_edges(k,3))
        E|={edge((k-1,0),(k,0)),edge((k,0),(k+1,0)),edge((0,2),(-1,2))}
        assert test_graph(E,rng,stat)
    assert stat['mixed_runs']>0 and stat['zero_slice_pairs']>0
    return stat

# Exact rational half-plane clipping, independent of the recurrence formulas.
def clip(poly,a,b,c):
    if not poly: return []
    ans=[]
    for p,q in zip(poly,poly[1:]+poly[:1]):
        f=a*p[0]+b*p[1]-c; g=a*q[0]+b*q[1]-c
        if f<=0: ans.append(p)
        if (f<0<g) or (g<0<f):
            t=f/(f-g)
            ans.append((p[0]+t*(q[0]-p[0]),p[1]+t*(q[1]-p[1])))
    out=[]
    for p in ans:
        if not out or out[-1]!=p: out.append(p)
    if len(out)>1 and out[0]==out[-1]: out.pop()
    return out

def hexagon(n):
    return [(F(n),F(0)),(F(0),F(n)),(F(-n),F(n)),(F(-n),F(0)),(F(0),F(-n)),(F(n),F(-n))]

def cell(g,site,n):
    i,j=site; poly=hexagon(n)
    for (a,b),v in sorted(g.items()):
        if (a,b)!=site:
            poly=clip(poly,a-i,b-j,v-g[site])
            if not poly: break
    return poly

def cap_formula(g,n,h,i):
    T=h-1
    z=2*n-(g[i+1,T]-g[i,T])
    qs=[n+g[i,j]-g[i,j-1] for j in range(1,h)]
    qn=[n+g[i+1,j]-g[i+1,j-1] for j in range(1,h)]
    cs=[a-b for a,b in zip(qs,qn)]
    assert n<=z<=2*n and all(c>0 for c in cs)
    return z*z-n*n-2*sum(c*q for c,q in zip(cs,qs))+sum(c*c for c in cs)

def reflection_tests(rng):
    stat=Counter()
    for h in range(3,10,2):
        a=(h-1)//2; m=2*h+11
        for _ in range(2):
            n=6000
            ax=n//(5*m)+rng.randrange(10); c=rng.randrange(1,max(2,ax//4))
            by=n//h; d=n//4+rng.randrange(20); e=by-n
            # The entire finite envelope is computed, not merely sampled.
            g={(i,j):F(ax*i*(i-1)//2+by*j*(j-1)//2-c*i*j+d*i+e*j)
               for i in range(m) for j in range(h)}
            polys={p:cell(g,p,n) for p in g}
            areas={p:area2(poly) for p,poly in polys.items()}
            assert all(v>0 for v in areas.values()) and sum(areas.values())==6*n*n
            R=lambda p:(p[0]-p[1]+a,2*a-p[1])
            S=lambda p:(p[0],-p[0]-p[1])
            gg={R(p):v for p,v in g.items()}
            for p in g: assert R(R(p))==p
            for p in [(m//2,0),(m//2,h-1),(m//2,a)]:
                assert set(cell(gg,R(p),n))=={S(v) for v in polys[p]}
                stat['reflected_polygons']+=1
            for i in range(a+2,m-a-3):
                cap={p for p in g if p[0]>i}
                capr={p for p in g if R(p)[0]>i}
                assert len(cap)==len(capr)
                assert len(cap-capr)==len(capr-cap)==a*(a+1)//2
                B=sum(areas[p] for p in cap); Br=sum(areas[p] for p in capr)
                assert B==cap_formula(g,n,h,i)
                assert Br==cap_formula(gg,n,h,i)
                assert abs(B-Br)<=a*(a+1)//2*(max(areas.values())-min(areas.values()))
                stat['exact_cap_checks']+=1
    return stat

def main():
    p=argparse.ArgumentParser(); p.add_argument('--full',action='store_true'); a=p.parse_args()
    rng=Random(58_2026_12_15)
    gs=graph_tests(a.full,rng); rs=reflection_tests(rng)
    print('visibility:',dict(sorted(gs.items())))
    print('reflection:',dict(sorted(rs.items())))
    print('PASS: exact finite diagnostics (not a universal geometry proof)')
if __name__=='__main__': main()
