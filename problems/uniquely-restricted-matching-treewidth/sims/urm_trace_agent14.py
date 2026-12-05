#!/usr/bin/env python3
"""Reference trace DP for maximum uniquely restricted matching.
Uses supplied elimination order (not a treewidth finder).
Test: python urm_trace_agent14.py --atlas 7
Requires networkx only for test harness. Core uses Python stdlib.
"""
from itertools import combinations
from functools import lru_cache
from collections import defaultdict
import argparse, random, time

def norm(parts):
    return tuple(sorted(p for p in parts if p))

def block(p,x):
    return next((z for z in p if z & x),0)

def union(p,q):
    out=list(p)
    for z in q:
        hit=[a for a in out if a&z]
        for a in hit:
            out.remove(a); z |= a
        out.append(z)
    return norm(out)

def edge(p,u,v):
    a,b=block(p,u),block(p,v)
    if not a or not b or a==b: return p
    return norm([z for z in p if z!=a and z!=b]+[a|b])

def cut(p,sides):
    if not sides: return p
    a,b=sides
    assert a and b and not a&b and a|b in p
    return norm([z for z in p if z!=(a|b)]+[a,b])

def sides_in(p,sides):
    """Return full component masks, or None if sides become connected."""
    if not sides: return ()
    a,b=(block(p,z) for z in sides)
    assert a and b
    return None if a==b else norm((a,b))

def add_event(events,before,remove,owned,sides,after):
    if sides:
        assert sides[0]|sides[1] in before, (before,sides)
    assert not (remove & sum(after))
    if remove or sides or after!=before:
        events.append((remove,owned,sides,after))

def put(out,state,score):
    if score>out.get(state,-1): out[state]=score

EMPTY=((),())

def introduce_vertex(dp,v):
    out={}
    for (p,events),score in dp.items():
        put(out,(p,events),score)
        n=len(events)
        for j in range(n+1):
            prev=p if j==0 else events[j-1][3]
            ev=[(r,o,s,norm(a+(v,))) for r,o,s,a in events[:j]]
            ev.append((v,False,(),prev))
            ev.extend(events[j:])
            put(out,(norm(p+(v,)),tuple(ev)),score)
        for j,(r,o,s,a) in enumerate(events):
            if r and r.bit_count()==1 and not o:
                ev=[(rr,oo,ss,norm(aa+(v,))) for rr,oo,ss,aa in events[:j]]
                ev.append((r|v,False,(),a))
                ev.extend(events[j+1:])
                put(out,(norm(p+(v,)),tuple(ev)),score)
    return out

def introduce_edge(dp,u,v):
    out={}
    for (p,events),score in dp.items():
        if not (block(p,u) and block(p,v)):
            put(out,(p,events),score); continue
        jmatch=next((j for j,(r,o,s,a) in enumerate(events) if r==u|v and not o),None)
        for chosen in (False,True) if jmatch is not None else (False,):
            init=edge(p,u,v); prev=p; ev=[]
            for j,(r,o,s,a) in enumerate(events):
                before=edge(prev,u,v)
                if chosen and j==jmatch:
                    cp=prev
                    ns=sides_in(cp,(u,v))
                    if ns is None: break
                    o=True
                else:
                    cp=edge(cut(prev,s),u,v)
                    ns=sides_in(cp,s)
                    if ns is None: break
                after=edge(a,u,v)
                add_event(ev,before,r,o,ns,after)
                prev=a
            else:
                put(out,(init,tuple(ev)),score+chosen)
    return out

def forget_vertex(dp,v):
    out={}
    def strip(p): return norm(tuple(z&~v for z in p))
    for (p,events),score in dp.items():
        if not block(p,v):
            put(out,(p,events),score); continue
        if not next(o for r,o,s,a in events if r&v): continue
        init=strip(p); prev=init; ev=[]
        for r,o,s,a in events:
            r &= ~v
            ns=strip(s)
            if len(ns)!=2: ns=()
            after=strip(a)
            add_event(ev,prev,r,o,ns,after)
            prev=after
        put(out,(init,tuple(ev)),score)
    return out

def signature(state):
    p,events=state
    return (sum(p),tuple(r for r,o,s,a in events if r))

