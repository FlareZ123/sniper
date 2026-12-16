#!/usr/bin/env python3
"""Independent row-incidence exact-cover replay for scalar-symmetric lifts.

This implementation stores global row-incidence masks rather than the C++
pair-compatibility domains. It reconstructs every candidate independently.
Only a completed search supports UNSAT; an explicit timeout reports UNKNOWN.
"""
from itertools import product,permutations
from time import monotonic
import argparse,json


def normals():
    return [v for v in product((-1,0,1),repeat=3)
            if any(v) and next(x for x in v if x)==1]


def dot(x,y): return sum(a*b for a,b in zip(x,y))


def plane_orbits():
    def norm(x):
        z=pow(next(a%7 for a in x if a%7),-1,7)
        return tuple(a*z%7 for a in x)
    todo={norm(x) for x in product(range(7),repeat=3) if any(x)}-{norm(v) for v in normals()}
    out=[]
    while todo:
        h=min(todo)
        orbit={norm(tuple(e[i]*h[p[i]] for i in range(3)))
               for p in permutations(range(3)) for e in product((-1,1),repeat=3)}
        assert orbit<=todo
        out.append((h,len(orbit)));todo-=orbit
    assert [n for h,n in out]==[12,12,12,8]
    return out


def solve(h,order,time_limit):
    V=normals()
    G=(1,48) if order==2 else (1,18,30)
    g=tuple(a%7 for a in G)
    P=[x for x in product(range(7),repeat=3) if dot(h,x)%7==0 and any(x)]
    X=sorted({min(tuple(a*u%7 for a in x) for u in g) for x in P})
    q=48//order
    assert len(X)==q
    value_orbits=sorted({min(a*u%49 for u in G) for a in range(1,49)})
    labels={a: value_orbits.index(min(a*u%49 for u in G)) for a in range(1,49)}
    assert len(value_orbits)==q
    gauge_v=next(j for j,v in enumerate(V) if dot(v,X[0])%7)
    gauge_label=labels[pow(dot(V[gauge_v],X[0])%7,7,49)]
    rows=[];row_points=[];var_rows=[0]*q;columns=[0]*(14*q)
    domains=[]
    for i,x in enumerate(X):
        n=0
        for b in product(range(7),repeat=3):
            point=tuple(a+7*z for a,z in zip(x,b))
            projected=[dot(v,point)%49 for v in V]
            if 0 in projected:continue
            labs=[labels[a] for a in projected]
            if i==0 and labs[gauge_v]!=gauge_label:continue
            cols=[i]+[q+j*q+a for j,a in enumerate(labs)]
            k=len(rows);rows.append(cols);row_points.append((i,point));var_rows[i]|=1<<k;n+=1
            for c in cols:columns[c]|=1<<k
        domains.append(n)
    forbidden=[]
    for cols in rows:
        z=0
        for c in cols:z|=columns[c]
        forbidden.append(z)
    start=monotonic();nodes=0;depths=[0]*(q+1);stopped=False
    full=(1<<q)-1

    def dfs(active,chosen,used):
        nonlocal nodes,stopped
        nodes+=1;depths[len(chosen)]+=1
        if nodes%65536==0 and monotonic()-start>time_limit:
            stopped=True;return None
        if used==full:return chosen
        # Reverse tie order and reverse row branching deliberately differ
        # from the C++ implementation.
        opts=min(((active & var_rows[i]).bit_count(),-i,active & var_rows[i])
                 for i in range(q) if not used>>i&1)
        if opts[0]==0:return None
        i=-opts[1];rr=opts[2]
        while rr:
            k=rr.bit_length()-1;rr^=1<<k
            ans=dfs(active & ~forbidden[k],chosen+[k],used|1<<i)
            if ans is not None:return ans
            if stopped:return None
        return None

    result=dfs((1<<len(rows))-1,[],0)
    report={'order':order,'normal':h,'domains':domains,'rows':len(rows),
            'status':'SAT' if result is not None else 'UNKNOWN' if stopped else 'UNSAT',
            'nodes':nodes,'depths':depths,'seconds':monotonic()-start}
    if result is not None:
        S=[(0,0,0)]
        for k in result:
            _,x=row_points[k]
            S.extend(tuple(a*u%49 for a in x) for u in G)
        assert len(set(S))==49
        assert all(len({dot(v,x)%49 for x in S})==49 for v in V)
        report['points']=S
    return report


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--order',type=int,choices=(2,3),default=3)
    p.add_argument('--seconds',type=float,default=300)
    p.add_argument('--plane',type=int,choices=range(4),required=True)
    a=p.parse_args();h,n=plane_orbits()[a.plane]
    print(json.dumps({'plane_orbits':plane_orbits(),'chosen_orbit_size':n}),flush=True)
    print(json.dumps(solve(h,a.order,a.seconds)),flush=True)
