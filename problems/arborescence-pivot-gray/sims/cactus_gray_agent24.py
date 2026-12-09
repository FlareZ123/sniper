"""Constructive pivot Gray paths for directed cacti with arbitrary exits.
No search for Hamilton paths. Abstract grid routines + literal parent-chain replay.
Python 3 standard library only.
"""
from itertools import product, combinations_with_replacement
from math import prod
import random


def snake(bounds, start=None, first_axis=None):
    """Cartesian path from a specified corner; optionally prescribe its first axis."""
    k=len(bounds)
    if start is None: start=tuple(hi for lo,hi in bounds)
    assert len(start)==k and all(x in (lo,hi) for x,(lo,hi) in zip(start,bounds))
    order=list(range(k))
    if first_axis is not None:
        assert bounds[first_axis][0]<bounds[first_axis][1]
        order.remove(first_axis);order.insert(0,first_axis)
    out=[tuple(start)]
    for i in order:
        lo,hi=bounds[i];vals=list(range(lo,hi+1))
        if start[i]==hi: vals.reverse()
        out=[x[:i]+(v,)+x[i+1:] for j,v in enumerate(vals)
             for x in (out if j%2==0 else reversed(out))]
    return out


def rect_cycle(bounds, even_axis, other_axis):
    """Cycle containing the two corner edges along even_axis and other_axis."""
    k=len(bounds);lo,hi=bounds[even_axis];b=hi-lo+1
    assert b>=2 and b%2==0 and other_axis!=even_axis
    ix=[i for i in range(k) if i!=even_axis]
    Q=snake([bounds[i] for i in ix],first_axis=ix.index(other_axis));a=len(Q)
    assert a>=2
    points=[(i,0) for i in range(a)]
    for j in range(1,b):
        points.extend((i,j) for i in (range(a-1,0,-1) if j%2 else range(1,a)))
    points.extend((0,j) for j in range(b-1,0,-1))
    return [Q[i][:even_axis]+(hi-j,)+Q[i][even_axis:] for i,j in points]


def odd_corner_path(bounds,start,toggle):
    """Odd grid HP between corners differing just in one nontrivial odd axis."""
    lo,hi=bounds[toggle];a=hi-lo+1
    assert a>=3 and a%2 and all((v-u+1)%2 for u,v in bounds)
    axis=list(range(lo,hi+1))
    if start[toggle]==hi:axis.reverse()
    ix=[i for i in range(len(bounds)) if i!=toggle]
    Q=snake([bounds[i] for i in ix],tuple(start[i] for i in ix));b=len(Q)
    points=[]
    for x in range(a-3):
        points.extend((x,y) for y in (range(b) if x%2==0 else range(b-1,-1,-1)))
    points.extend((a-3,y) for y in range(b))
    for j,y in enumerate(range(b-1,-1,-1)):
        points.extend((x,y) for x in ((a-2,a-1) if j%2==0 else (a-1,a-2)))
    return [Q[y][:toggle]+(axis[x],)+Q[y][toggle:] for x,y in points]


def splice(path, oldrow, newrow, cycle, top, direction):
    """Replace a path edge by the other row's cycle cut at its matching edge."""
    near=top[:direction]+(top[direction]-1,)+top[direction+1:]
    a,b=(oldrow,top),(oldrow,near)
    q=path.index(a)
    if q and path[q-1]==b:q-=1;a,b=b,a
    assert path[q]==a and path[q+1]==b
    j=cycle.index(a[1]);n=len(cycle)
    if cycle[(j+1)%n]==b[1]:delta=-1
    else:assert cycle[(j-1)%n]==b[1];delta=1
    inserted=[(newrow,cycle[(j+i*delta)%n]) for i in range(n)]
    assert inserted[-1][1]==b[1]
    return path[:q+1]+inserted+path[q+1:]


