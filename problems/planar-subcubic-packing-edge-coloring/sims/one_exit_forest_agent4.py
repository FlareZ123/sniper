#!/usr/bin/env python3
"""Diagnostics for one-exit flexible forest extension. Standard library only."""
from random import Random
from separated_excess_agent4 import ok3, local, signed, signed_source, route_cycle, reach_path, wants

R=Random(41339+1)

def graph_case():
    # Generate several disjoint trees of exact flexible units, orient by an arbitrary order,
    # with at most two incoming edges per unit. Complete parent lists by exterior/T incidences.
    edges=[]; parents=[]; comp=[]; colors={}; n=R.randrange(1,6)
    def add(u,v):
        e=len(edges); edges.append((u,v,R.randrange(2),R.randrange(2)))
        if v>=0: parents[v].append(e)
        return e
    for C in range(n):
        z=len(parents); k=R.randrange(1,30); vs=list(range(z,z+k))
        parents.extend([] for _ in vs); comp.extend([C]*k)
        for v in vs[1:]:
            u=R.randrange(z,v)
            if len(parents[v])<2 and (len(parents[u])>=2 or R.randrange(2)):
                add(u,v)
            else: add(v,u)
        t=R.choice(vs); colors[C]=add(t,-1000-C) if R.randrange(4) else None
    # Tree orientation is acyclic. Topological ordering by parent lists.
    N=len(parents); order=[]; ready=[v for v in range(N) if not parents[v]]
    children=[[] for _ in range(N)]; deg=[len(p) for p in parents]
    for u,v,hu,hv in edges:
        if u>=0 and v>=0: children[u].append(v)
    while ready:
        v=ready.pop(); order.append(v)
        for w in children[v]:
            deg[w]-=1
            if deg[w]==0:ready.append(w)
    assert len(order)==N
    T=(-1,-2); exterior=(-100,-101,-102,-103)
    for v in range(N):
        while len(parents[v])<2: add(R.choice(T+exterior),v)
    # Mark exactly the ancestry ports of each exit, which may be one or many.
    reach={}; ancestry={}
    for C,ee in colors.items():
        if ee is None: continue
        start=edges[ee][0]; A={start}
        for v in reversed(order):
            if v in A:
                A.update(edges[e][0] for e in parents[v] if edges[e][0]>=0)
        ancestry[C]=A
        reach[C]=[e for v in A for e in parents[v] if edges[e][0] in T]
    # Keep at most two colors, with at most one singleton, in T's patch.
    reachable=[C for C,ports in reach.items() if ports]
    R.shuffle(reachable); keep=[]; singles=0
    for C in reachable:
        if len(keep)==2 or (len(reach[C])==1 and singles):continue
        keep.append(C); singles+=len(reach[C])==1
    for C in reachable:
        if C not in keep:
            for e in reach[C]:
                u,v,hu,hv=edges[e]; edges[e]=(-100,v,hu,hv)
    Q=set(T)
    for v in order:
        if any(edges[e][0] in Q for e in parents[v]): Q.add(v)
    Q-=set(T)
    fixed={e:(R.randrange(2),R.randrange(2)) for v in Q for e in parents[v] if edges[e][0] not in Q}
    candidates=[e for e,(u,v,_,_) in enumerate(edges) if u in T]
    # Actual T port labels are determined by one of two fixed piece phases and offsets.
    phase_T={u:R.randrange(2) for u in T}
    for e in candidates:
        u,v,hu,hv=edges[e]; fixed[e]=(0,phase_T[u]^hu)
    paths={}; want={}; outs={}; incoming={}; starts={}; reserved=set(); roots=[]; rooted_targets=set()
    count_single=count_multi=0
    for C in keep:
        ee=colors[C]; target=edges[ee][0]; assert target in Q
        # Any exterior bit-label pair is satisfied by its sufficient signed condition.
        b_ext,p_ext=R.randrange(2),R.randrange(2)
        r=(1^b_ext)^p_ext^edges[ee][2]
        if len(reach[C])==1:
            first=reach[C][0]; v=edges[first][1]; count_single+=1
            # The unique input determines a path from T to the exit.
            _,path=reach_path(edges,order,parents,[edges[first][0]],target)
            assert path[0]==first
            path.append(ee); des,out,inc=wants(edges,path,(1^b_ext)^p_ext^edges[ee][3])
            u=edges[first][0]; b=des[u]^phase_T[u]; fixed[first]=(b,fixed[first][1])
            if b: roots.append(first); rooted_targets.add(v)
            reserved.update(e for e in parents[v] if edges[e][0] in T)
            # T is not reinserted by the unit algorithm.
            des.pop(u); out.pop(u)
        else:
            # Find a convergence with two parents reachable from distinct T incidences.
            A=ancestry[C]; v=next(v for v in order if v in A and v in Q and all(edges[e][0] in Q or edges[e][0] in T for e in parents[v]))
            count_multi+=1
            _,path=reach_path(edges,order,parents,[v],target); path.append(ee)
            des,out,inc=wants(edges,path,(1^b_ext)^p_ext^edges[ee][3]); starts[v]=des[v]
            reserved.update(e for e in parents[v] if edges[e][0] in T)
        want.update(des); outs.update(out); incoming.update(inc)
        paths[C]=(ee,b_ext,p_ext)
    # Select at most one root per H-piece, avoiding reserved first/convergence targets.
    R.shuffle(candidates)
    for e in candidates:
        u,v,_,_=edges[e]
        if e in reserved or v in rooted_targets or any(edges[f][0]==u for f in roots):continue
        roots.append(e); rooted_targets.add(v); fixed[e]=(1,fixed[e][1])
        for f in parents[v]:
            if f!=e and edges[f][0] not in Q:
                fixed[f]=(0,fixed[f][1])
    # Exterior-selected exit edges of non-kept components cannot occur in Q.
    assert all(ee is None or edges[ee][0] not in Q or C in paths for C,ee in colors.items())
    phase={}; root={}
    for v in order:
        if v not in Q:continue
        ins=[]
        for e in parents[v]:
            u,w,hu,hv=edges[e]
            b,x=(int(root[u]==e),phase[u]^hu) if u in Q else fixed[e]
            ins.append((e,b,x^hv))
        if v in starts:
            assert all(b==0 for e,b,p in ins)
            root[v],phase[v]=outs[v],1^starts[v]
        elif v in want:
            root[v],phase[v]=signed(ins,incoming[v],outs[v],want[v])
        else:root[v],phase[v]=local(ins,True)
        assert all(ok3(b,p,root[v]==e,phase[v]) for e,b,p in ins)
        if v in want: assert phase[v]^int(root[v]==outs[v])==want[v]
    for ee,b,p in paths.values():
        v,_,hu,hv=edges[ee]
        assert ok3(root[v]==ee,phase[v]^hu,b,p)
    return len(Q),count_single,count_multi,len(reserved),len(roots)