def join_dp(dp1,dp2):
    out={}; groups=defaultdict(list)
    for st,score in dp2.items(): groups[signature(st)].append((st,score))
    for (p,ev1),s1 in dp1.items():
        for (q,ev2),s2 in groups[signature((p,ev1))]:
            n,m=len(ev1),len(ev2); init=union(p,q)
            def rec(i,j,ev):
                if i==n and j==m:
                    put(out,(init,tuple(ev)),s1+s2); return
                pi=p if i==0 else ev1[i-1][3]
                qj=q if j==0 else ev2[j-1][3]
                a=ev1[i] if i<n else None
                b=ev2[j] if j<m else None
                choices=[]
                if a and not a[0]: choices.append((True,False))
                if b and not b[0]: choices.append((False,True))
                if a and b and a[0] and a[0]==b[0]: choices.append((True,True))
                before=union(pi,qj)
                for x,y in choices:
                    r=(a[0] if x else b[0]); o1=x and a[1]; o2=y and b[1]
                    if o1 and o2: continue
                    cp=union(cut(pi,a[2]) if x else pi,cut(qj,b[2]) if y else qj)
                    sides=(a[2] if o1 else b[2] if o2 else ())
                    ns=sides_in(cp,sides)
                    if ns is None: continue
                    after=union(a[3] if x else pi,b[3] if y else qj)
                    evnew=list(ev)
                    add_event(evnew,before,r,bool(o1 or o2),ns,after)
                    rec(i+x,j+y,evnew)
            rec(0,0,[])
    return out

def solve(n,edges,order=None,stats=None):
    """Vertices 0,...,n-1. Simple graph. Return maximum URM cardinality."""
    if order is None: order=list(range(n))
    pos={v:i for i,v in enumerate(order)}
    adj=[set() for _ in range(n)]
    for u,v in edges: adj[u].add(v); adj[v].add(u)
    children=[[] for _ in range(n+1)]; bags=[set() for _ in range(n+1)]
    for v in order:
        later={u for u in adj[v] if pos[u]>pos[v]}
        bags[v]=later|{v}
        par=min(later,key=pos.__getitem__) if later else n
        children[par].append(v)
        for u,w in combinations(later,2): adj[u].add(w); adj[w].add(u)
    owned=[[] for _ in range(n+1)]
    for u,v in edges:
        # Every edge is processed in the bag of its earlier endpoint.
        owned[min((u,v),key=pos.__getitem__)].append((u,v))
    peak=1
    def run(v):
        nonlocal peak
        b=bags[v]; tables=[]
        for c in children[v]:
            t=run(c)
            for u in sorted(bags[c]-b): t=forget_vertex(t,1<<u)
            for u in sorted(b-bags[c]): t=introduce_vertex(t,1<<u); peak=max(peak,len(t))
            tables.append(t)
        if tables:
            t=tables[0]
            for s in tables[1:]: t=join_dp(t,s); peak=max(peak,len(t))
        else:
            t={EMPTY:0}
            for u in sorted(b): t=introduce_vertex(t,1<<u); peak=max(peak,len(t))
        for u,w in owned[v]: t=introduce_edge(t,1<<u,1<<w); peak=max(peak,len(t))
        return t
    ans=run(n)[EMPTY]
    if stats is not None: stats.update(width=max((len(b)-1 for b in bags),default=-1),peak=peak)
    return ans

def brute(n,edges):
    adj=[0]*n
    for u,v in edges: adj[u]|=1<<v;adj[v]|=1<<u
    @lru_cache(None)
    def pm(s):
        if not s:return 1
        v=(s&-s).bit_length()-1; q=s^(1<<v); t=adj[v]&q; ans=0
        while t and ans<2:
            bit=t&-t;t^=bit;ans+=pm(q^bit)
        return min(ans,2)
    return max(s.bit_count()//2 for s in range(1<<n) if s.bit_count()%2==0 and pm(s)==1)

def minfill_order(n,edges):
    adj=[set() for _ in range(n)]
    for u,v in edges:adj[u].add(v);adj[v].add(u)
    live=set(range(n));out=[]
    while live:
        def key(v):
            a=adj[v]&live
            return (sum(y not in adj[x] for x,y in combinations(a,2)),len(a),v)
        v=min(live,key=key);out.append(v);a=adj[v]&live
        for x,y in combinations(a,2):adj[x].add(y);adj[y].add(x)
        live.remove(v)
    return out

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--atlas',type=int,default=5);ap.add_argument('--random',type=int,default=0);args=ap.parse_args()
    import networkx as nx
    start=time.monotonic(); total=0;peak=0;hist=defaultdict(int)
    for g in nx.graph_atlas_g():
        n=len(g)
        if n>args.atlas:continue
        e=list(g.edges());st={};a=solve(n,e,minfill_order(n,e),st);b=brute(n,e)
        assert a==b,(n,e,a,b,st)
        total+=1;peak=max(peak,st['peak']);hist[st['width']]+=1
        if total%100==0:print('atlas',total,'peak',peak,'elapsed',round(time.monotonic()-start,2),flush=True)
    rng=random.Random(14012004)
    for j in range(args.random):
        n=rng.randrange(2,11);p=rng.uniform(.05,.4);e=[(u,v) for u,v in combinations(range(n),2) if rng.random()<p];st={}
        a=solve(n,e,minfill_order(n,e),st);b=brute(n,e);assert a==b,(n,e,a,b,st)
        total+=1;peak=max(peak,st['peak']);hist[st['width']]+=1
    print('PASS',total,'peak',peak,'width histogram',dict(sorted(hist.items())),'seconds',round(time.monotonic()-start,2))