def active_rows(ns,bs):
    """Rows i: x_i >= b_i. Each 1 <= b_i < n_i. Start at a full-box corner."""
    k=len(ns);top=tuple(n-1 for n in ns)
    if k==0:return []
    assert all(1<=b<n for n,b in zip(ns,bs))
    gs=[n-b for n,b in zip(ns,bs)]
    boxes=[[(bs[j] if j==i else 0,ns[j]-1) for j in range(k)] for i in range(k)]
    if k==1:return [(0,x) for x in snake(boxes[0])]
    if k==2 and 1 in gs:
        i=gs.index(1);j=1-i
        start=list(top);start[j]=0
        return [(i,x) for x in snake(boxes[i],tuple(start))]+[(j,x) for x in snake(boxes[j],top)]
    if k==2 and any(prod(hi-lo+1 for lo,hi in B)%2==0 for B in boxes):
        j=next(j for j,B in enumerate(boxes) if prod(hi-lo+1 for lo,hi in B)%2==0);i=1-j
        p=[(i,x) for x in snake(boxes[i],top,first_axis=0)]
        e=next(t for t,(lo,hi) in enumerate(boxes[j]) if (hi-lo+1)%2==0)
        return splice(p,i,j,rect_cycle(boxes[j],e,1-e),top,0)
    if any(n%2==0 for n in ns):
        assert k>=3
        e=next(i for i,n in enumerate(ns) if n%2==0)
        pending=[i for i in range(k) if i!=e]
        d=next(i for i in range(k) if i not in (e,pending[0]))
        path=[(e,x) for x in snake(boxes[e],top,first_axis=d)]
        old=e
        for t,i in enumerate(pending):
            nxt=pending[t+1] if t+1<len(pending) else None
            b=e if d!=e else next(j for j in range(k) if j not in (e,i,nxt))
            cycle=rect_cycle(boxes[i],e,b if d==e else d)
            path=splice(path,old,i,cycle,top,d);old=i;d=b
        return path
    odd=[i for i,g in enumerate(gs) if g%2]
    even=[i for i,g in enumerate(gs) if not g%2]
    if len(odd)>=2:
        i,j=odd[:2];start=list(top);start[j]=0;start=tuple(start)
        path=[(i,x) for x in odd_corner_path(boxes[i],start,j)]
        assert path[-1][1]==top
        current=top
        for j in odd[1:]:
            path.extend((j,x) for x in odd_corner_path(boxes[j],current,i))
            current=path[-1][1]
        old=i
    else:
        old=odd[0] if odd else even.pop(0)
        path=[(old,x) for x in snake(boxes[old],top)]
    if even:
        q=path.index((old,top))
        neighbor=next(path[t][1] for t in (q-1,q+1) if 0<=t<len(path) and path[t][0]==old)
        d=next(i for i in range(k) if neighbor[i]!=top[i])
        for i in even:
            b=i if d!=i else next(j for j in range(k) if j!=i)
            cycle=rect_cycle(boxes[i],i,b if d==i else d)
            path=splice(path,old,i,cycle,top,d);old=i;d=b
    return path


def rows(ns,bs,has_exit):
    """Nonparent rows, starting at a corner of the full product."""
    k=len(ns);active=[i for i in range(k) if bs[i]<ns[i]]
    inactive=[i for i in range(k) if i not in active]
    sub=active_rows([ns[i] for i in active],[bs[i] for i in active])
    path=[]
    for t,y in enumerate(snake([(0,ns[i]-1) for i in inactive])):
        for row,x in (sub if t%2==0 else reversed(sub)):
            v=[0]*k
            for i,z in zip(active,x):v[i]=z
            for i,z in zip(inactive,y):v[i]=z
            path.append((active[row],tuple(v)))
    if has_exit:
        bounds=[(0,n-1) for n in ns]
        if path:path=[(-2,x) for x in reversed(snake(bounds,path[0][1]))]+path
        else:path=[(-2,x) for x in snake(bounds)]
    return path


