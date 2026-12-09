#!/usr/bin/env python3
"""Independent exact diagnostics for VC-2 / one activation / snapshot degree 2 DP.
Also replays 3-center and 2-center reductions from cubic Vertex Cover.
"""
from itertools import product, combinations
from random import Random
from math import inf
from width_two_single_activation_agent31 import matching


def simulate(n, schedule, seeds):
    blue=seeds
    for edges in schedule:
        adj=[0]*n
        for a,b in edges:
            adj[a]|=1<<b; adj[b]|=1<<a
        nxt=blue
        for a in range(n):
            white=adj[a]&~blue
            if blue>>a&1 and white and not white&(white-1):nxt|=white
        blue=nxt
    return blue==(1<<n)-1


def brute(n,schedule,weights):
    return min(sum(w for i,w in enumerate(weights) if s>>i&1)
               for s in range(1<<n) if simulate(n,schedule,s))


def opt(n,schedule,weights):
    # Cover vertices 0,1. Return exact weighted optimum; isolated leaves included.
    neigh=[{} for _ in range(n)]
    for t,edges in enumerate(schedule,1):
        deg=[0]*n
        for a,b in edges:
            assert min(a,b)<2 and b not in neigh[a]
            neigh[a][b]=t;neigh[b][a]=t;deg[a]+=1;deg[b]+=1
        assert max(deg,default=0)<=2
    tl=[{0,*neigh[c].values()} for c in (0,1)]
    def direction(a,b,t):
        if a<t and b==t:return 1
        if b<t and a==t:return -1
        return 0
    best=inf
    for times in product(*tl):
        ta,tb=times
        cc=neigh[0].get(1)
        cm=[0, direction(ta,tb,cc)] if cc else [0]
        for ccmark in set(cm):
            costs={}; states={}
            for v in range(2,n):
                ns=sorted(neigh[v]); options=[]
                for t in {0,*neigh[v].values()}:
                    marks=[[0,direction(t,times[c],neigh[v][c])] for c in ns]
                    for ms in product(*[set(m) for m in marks]):
                        # Leaf mark +1 means leaf forces center; -1 incoming.
                        if t and -1 not in ms:continue
                        if any(m==1 and sum(times[h]>=neigh[v][c] for h in ns if neigh[v][h]==neigh[v][c])!=1 for c,m in zip(ns,ms)):continue
                        options.append((t,dict(zip(ns,ms))))
                if not options:break
                states[v]=options;costs[v]=[weights[v] if t==0 else 0 for t,_ in options]
            if len(states)!=n-2:continue
            pairs={}; bad=False
            for c in (0,1):
                for t in set(neigh[c].values()):
                    fixed=[];vs=[]
                    for v,tt in neigh[c].items():
                        if tt!=t:continue
                        if v<2:fixed.append((times[v],ccmark if c==0 else -ccmark))
                        else:vs.append(v)
                    def ok(items):
                        data=fixed+[(s[0],-s[1][c]) for s in items]
                        # Center mark +1 outgoing; -1 incoming.
                        return (times[c]!=t or any(m==-1 for _,m in data)) and (not any(m==1 for _,m in data) or sum(a>=t for a,_ in data)==1)
                    if not vs:
                        if not ok([]):bad=True;break
                    elif len(vs)==1:
                        v=vs[0]
                        costs[v]=[w if ok([s]) else inf for s,w in zip(states[v],costs[v])]
                    else:
                        a,b=sorted(vs); key=(a,b)
                        tab=[[ok([s1,s2]) for s2 in states[b]] for s1 in states[a]]
                        if key in pairs:
                            tab=[[u and v for u,v in zip(row1,row2)] for row1,row2 in zip(pairs[key],tab)]
                        pairs[key]=tab
                if bad:break
            if bad:continue
            graph={v:[] for v in states}
            for a,b in pairs:graph[a].append(b);graph[b].append(a)
            assert all(len(ns)<=2 for ns in graph.values())
            def compat(a,i,b,j):return pairs[(a,b)][i][j] if a<b else pairs[(b,a)][j][i]
            remaining=set(graph);total=sum(weights[c] for c in (0,1) if times[c]==0)
            while remaining:
                root=next(iter(remaining));comp={root};q=[root]
                for a in q:
                    for b in graph[a]:
                        if b not in comp:comp.add(b);q.append(b)
                remaining-=comp
                start=next((v for v in comp if len(graph[v])<=1),root)
                order=[start]
                while True:
                    nxt=next((v for v in graph[order[-1]] if v not in order),None)
                    if nxt is None:break
                    order.append(nxt)
                assert set(order)==comp
                cycle=len(comp)>2 and len(graph[start])==2
                val=inf
                for i0 in range(len(states[start])):
                    dp=[inf]*len(states[start]);dp[i0]=costs[start][i0]
                    for a,b in zip(order,order[1:]):
                        dp=[costs[b][j]+min((dp[i] for i in range(len(dp)) if compat(a,i,b,j)),default=inf) for j in range(len(states[b]))]
                    val=min(val,min((x for j,x in enumerate(dp) if not cycle or compat(order[-1],j,start,i0)),default=inf))
                total+=val
            best=min(best,total)
    return best


def schedule_from_times(n,values):
    edges=[(a,b) for a,b in combinations(range(n),2) if a<2]
    rounds=[[] for _ in range(max(values,default=0))]
    for e,t in zip(edges,values):
        if t:rounds[t-1].append(e)
    if any(max((sum(v in e for e in rr) for v in range(n)),default=0)>2 for rr in rounds):return None
    return rounds


