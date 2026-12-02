#!/usr/bin/env python3
"""Independent port-state replay for separated excess girth-15 reductions."""
from random import Random
from itertools import product

R = Random(41339)

def ok3(a, x, b, y):
    return (x != y) if a and b else ((x == y) if a or b else True)

def ok_short(L, a, x, b, y):
    if L == 3:
        return ok3(a, x, b, y)
    assert L == 4
    return not(a and b) or x == y

def local(ins, flexible, forward=None):
    # ins entries: (edge identifier, exterior bit, required equal-label phase)
    yes = [(e,p) for e,b,p in ins if b]
    if not flexible:
        assert len({p for e,p in yes}) <= 1
        return None, yes[0][1] if yes else 0
    if not yes:
        return ins[0][0], ins[0][2]
    if len(yes) == 1:
        return yes[0][0], 1 ^ yes[0][1]
    assert len(yes) == 2
    (e,p),(f,q) = yes
    if p != q:
        return e,q
    assert forward is not None
    return forward,p

def test_local():
    count=0
    for flexible, hs, bits, labels in product(range(2),product(range(2),repeat=2),product(range(2),repeat=2),product(range(2),repeat=2)):
        for internal_label in range(2):
            L=3 if (hs[0]^hs[1]^flexible) else 4
            if not ok_short(L,bits[0],labels[0],bits[1],labels[1]):
                continue
            ins=[(0,bits[0],labels[0]^hs[0]),(1,bits[1],labels[1]^hs[1]),(2,0,internal_label)]
            root,phase=local(ins,flexible)
            assert all(ok3(b,p,root==e,phase) for e,b,p in ins)
            assert root in (None,0,1,2)
            count+=1
    return count

def replay(edges, order, flexible, parents, Q, designated, fixed):
    phase={}; root={}; transfers=0; repaired=0
    for v in order:
        if v not in Q:
            continue
        ins=[]
        for e in parents[v]:
            u,w,h_u,h_v=edges[e]
            if u in Q:
                b,x=int(root[u]==e),phase[u]^h_u
            else:
                b,x=fixed[e]
            ins.append((e,b,x^h_v))
        yes=[e for e,b,p in ins if b]
        if len(ins)==3:
            assert all(edges[e][0] not in Q for e in yes)
            repaired+=len(yes)==2
        root[v],phase[v]=local(ins,flexible[v],designated.get(v))
        transfers+=root[v] is not None and root[v] not in parents[v]
        for e,b,p in ins:
            assert ok3(b,p,root[v]==e,phase[v])
    return transfers,repaired

def exterior_states(edges,parents,Q,flexible, fixed=None):
    fixed={} if fixed is None else fixed.copy()
    for v in Q:
        outside=[e for e in parents[v] if edges[e][0] not in Q]
        for e in outside:
            if e not in fixed:
                fixed[e]=(R.randrange(2),R.randrange(2))
        if len(parents[v])==3 and len(outside)==2:
            a,b=outside
            same_endpoint=R.randrange(5)==0
            L=3 if (edges[a][3]^edges[b][3]^flexible[v]) else 4
            while True:
                if same_endpoint:
                    x=R.randrange(2); z=R.randrange(3)
                    fixed[a]=(int(z==1),x); fixed[b]=(int(z==2),x)
                    break
                A,x=fixed[a]; B,y=fixed[b]
                if ok_short(L,A,x,B,y):
                    break
                fixed[a]=(R.randrange(2),R.randrange(2)); fixed[b]=(R.randrange(2),R.randrange(2))
    return fixed

def add_edge(edges,parents,u,v):
    e=len(edges); edges.append((u,v,R.randrange(2),R.randrange(2))); parents[v].append(e); return e

def descendants(edges,order,parents,seed):
    Q=set(seed)
    for v in order:
        if any(edges[e][0] in Q for e in parents[v]): Q.add(v)
    return Q

def cycle_case():
    k=R.randrange(2,16); n=k+R.randrange(1,45)
    order=list(range(k)); R.shuffle(order); order+=list(range(k,n))
    rank={v:i for i,v in enumerate(order)}
    edges=[]; parents=[[] for _ in range(n)]
    flexible=[True]*k+[bool(R.randrange(2)) for _ in range(n-k)]
    cw=[]; cy=[]
    for i in range(k):
        j=(i+1)%k; forward=rank[i]<rank[j]; cw.append(forward)
        cy.append(add_edge(edges,parents,i if forward else j,j if forward else i))
    for v in order:
        d=2 if v<k else R.choice((2,2,2,3))
        while len(parents[v])<d:
            u=R.choice([-100,-101,-102,-103]+order[:rank[v]])
            add_edge(edges,parents,u,v)
    Q=descendants(edges,order,parents,range(k))
    designated={}
    for i in range(k):
        if cw[i] and not cw[(i-1)%k]:
            j=i
            while cw[j]:
                assert j not in designated
                designated[j]=cy[j]; j=(j+1)%k
    fixed=exterior_states(edges,parents,Q,flexible)
    t,r=replay(edges,order,flexible,parents,Q,designated,fixed)
    return t,r,len(Q),sum(len(parents[v])==3 for v in Q)