def vertex_rows(ns,bs,has_exit):
    """All rows with the parent label -1 as an initial segment."""
    p=rows(ns,bs,has_exit);bounds=[(0,n-1) for n in ns]
    parent=snake(bounds,p[0][1])[::-1] if p else snake(bounds)
    return [(-1,x) for x in parent]+p,prod(ns)


def prefix_2d(n,s,m,t):
    """HP of n*m path grid with [0,s)*[0,t) as an initial segment."""
    assert 1<=s<=n and 1<=t<=m
    if s==n and t==m:return snake([(0,n-1),(0,m-1)])
    if s==n:
        return snake([(0,s-1),(0,t-1)],(0,t-1))[::-1]+snake([(0,n-1),(t,m-1)],(0,t))
    if t==m:
        return snake([(0,s-1),(0,t-1)],(s-1,0))[::-1]+snake([(s,n-1),(0,m-1)],(s,0))
    y=0 if (n-s)%2 else t-1
    prefix=snake([(0,s-1),(0,t-1)],(s-1,y))[::-1]
    slab=snake([(s,n-1),(0,t-1)],(s,y),first_axis=1 if t>1 else None)
    assert slab[-1]==(n-1,t-1)
    return prefix+slab+snake([(0,n-1),(t,m-1)],(n-1,t))


def prefix_product(ns,bs):
    path=[()];size=1
    for n,b in zip(ns,bs):
        path=[path[i]+(j,) for i,j in prefix_2d(len(path),size,n,b)]
        size*=b
    return path,size


def merge_dicts(xs):
    a={}
    for x in xs:
        assert not (a.keys()&x.keys());a.update(x)
    return a


def cactus_code(blocks,exits):
    vertices=set().union(*map(set,blocks)) if blocks else set(exits)
    incidence={v:[] for v in vertices};suc={}
    for B,cycle in enumerate(blocks):
        for i,v in enumerate(cycle):
            incidence[v].append(B);suc[v,B]=cycle[(i+1)%len(cycle)]
    def walk_block(B,parent):
        factors=[walk_vertex(v,B) for v in blocks[B] if v!=parent]
        ps=[x[0] for x in factors];bs=[x[1] for x in factors]
        order,s=prefix_product([len(p) for p in ps],bs)
        return [merge_dicts(p[j] for p,j in zip(ps,idx)) for idx in order],s
    def walk_vertex(v,parent):
        children=[B for B in incidence[v] if B!=parent]
        factors=[walk_block(B,v) for B in children]
        ps=[x[0] for x in factors];bs=[x[1] for x in factors]
        order,s=vertex_rows([len(p) for p in ps],bs,parent is not None and v in exits)
        out=[]
        for label,idx in order:
            z=merge_dicts(p[j] for p,j in zip(ps,idx))
            if label==-2 or (label==-1 and parent is None):z[v]=0
            else:z[v]=suc[v,parent if label==-1 else children[label]]
            out.append(z)
        return out,s
    root=min(exits)
    return walk_vertex(root,None)[0]


def grid_adj(x,y):return len(x)==len(y) and sum(abs(a-b) for a,b in zip(x,y))==1


def check_rows(ns,bs,exit):
    X=list(product(*(range(n) for n in ns)))
    expected={(i,x) for i in range(len(ns)) for x in X if x[i]>=bs[i]}
    if exit:expected.update((-2,x) for x in X)
    p=rows(ns,bs,exit)
    assert len(p)==len(expected) and set(p)==expected
    if p:assert all(x in (0,n-1) for x,n in zip(p[0][1],ns))
    assert all((a==b and grid_adj(x,y)) or (x==y and a!=b) for (a,x),(b,y) in zip(p,p[1:]))
    q,b=vertex_rows(ns,bs,exit);assert b==len(X)
    assert set(q[:b])=={(-1,x) for x in X} and q[b:]==p
    assert all((a==b and grid_adj(x,y)) or (x==y and a!=b) for (a,x),(b,y) in zip(q,q[1:]))
    z,s=prefix_product(ns,bs)
    assert len(z)==len(X) and set(z)==set(X)
    assert s==prod(bs) and set(z[:s])==set(product(*(range(b) for b in bs)))
    assert all(grid_adj(x,y) for x,y in zip(z,z[1:]))
    return len(q)