def colored_contacts(n, edges):
    chosen=matching(n,edges)
    hubs=list(range(n));elements=list(range(n,n+len(edges)))
    ports={(v,e):n+len(edges)+i for i,(v,e) in enumerate((v,e) for e,uv in enumerate(edges) for v in uv if chosen[v]!=e)}
    first={};second={}
    for v in range(n):
        for color,p in enumerate((p for (u,e),p in ports.items() if u==v),1):first[p]=color
    for e,uv in enumerate(edges):
        pp=[ports[v,e] for v in uv if (v,e) in ports]
        if len(pp)==1:second[pp[0]]=3-first[pp[0]]
        elif first[pp[0]]!=first[pp[1]]:
            for p in pp:second[p]=3-first[p]
        else:second[pp[0]]=3-first[pp[0]];second[pp[1]]=3
    contacts=[(first[p],(v,p)) for (v,e),p in ports.items()]+[(second[p],(p,elements[e])) for (v,e),p in ports.items()]+[(3,(v,elements[chosen[v]])) for v in range(n)]+[(6-first[p]-second[p],(p,)) for p in ports.values()]
    return n+len(edges)+len(ports),contacts


def contact_simulator(n,sched):
    rounds=[]
    for rr in sched:
        centers=set.intersection(*(set(e) for e in rr));assert centers
        c=next(iter(centers));leaves=sum(1<<next(v for v in e if v!=c) for e in rr)
        rounds.append((1<<c,leaves))
    def run(blue):
        for c,leaves in rounds:
            if blue&c:
                white=leaves&~blue
                if white and not white&(white-1):blue|=white
            elif blue&leaves:blue|=c
        return blue==(1<<n)-1
    return run


def reduction_check(n,edges,rng):
    l,contacts=colored_contacts(n,edges)
    vc=lambda s:all(s>>a&1 or s>>b&1 for a,b in edges)
    target=min(s.bit_count() for s in range(1<<n) if vc(s))
    count=0
    for k in (2,3):
        # Each center has a private compulsory support; all are blue at contact times.
        centers=list(range(l,l+k));supports=list(range(l+k,l+2*k))
        sched=[[(c,s)] for c,s in zip(centers,supports)]
        seen={}
        for col,vs in contacts:
            c=centers[(col-1)%k]
            rr=[(v,c) for v in vs];sched.append(rr)
            for e in rr:seen[e]=seen.get(e,0)+1
        assert max(seen.values()) <= (2 if k==2 else 1)
        base=sum(1<<c for c in centers)
        run=contact_simulator(l+2*k,sched)
        for s in range(1<<n):
            if vc(s):assert run(base|s);count+=1
        seeds=range(1<<l) if n==4 else [sum(1<<v for v in c) for sz in range(target+1) for c in combinations(range(l),sz)]+[rng.randrange(1<<l) for _ in range(2500)]
        found=inf
        for s in seeds:
            if run(base|s):found=min(found,s.bit_count())
            count+=1
        assert found==target
    # VC 2, multiplicity 1, degree 3: bipartite incidence time graph.
    l=2*len(edges);c0=l;c1=l+1;s0=l+2;s1=l+3
    sched=[[(c0,s0)],[(c1,s1)]]
    for v in range(n):sched.append([(c0,2*i+j) for i,e in enumerate(edges) for j,u in enumerate(e) if u==v])
    for i in range(len(edges)):sched.append([(c1,2*i),(c1,2*i+1)])
    base=(1<<c0)|(1<<c1);goal=l-(n+len(edges))+target
    found=inf
    run=contact_simulator(l+4,sched)
    seeds=range(1<<l) if n<=6 else [sum(1<<v for v in c) for sz in range(goal+1) for c in combinations(range(l),sz)]
    for s in seeds:
        if run(base|s):found=min(found,s.bit_count())
        count+=1
    assert found==goal,(found,goal)
    return count


def main():
    rng=Random(3112026);count=0
    for n in (2,3,4,5):
        m=2*n-3
        for values in product(range(3 if n<=4 else 2),repeat=m):
            sched=schedule_from_times(n,values)
            if sched is None:continue
            w=[rng.randrange(7) for _ in range(n)]
            assert opt(n,sched,w)==brute(n,sched,w),(n,sched,w,opt(n,sched,w),brute(n,sched,w))
            count+=1
    for _ in range(1500):
        n=rng.randrange(2,9);m=2*n-3;vals=tuple(rng.randrange(7) for _ in range(m));sched=schedule_from_times(n,vals)
        if sched is None:continue
        w=[rng.randrange(10) for _ in range(n)]
        assert opt(n,sched,w)==brute(n,sched,w),(n,sched,w)
        count+=1
    print('Exact weighted VC2 DP comparisons:',count,flush=True)
    K4=list(combinations(range(4),2));K33=[(u,v) for u in range(3) for v in range(3,6)]
    prism=[(0,1),(1,2),(0,2),(3,4),(4,5),(3,5),(0,3),(1,4),(2,5)]
    total=0
    for n,e in [(4,K4),(6,K33),(6,prism)]:
        c=reduction_check(n,e,rng);total+=c;print('Cubic input',n,'boundary reduction checks',c,flush=True)
    print('Total boundary checks:',total)

if __name__=='__main__':main()