def corridor_case():
    n=R.randrange(3,60); order=list(range(n)); edges=[]; parents=[[] for _ in order]
    flexible=[bool(R.randrange(2)) for _ in order]
    T=(-1,-2); outside=(-100,-101,-102,-103)
    for v in order:
        d=R.choice((2,2,2,3)); pool=list(outside)+order[:v]+(list(T) if d==2 else [])
        for _ in range(d): add_edge(edges,parents,R.choice(pool),v)
    Q=descendants(edges,order,parents,T)-set(T)
    candidates=[e for e,(u,v,_,_) in enumerate(edges) if u in T]
    R.shuffle(candidates); selected=[]; targets=set()
    for e in candidates:
        v=edges[e][1]
        if v not in targets and len(selected)<2:
            selected.append(e); targets.add(v)
    fixed={e:(int(e in selected),R.randrange(2)) for e in candidates}
    for e in selected:
        v=edges[e][1]
        for f in parents[v]:
            if f!=e and edges[f][0] not in Q:
                if f in fixed: assert fixed[f][0]==0
                else: fixed[f]=(0,R.randrange(2))
    fixed=exterior_states(edges,parents,Q,flexible,fixed)
    t,r=replay(edges,order,flexible,parents,Q,{},fixed)
    assert t==0
    return r,len(Q),len(selected)

def signed(ins, incoming, out, want):
    e,b,p=next(z for z in ins if z[0]==incoming)
    assert b^p==want
    other=next(z for z in ins if z[0]!=incoming)
    if not other[1] or other[2]==want:
        return e,want
    return out,1^want

def signed_source(ins,out,alt,want):
    yes=[(e,p) for e,b,p in ins if b]
    if len(yes)==2 and yes[0][1]!=yes[1][1]:
        e=next(e for e,p in yes if p!=want)
        return e,want
    if not yes: return alt,want
    p=yes[0][1]
    return (alt if p==want else out),p

def route_cycle(cw,cy,direction):
    k=len(cw); designated={}
    for i in range(k):
        if cw[i] and not cw[(i-1)%k]:
            j=i
            if direction:
                while cw[j]:
                    assert j not in designated
                    designated[j]=cy[j]; j=(j+1)%k
            else:
                while not cw[(j-1)%k]:
                    assert j not in designated
                    designated[j]=cy[(j-1)%k]; j=(j-1)%k
    return designated

def reach_path(edges,order,parents,starts,finish):
    prev={v:None for v in starts}
    for v in order:
        if v not in prev:
            for e in parents[v]:
                if edges[e][0] in prev:
                    prev[v]=e; break
    assert finish in prev
    path=[]; v=finish
    while prev[v] is not None:
        e=prev[v]; path.append(e); v=edges[e][0]
    return v,list(reversed(path))

def wants(edges,path,p):
    wanted={}; out={}; incoming={}
    for e in reversed(path):
        u,v,hu,hv=edges[e]; incoming[v]=e
        p^=hu^hv; wanted[u]=p; out[u]=e
    return wanted,out,incoming

def special_replay(edges,order,parents,Q,flexible,E,fixed,designated,path,source,alt,p):
    wanted,out,incoming=wants(edges,path,p) if path else ({},{},{})
    phase={}; root={}; transfers=0
    for v in order:
        if v not in Q: continue
        ins=[]
        for e in parents[v]:
            u,w,hu,hv=edges[e]
            b,x=(int(root[u]==e),phase[u]^hu) if u in Q else fixed[e]
            ins.append((e,b,x^hv))
        if path and v==E:
            root[v],phase[v]=incoming[v],p
        elif path and v==source:
            root[v],phase[v]=signed_source(ins,out[v],alt,wanted[v])
        elif v in wanted:
            root[v],phase[v]=signed(ins,incoming[v],out[v],wanted[v])
        else:
            root[v],phase[v]=local(ins,flexible[v],designated.get(v))
        assert all(ok3(b,p0,root[v]==e,phase[v]) for e,b,p0 in ins)
        if v in wanted: assert int(root[v]==out[v])^phase[v]==wanted[v]
        transfers+=root[v] is not None and root[v] not in parents[v]
    return transfers

