#!/usr/bin/env python3
"""Check stable-gap scheduling, relaxed lifetime, and exact-mask preservation.
No external dependencies. The greedy/DP functions are independent of the ILP
existence proof. All time slots are lists of disjoint (machine,job) operations.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, permutations, product
from random import Random
from functools import lru_cache


def schedule(routes,r):
    groups=defaultdict(list)
    for i,route in enumerate(routes):
        if route: groups[route].append(i)
    s=len(groups); B=2*(s+1)+1
    ops=[]; progress=[0]*len(routes); q={}
    def run_slot(items):
        assert len({c for c,j in items})==len(items)
        assert len({j for c,j in items})==len(items)
        for c,j in items:
            assert routes[j][progress[j]]==c
        for c,j in items:progress[j]+=1
        ops.append(items)
    # Warm up route buffers (or complete all jobs of a small type).
    for route,jobs in groups.items():
        l=len(route);n=len(jobs)
        q[route]=max(0,n-B*(l-1))
        if q[route]==0:
            for i,c in enumerate(route):
                for j in jobs:run_slot([(c,j)])
        else:
            for i,c in enumerate(route):
                for j in jobs[:B*(l-i-1)]:run_slot([(c,j)])
    # Core: one independent balanced sequence per machine.
    load=[sum(q[route] for route in groups if c in route) for c in range(r)]
    L=max(load,default=0)
    words=[]
    for c in range(r):
        cats=[(route,q[route]) for route in groups if c in route and q[route]>0]
        if load[c]<L:cats.append((None,L-load[c]))
        tags=[(Fraction(i,a),j,route) for j,(route,a) in enumerate(cats) for i in range(1,a+1)]
        tags.sort(key=lambda t:(t[0],t[1]))
        words.append([x[2] for x in tags])
    next_job={(route,i):sum(progress[j]>i for j in jobs) for route,jobs in groups.items() for i in range(len(route))}
    for t in range(L):
        slot=[]
        for c in range(r):
            route=words[c][t]
            if route is None:continue
            i=route.index(c); idx=next_job[route,i];j=groups[route][idx]
            slot.append((c,j));next_job[route,i]+=1
        run_slot(slot)
    # Cool down by finishing residual tasks in route order.
    for route,jobs in groups.items():
        for i,c in enumerate(route):
            for j in jobs:
                if progress[j]==i:run_slot([(c,j)])
    assert progress==list(map(len,routes))
    original_load=max((sum(c in route for route in routes) for c in range(r)),default=0)
    assert len(ops)<=original_load+B*sum(len(route)*(len(route)-1) for route in groups)
    return ops,original_load


def schedule_two(routes,r):
    """Optimal unit jobs of length at most two, by bipartite multigraph coloring."""
    out=[[] for _ in range(r)];inc=[[] for _ in range(r)];single=[[] for _ in range(r)]
    edge_jobs=defaultdict(list)
    for j,route in enumerate(routes):
        if len(route)==1:single[route[0]].append(j)
        elif len(route)==2:
            u,v=route;assert u!=v
            out[u].append(j);inc[v].append(j);edge_jobs[u,v].append(j)
        else:assert not route
    D=max([len(q) for q in out+inc],default=0)
    L=max(D+(D>0),max((len(out[c])+len(inc[c])+len(single[c]) for c in range(r)),default=0))
    a=[D-len(q) for q in out];b=[D-len(q) for q in inc]
    for u in range(r):
        for v in range(r):
            k=min(a[u],b[v]);edge_jobs[u,v]+=[-1]*k;a[u]-=k;b[v]-=k
    assert not any(a+b)
    color={}
    for col in range(1,D+1):
        matching={}
        def augment(u,seen):
            for v in range(r):
                if not edge_jobs[u,v] or v in seen:continue
                seen.add(v)
                if v not in matching or augment(matching[v],seen):
                    matching[v]=u;return True
            return False
        for u in range(r):assert augment(u,set())
        for v,u in matching.items():
            j=edge_jobs[u,v].pop()
            if j!=-1:color[j]=col
    slots=[[] for _ in range(L)]
    for c in range(r):
        for i,j in enumerate(sorted(out[c],key=color.get)):slots[i].append((c,j))
        for i,j in enumerate(sorted(inc[c],key=color.get),L-len(inc[c])):slots[i].append((c,j))
        for i,j in enumerate(single[c],len(out[c])):slots[i].append((c,j))
    progress=[0]*len(routes)
    for slot in slots:
        assert len({c for c,j in slot})==len(slot)==len({j for c,j in slot})
        for c,j in slot:
            assert routes[j][progress[j]]==c;progress[j]+=1
    assert progress==list(map(len,routes))
    return slots,L


def exact_route_makespan(routes,r):
    end=tuple(map(len,routes))
    @lru_cache(None)
    def dp(state):
        if state==end:return 0
        possible=[[] for _ in range(r)]
        for i,k in enumerate(state):
            if k<end[i]:possible[routes[i][k]].append(i)
        best=sum(a-b for a,b in zip(end,state))
        for sel in product(*[x or [-1] for x in possible]):
            nxt=list(state)
            for i in sel:
                if i>=0:nxt[i]+=1
            best=min(best,1+dp(tuple(nxt)))
        return best
    return dp((0,)*len(routes))


def masks(n,r,edges,slots):
    p=[1<<i if i<r else 0 for i in range(n)]
    hs=[tuple(p)]
    seen=set()
    for slot in slots:
        used=set();old=p[:]
        for i in slot:
            assert i not in seen;seen.add(i)
            u,v=edges[i];assert u not in used and v not in used;used|={u,v}
            p[u]=p[v]=old[u]|old[v]
        hs.append(tuple(p))
    assert len(seen)==len(edges)
    return hs


def distinguished(r,edges,slots,hs):
    return [t for t,slot in enumerate(slots)
            if hs[t][:r]!=hs[t+1][:r] or any(edges[i][1]<r for i in slot)]


def relax_cost(r,edges,slots,hs,heads_tails=False):
    events=distinguished(r,edges,slots,hs)
    cost=len(events);left=-1
    for right in events+[len(slots)]:
        routes=defaultdict(list)
        for slot in slots[left+1:right]:
            for i in slot:
                c,v=edges[i];assert c<r<=v;routes[v].append(c)
        load=[sum(c in route for route in routes.values()) for c in range(r)]
        if heads_tails:
            bounds=[[(i,len(route)-i-1) for route in routes.values() for i,m in enumerate(route) if m==c] for c in range(r)]
            cost+=max((a+b+count for h in bounds for a in range(r) for b in range(r) if (count:=sum(x>=a and y>=b for x,y in h))),default=0)
        else:cost+=max(load,default=0)
        left=right
    return cost


def rebuild(n,r,edges,slots,two=False):
    hs=masks(n,r,edges,slots)
    events=distinguished(r,edges,slots,hs)
    assert len(events)<=r*(r-1)+r*(r-1)//2
    new=[];relaxed=len(events);left=-1
    ids={e:i for i,e in enumerate(edges)}
    for right in events+[len(slots)]:
        routes=[[] for _ in range(n-r)]
        for slot in slots[left+1:right]:
            for i in slot:
                c,v=edges[i];assert c<r<=v
                routes[v-r].append(c)
        ss,L=(schedule_two if two else schedule)(list(map(tuple,routes)),r);relaxed+=L
        new.extend([[ids[c,r+j] for c,j in slot] for slot in ss])
        if right<len(slots):new.append(slots[right])
        left=right
    assert masks(n,r,edges,new)[-1]==hs[-1]
    assert relaxed==relax_cost(r,edges,slots,hs,two)<=len(slots)
    if two:assert len(new)==relaxed<=len(slots)
    return relaxed,len(new)


def greedy_coloring(r,edges,rng):
    # Generate proper schedules via random ordering plus random compatible
    # insertion into an existing slot; no reliance on reconstruction logic.
    order=list(range(len(edges)));rng.shuffle(order)
    slots=[];used=[]
    for i in order:
        uv=set(edges[i]);possible=[j for j,s in enumerate(used) if not uv&s]
        if possible and rng.random()<0.75:
            j=rng.choice(possible);slots[j].append(i);used[j]|=uv
        else:slots.append([i]);used.append(uv)
    rng.shuffle(slots);return slots


def hitting(h,r):
    return min(s.bit_count() for s in range(1<<r) if all(s&m for m in h if m))


def all_partitions(edges):
    m=len(edges);choices=[]
    for S in range(1,1<<m):
        ids=[i for i in range(m) if S>>i&1]
        if len(set(v for i in ids for v in edges[i]))==2*len(ids):choices.append((S,ids))
    def go(S):
        if not S:yield []
        for bit,ids in choices:
            if bit&S==bit:
                for tail in go(S^bit):yield [ids]+tail
    yield from go((1<<m)-1)


def exhaustive():
    total=0;graphcount=0;gap=0;strength_gap=0;first=None;first2=None
    for r,n in [(2,4),(2,5),(3,4),(3,5)]:
        possible=list(combinations(range(r),2))+list(product(range(r),range(r,n)))
        for E in range(1,1<<len(possible)):
            edges=[e for i,e in enumerate(possible) if E>>i&1]
            if len(edges)>6:continue
            noniso={v for e in edges for v in e}
            if len(noniso)!=n:continue
            R=[10**9]*(r+1);RH=R[:];OPT=R[:]
            for slots in all_partitions(edges):
                hs=masks(n,r,edges,slots);k=hitting(hs[-1],r)
                lb=relax_cost(r,edges,slots,hs);lbh=relax_cost(r,edges,slots,hs,True)
                assert lb<=lbh<=len(slots)
                for j in range(k+1):
                    R[j]=min(R[j],lb);RH[j]=min(RH[j],lbh);OPT[j]=min(OPT[j],len(slots))
                total+=1
            graphcount+=1
            for k,(lb,lbh,op) in enumerate(zip(R,RH,OPT)):
                if lb<op:
                    gap+=1
                    if first is None:first=(r,n,edges,k,lb,op)
                if lbh<op:
                    strength_gap+=1
                    if first2 is None:first2=(r,n,edges,k,lbh,op)
    return graphcount,total,gap,strength_gap,first,first2


def main():
    rng=Random(321684); tests=0; jobs=0; core=0;max_extra=0
    for _ in range(300):
        r=rng.randrange(1,8);typ=[]
        for _ in range(rng.randrange(1,12)):
            k=rng.randrange(1,r+1);typ.append(tuple(rng.sample(range(r),k)))
        routes=[route for route in typ for _ in range(rng.randrange(1,100))]
        ss,L=schedule(routes,r);tests+=1;jobs+=len(routes)
        max_extra=max(max_extra,len(ss)-L)
    graph_tests=0;edges_tested=0
    for _ in range(1000):
        r=rng.randrange(1,8);n=r+rng.randrange(1,51)
        edges=[e for e in combinations(range(r),2) if rng.random()<0.35]
        for v in range(r,n):
            edges.extend((c,v) for c in rng.sample(range(r),rng.randrange(1,r+1)))
        slots=greedy_coloring(r,edges,rng)
        rebuild(n,r,edges,slots);graph_tests+=1;edges_tested+=len(edges)
    print(f'PASS routes={tests} jobs={jobs} max_additive_overhead={max_extra} gap_rebuilds={graph_tests} edges={edges_tested}',flush=True)
    print('EXHAUSTIVE',exhaustive(),flush=True)
    from itertools import combinations_with_replacement
    two_cases=0;two_large=0;two_graphs=0
    for r in range(1,5):
        typ=[(c,) for c in range(r)]+list(permutations(range(r),2))
        for n in range(1,5):
            for routes in combinations_with_replacement(typ,n):
                ss,L=schedule_two(routes,r);assert L==exact_route_makespan(routes,r)
                two_cases+=1
    for _ in range(500):
        r=rng.randrange(1,9);routes=[tuple(rng.sample(range(r),rng.randrange(1,min(2,r)+1))) for _ in range(rng.randrange(1,600))]
        ss,L=schedule_two(routes,r);two_large+=1
        n=r+rng.randrange(1,61)
        edges=[e for e in combinations(range(r),2) if rng.random()<0.3]
        for v in range(r,n):edges.extend((c,v) for c in rng.sample(range(r),rng.randrange(1,min(2,r)+1)))
        rebuild(n,r,edges,greedy_coloring(r,edges,rng),True);two_graphs+=1
    print(f'PASS two_operation_exact={two_cases} two_operation_large={two_large} exact_gap_rebuilds={two_graphs}',flush=True)

if __name__=='__main__':main()