def literal(blocks,exits):
    vs=sorted(set().union(*map(set,blocks)) if blocks else exits);opts={v:[] for v in vs}
    for B in blocks:
        for i,v in enumerate(B):opts[v].append(B[(i+1)%len(B)])
    for v in exits:opts[v].append(0)
    def valid(z):
        for v in vs:
            seen=set()
            while v:
                if v in seen:return False
                seen.add(v);v=z[v]
        return True
    return [z for vals in product(*(opts[v] for v in vs)) if valid(z:=dict(zip(vs,vals)))],prod(map(len,opts.values()))


def make_cactus(rng,k):
    if k==0:return [],{1}
    blocks=[];nextv=1
    for i in range(k):
        n=rng.choice([2,2,3,3,4,5]);vs=([rng.randrange(1,nextv)] if i else [])+list(range(nextv,nextv+n-(i>0)))
        nextv=max(vs)+1;rng.shuffle(vs);blocks.append(vs)
    exits={v for v in range(1,nextv) if rng.random()<rng.choice([0.15,0.3,0.5])}
    if not exits:exits={rng.randrange(1,nextv)}
    return blocks,exits


def violating_cut(blocks,exits):
    if not blocks:return False
    vs=set().union(*map(set,blocks));G={v:set() for v in vs}
    for B in blocks:
        for i,v in enumerate(B):w=B[(i+1)%len(B)];G[v].add(w);G[w].add(v)
    for v in vs-exits:
        unseen=vs-{v};count=0
        while unseen:
            w=unseen.pop();Q=[w];hit=w in exits
            for u in Q:
                for x in G[u]&unseen:unseen.remove(x);Q.append(x);hit|=x in exits
            count+=hit
        if count>=2:return True
    return False


def check_cactus(blocks,exits):
    p=cactus_code(blocks,exits);L,raw=literal(blocks,exits)
    key=lambda z:tuple(sorted(z.items()))
    assert len(p)==len(L) and set(map(key,p))==set(map(key,L))
    assert all(sum(a[v]!=b[v] for v in a)==1 for a,b in zip(p,p[1:]))
    return len(p),raw


def main():
    rng=random.Random(241203);cases=states=0
    for k in range(5):
        for ns in combinations_with_replacement(range(1,6),k):
            for bs in product(*(range(1,n+1) for n in ns)):
                for ex in (False,True):
                    if prod(ns)*(k+2)>16000:continue
                    states+=check_rows(ns,bs,ex);cases+=1
    print('abstract exhaustive',cases,states,flush=True)
    cases=states=0
    for t in range(1000):
        k=rng.randrange(1,9);ns=[rng.randrange(1,7) for _ in range(k)]
        if prod(ns)*(k+2)>30000:continue
        bs=[rng.randrange(1,n+1) for n in ns]
        states+=check_rows(ns,bs,rng.choice([False,True]));cases+=1
    print('abstract random',cases,states,flush=True)
    cases=states=raw=violations=maxv=0
    for t in range(2500):
        B,E=make_cactus(rng,rng.randrange(0,9));vs=set().union(*map(set,B)) if B else E
        count=prod(sum(v in C for C in B)+(v in E) for v in vs)
        if not B:count=1
        if count>90000:continue
        n,c=check_cactus(B,E);cases+=1;states+=n;raw+=c;maxv=max(maxv,len(vs));violations+=violating_cut(B,E)
    print('literal cacti',cases,states,raw,'violating exit-hull',violations,'max vertices',maxv,'PASS',flush=True)

if __name__=='__main__':main()