def exceptional_cycle():
    k=R.randrange(2,18); n=k+R.randrange(1,50); E=R.randrange(k,n)
    order=list(range(k)); R.shuffle(order); order+=list(range(k,n))
    rank={v:i for i,v in enumerate(order)}
    edges=[]; parents=[[] for _ in range(n)]; flexible=[True]*n; cw=[]; cy=[]
    for i in range(k):
        j=(i+1)%k; d=rank[i]<rank[j]; cw.append(d)
        cy.append(add_edge(edges,parents,i if d else j,j if d else i))
    for v in order:
        while len(parents[v])<2+(v==E):
            add_edge(edges,parents,R.choice([-100,-101,-102,-103]+order[:rank[v]]),v)
    Q=descendants(edges,order,parents,range(k))
    fixed={e:(R.randrange(2),R.randrange(2)) for v in Q for e in parents[v] if edges[e][0] not in Q}
    outside=[e for e in parents[E] if edges[e][0] not in Q] if E in Q else []
    path=[]; source=None; alt=None; p=None; direction=True
    if len(outside)==2:
        # Force the otherwise obstructed same-phase selected pair.
        p=R.randrange(2)
        for e in outside: fixed[e]=(1,p^edges[e][3])
        starts=[i for i in range(k) if cw[i] and not cw[(i-1)%k]]
        source,path=reach_path(edges,order,parents,starts,E)
        assert path
        alt=cy[source] if cy[source]!=path[0] else cy[(source-1)%k]
        direction=alt==cy[source]
    designated=route_cycle(cw,cy,direction)
    t=special_replay(edges,order,parents,Q,flexible,E,fixed,designated,path,source,alt,p)
    return int(bool(path)),len(path),t

def exceptional_corridor():
    n=R.randrange(4,65); E=R.randrange(n); order=list(range(n)); edges=[]; parents=[[] for _ in order]
    T=(-1,-2); exterior=(-100,-101,-102,-103); flexible=[True]*n
    for v in order:
        for _ in range(2+(v==E)):
            add_edge(edges,parents,R.choice(list(exterior)+order[:v]+(list(T) if v!=E else [])),v)
    Q=descendants(edges,order,parents,T)-set(T)
    fixed={e:(R.randrange(2),R.randrange(2)) for v in Q for e in parents[v] if edges[e][0] not in Q}
    candidates=[e for e,(u,v,_,_) in enumerate(edges) if u in T]
    for e in candidates: fixed[e]=(0,R.randrange(2))
    outside=[e for e in parents[E] if edges[e][0] not in Q] if E in Q else []
    path=[]; p=None; blocked=None; roots=[]; targets=set()
    if len(outside)==2:
        p=R.randrange(2)
        for e in outside: fixed[e]=(1,p^edges[e][3])
        start,path=reach_path(edges,order,parents,T,E)
        wanted,_,_=wants(edges,path,p)
        first=path[0]; blocked=edges[first][1]
        u,v,hu,hv=edges[first]; x=fixed[first][1]
        # fixed[first] stores the actual port label, rather than a phase.
        b=wanted[u]^hu^x; fixed[first]=(b,x)
        if b: roots.append(first); targets.add(v)
    R.shuffle(candidates)
    for e in candidates:
        u,v,_,_=edges[e]
        if v==blocked or v in targets or len(roots)>=2 or any(edges[f][0]==u for f in roots):continue
        roots.append(e); targets.add(v); fixed[e]=(1,fixed[e][1])
        for f in parents[v]:
            if f!=e and edges[f][0] not in Q:
                fixed[f]=(0,fixed[f][1])
    t=special_replay(edges,order,parents,Q,flexible,E,fixed,{},path,None,None,p)
    return int(bool(path)),len(path),len(roots),t

if __name__=='__main__':
    local_count=test_local()
    A=[0]*4; B=[0]*3; C=[0]*3; D=[0]*4
    for _ in range(30000):
        for j,x in enumerate(cycle_case()): A[j]+=x
        for j,x in enumerate(corridor_case()): B[j]+=x
        for j,x in enumerate(exceptional_cycle()): C[j]+=x
        for j,x in enumerate(exceptional_corridor()): D[j]+=x
    print('PASS local=',local_count,'cycles=30000 transfers,repaired,units,excess=',A,
          'corridors=30000 repaired,units,roots=',B)
    print('PASS exceptional cycles=30000 paths,path_edges,transfers=',C,
          'exceptional corridors=30000 paths,path_edges,roots,transfers=',D)