def noncrossing_runs():
    # Enumerate restricted-growth words (all partitions, labels up to renaming).
    count=0; best=0
    def visit(a, c):
        nonlocal count,best
        if len(a)>10:return
        if a:
            r=[]
            for i,x in enumerate(a):
                if not r or r[-1][0]!=x:r.append([x,i,i])
                else:r[-1][2]=i
            assert len(r)<=2*c-1
            M={i for _,s,t in r for i in (s,t)}
            for i in range(len(a)):
                if i in M: continue
                for j in range(i,len(a)):
                    if j in M:break
                    assert len(set(a[i:j+1]))<=1
            count+=1; best=max(best,len(r))
        for x in range(min(c+1,5)):
            # Appending x cannot create a,b,a,b when any a,x,a subsequence precedes it.
            if x in a:
                first=a.index(x); before=set(a[:first]); after=set(a[first+1:])
                if before & after:continue
            # The above test catches a,x,a,x ending at the new x, including multiple x occurrences.
            visit(a+[x],max(c,x+1))
    visit([],0)
    return count,best

if __name__=='__main__':
    total=[0]*5
    for _ in range(50000):
        for j,x in enumerate(graph_case()):total[j]+=x
    print('PASS 50000 random forest patches; vertices,singletons,convergences,reservations,roots=',total)
    print('PASS noncrossing words,maxruns=',noncrossing_runs())
