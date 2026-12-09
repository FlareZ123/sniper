#!/usr/bin/env python3
"""Six-incidence palette: exact fixed-table allocation and one-sided matching.
All graph pieces are (u,v,L), v=None for a private pendant, and hubs 0..n-1.
A return u=v has length >=3. Fresh interiors and simple expanded graph.
Standard library only.  DP uses a width-two elimination order; not a solver
for unrestricted palettes.  Matching is a separate sufficient criterion.
"""
from collections import defaultdict, deque
from itertools import product
from math import gcd
import random

C=range(3)


def marker_pair(b,d):
    if b==0:return 1,1
    if b==1:return (2,2) if d%2==0 else (3,2)
    if d%2:return 1,2
    return (3,3) if d%3==2 else (1,3)


def profile(b,d):
    a,c=marker_pair(b,d)
    p=[0]*3
    p[b]=d-a-c;p[(b+1)%3]=a;p[(b+2)%3]=c
    return tuple(p)


def unit(a):return tuple(int(i==a) for i in C)
def pair(a,b):return tuple(int(i==a)+int(i==b) for i in C)
def primitive(p,q):return gcd(*(abs(a-b) for a,b in zip(p,q)))==1


def degrees(n,paths):
    d=[0]*n
    for u,v,L in paths:
        assert 0<=u<n and (v is None or 0<=v<n)
        assert L>=1 and (u!=v or L>=3)
        d[u]+=1
        if v is not None:d[v]+=1
    return d


def elimination(n,paths):
    """Degree-two deletion and fill, exact recognition of treewidth <=2."""
    adj=[set() for _ in range(n)]
    for u,v,L in paths:
        if v is not None and u!=v:
            adj[u].add(v);adj[v].add(u)
    q=deque(i for i in range(n) if len(adj[i])<=2)
    seen=set();order=[];later={}
    while q:
        u=q.popleft()
        if u in seen or len(adj[u])>2:continue
        vs=tuple(sorted(adj[u]));later[u]=vs
        seen.add(u);order.append(u)
        for v in vs:adj[v].remove(u)
        if len(vs)==2:
            v,w=vs;adj[v].add(w);adj[w].add(v)
        for v in vs:
            if len(adj[v])<=2:q.append(v)
        adj[u].clear()
    return (order,later) if len(order)==n else None


def bulk_coloring(order,later):
    b={}
    for u in reversed(order):b[u]=next(c for c in C if all(c!=b[v] for v in later[u]))
    return [b[u] for u in range(len(order))]


def fill_word(L,a,b,p,q):
    """Linear finite-state path-word fill; endpoint q=None means a leaf."""
    if L==1:
        assert b is None or a==b
        return [a]
    # One predecessor per state (last two colors, or sentinel 3 first).
    states={(3,a)}; history=[]
    for i in range(1,L):
        nxt={}
        for prev,last in states:
            for x in C if b is None or i!=L-1 else (b,):
                if prev!=3 and prev==x:continue
                if i==1 and not primitive(p,pair(a,x)):continue
                if i==L-1 and q is not None and not primitive(q,pair(last,x)):continue
                nxt.setdefault((last,x),(prev,last))
        assert nxt,(L,a,b,p,q,i)
        history.append(nxt);states=set(nxt)
    state=min(states);word=[state[1]]
    for h in reversed(history):
        state=h[state];word.append(state[1])
    return word[::-1]


def fill_all(n,paths,bulks,ends):
    d=degrees(n,paths);p=[profile(b,d[u]) for u,b in enumerate(bulks)]
    return [fill_word(L,a,b,p[u],None if v is None else p[v]) for (u,v,L),(a,b) in zip(paths,ends)]


def literal(n,paths,words,bulks=None):
    adj=[[] for _ in range(n)];edges=set()
    for (u,v,L),w in zip(paths,words):
        assert len(w)==L
        prev=u
        for i,c in enumerate(w):
            if i==L-1 and v is not None:nxt=v
            else:nxt=len(adj);adj.append([])
            e=tuple(sorted((prev,nxt)))
            assert prev!=nxt and e not in edges
            edges.add(e);adj[prev].append(c);adj[nxt].append(c);prev=nxt
    ps=[tuple(a.count(c) for c in C) for a in adj]
    if bulks is not None:
        for u,b in enumerate(bulks):assert ps[u]==profile(b,len(adj[u])),(u,b,ps[u],profile(b,len(adj[u])))
    for u,v in edges:assert primitive(ps[u],ps[v]),(u,v,ps[u],ps[v])
    return len(edges)


def resource_matching(n,paths,bulks,order,allow_leaves=True):
    """Exact resource matching for the one-sided L3 sufficient scheme.
    Returning L3 resources are mandatory. Direct edges use later bulk.
    L2 distinct paths use both backgrounds; L3 distinct paths may choose
    at most one marker, the common third color. Long endpoints independent.
    """
    d=degrees(n,paths);p=[profile(b,d[u]) for u,b in enumerate(bulks)]
    if any(min(x)<0 for x in p):return None
    if any(v is not None and u!=v and bulks[u]==bulks[v] for u,v,L in paths):return None
    pos={u:i for i,u in enumerate(order)}
    deficit={(u,c):p[u][c] for u in range(n) for c in C if c!=bulks[u]}
    ends=[];resources=[];mandatory=[]
    def add(choices,required=False):
        i=len(resources);resources.append(choices)
        if required:mandatory.append(i)
    # Resource choice: (hub,color,physical path,side).
    for e,(u,v,L) in enumerate(paths):
        bu=bulks[u];bv=None if v is None else bulks[v]
        if L==1 and v is not None:
            if pos[u]<pos[v]:deficit[u,bv]-=1;ends.append([bv,bv])
            else:deficit[v,bu]-=1;ends.append([bu,bu])
            continue
        ends.append([bu,bv])
        if v is None:
            if L>1 or allow_leaves:
                add([(u,c,e,0) for c in C if c!=bu and (L>1 or primitive(p[u],unit(c)))])
        elif L>=4:
            add([(u,c,e,0) for c in C if c!=bu]);add([(v,c,e,1) for c in C if c!=bv])
        elif L==3:
            if u==v:add([(u,c,e,0) for c in C if c!=bu],True)
            else:
                t=3-bu-bv;add([(u,t,e,0),(v,t,e,1)])
        else:assert L==2 and u!=v
    if any(x<0 for x in deficit.values()):return None
    slots=[];index=defaultdict(list)
    for key,k in deficit.items():
        for _ in range(k):index[key].append(len(slots));slots.append(key)
    radj=[];sadj=[[] for _ in slots];choice={}
    for r,opts in enumerate(resources):
        ss=[]
        for u,c,e,j in opts:
            for s in index[u,c]:
                ss.append(s);sadj[s].append(r);choice[r,s]=(e,j,c)
        radj.append(ss)
    rm=[-1]*len(resources);sm=[-1]*len(slots)
    # Augment from mandatory resources to any unmatched slot.
    def augment_resource(start):
        parent={start:-1};queue=deque([start]);seen=set()
        while queue:
            r=queue.popleft()
            for s in radj[r]:
                if s in seen:continue
                seen.add(s);rr=sm[s]
                if rr==-1:
                    while r!=-1:
                        old=rm[r];rm[r]=s;sm[s]=r;s=old;r=parent[r]
                    return True
                if rr not in parent:parent[rr]=r;queue.append(rr)
        return False
    for r in mandatory:
        if rm[r]<0 and not augment_resource(r):return None
    # Augment from unmatched demand slots. Previously matched resources remain
    # matched after every augmentation, including all mandatory resources.
    def augment_slot(start):
        parent={start:-1};queue=deque([start]);seen=set()
        while queue:
            s=queue.popleft()
            for r in sadj[s]:
                if r in seen:continue
                seen.add(r);ss=rm[r]
                if ss==-1:
                    while s!=-1:
                        old=sm[s];sm[s]=r;rm[r]=s;r=old;s=parent[s]
                    return True
                if ss not in parent:parent[ss]=s;queue.append(ss)
        return False
    for s in range(len(slots)):
        if sm[s]<0 and not augment_slot(s):return None
    assert all(rm[r]>=0 for r in mandatory)
    for r,s in enumerate(rm):
        if s>=0:
            e,j,c=choice[r,s];ends[e][j]=c
    return fill_all(n,paths,bulks,ends)


# Exact factor DP.  A state at u is (bulk, count of bulk+1, count of bulk+2).
# Each value is an immutable binary witness DAG (leaf=(piece,first,last)).
def marker_state(b,a):return (b,int(a==(b+1)%3),int(a==(b+2)%3))
def state_add(x,y,cap):
    if x[0]!=y[0]:return None
    z=(x[0],x[1]+y[1],x[2]+y[2])
    return z if z[1]<=cap[z[0]][0] and z[2]<=cap[z[0]][1] else None


def combine(F,G,caps):
    vs,A=F;ws,B=G
    us=tuple(sorted(set(vs)|set(ws)));share=tuple(sorted(set(vs)&set(ws)))
    assert len(us)<=3
    vi={u:i for i,u in enumerate(vs)};wi={u:i for i,u in enumerate(ws)}
    # Match shared bulk colors first; then use exact capped additions.
    groups=defaultdict(list)
    for y,wy in B.items():groups[tuple(y[wi[u]][0] for u in share)].append((y,wy))
    out={}
    for x,wx in A.items():
        for y,wy in groups.get(tuple(x[vi[u]][0] for u in share),()):
            z=[]
            for u in us:
                if u not in vi:z.append(y[wi[u]])
                elif u not in wi:z.append(x[vi[u]])
                else:
                    t=state_add(x[vi[u]],y[wi[u]],caps[u])
                    if t is None:break
                    z.append(t)
            else:out.setdefault(tuple(z),(wx,wy))
    return us,out


def piece_factor(e,piece,allowed,profiles,caps):
    u,v,L=piece;tab={}
    if v is None:
        for bu in allowed[u]:
            for a in C:
                if L==1 and not primitive(profiles[u][bu],unit(a)):continue
                z=marker_state(bu,a)
                if z[1]<=caps[u][bu][0] and z[2]<=caps[u][bu][1]:tab.setdefault((z,),(e,a,None))
        return (u,),tab
    if u==v:
        for bu in allowed[u]:
            for a,b in product(C,repeat=2):
                if L==3 and a==b:continue
                z=state_add(marker_state(bu,a),marker_state(bu,b),caps[u])
                if z is not None:tab.setdefault((z,),(e,a,b))
        return (u,),tab
    for bu,bv in product(allowed[u],allowed[v]):
        p,q=profiles[u][bu],profiles[v][bv]
        if L==1:
            if not primitive(p,q):continue
            pairs=((a,a) for a in C)
        elif L==2:pairs=((a,b) for a,b in product(C,repeat=2) if primitive(p,pair(a,b)) and primitive(q,pair(a,b)))
        elif L==3:pairs=((a,b) for a,b in product(C,repeat=2) if a!=b)
        else:pairs=product(C,repeat=2)
        for a,b in pairs:
            x,y=marker_state(bu,a),marker_state(bv,b)
            if x[1]>caps[u][bu][0] or x[2]>caps[u][bu][1] or y[1]>caps[v][bv][0] or y[2]>caps[v][bv][1]:continue
            tab.setdefault((x,y) if u<v else (y,x),(e,a,b))
    return tuple(sorted((u,v))),tab


def fixed_table_dp(n,paths,order=None):
    """Exact existence for the six-incidence table, with all endpoint colors
    and bulk choices allowed. Does not require proper bulk coloring when
    literal profile comparisons already hold. Linear in piece count at fixed
    width two, with large constants; rejects invalid input treewidth.
    """
    if order is None:
        z=elimination(n,paths)
        if z is None:raise ValueError('not width two')
        order,_=z
    pos={u:i for i,u in enumerate(order)}
    d=degrees(n,paths)
    caps=[[marker_pair(b,d[u]) for b in C] for u in range(n)]
    profiles=[[profile(b,d[u]) for b in C] for u in range(n)]
    allowed=[[b for b in C if min(profiles[u][b])>=0] for u in range(n)]
    if any(not a for a in allowed):return None
    buckets=[[] for _ in range(n)];roots=[]
    def push(F):
        if F[0]:buckets[min(F[0],key=pos.get)].append(F)
        else:roots.append(F)
    for u in range(n):push(((u,),{((b,0,0),):None for b in allowed[u]}))
    for e,p in enumerate(paths):push(piece_factor(e,p,allowed,profiles,caps))
    for u in order:
        fs=buckets[u];fs.sort(key=lambda F:(len(F[0]),len(F[1])))
        F=fs[0]
        for G in fs[1:]:
            F=combine(F,G,caps)
            if not F[1]:return None
        vs,tab=F;j=vs.index(u);ws=vs[:j]+vs[j+1:];out={}
        for key,w in tab.items():
            b,a,c=key[j]
            if (a,c)==caps[u][b]:out.setdefault(key[:j]+key[j+1:],(('bulk',u,b),w))
        if not out:return None
        push((ws,out))
    ends=[None]*len(paths);bs=[None]*n;stack=[F[1][()] for F in roots]
    while stack:
        x=stack.pop()
        if x is None:continue
        if len(x)==2:stack.extend(x)
        elif x[0]=='bulk':_,u,b=x;bs[u]=b
        else:e,a,b=x;ends[e]=(a,b)
    assert all(x is not None for x in ends+bs)
    return bs,fill_all(n,paths,bs,ends)


def brute_typed(n,paths):
    """Independent endpoint exhaustive check for very small instances."""
    d=degrees(n,paths)
    for bs in product(C,repeat=n):
        ps=[profile(b,d[u]) for u,b in enumerate(bs)]
        if any(min(p)<0 for p in ps):continue
        opts=[]
        for u,v,L in paths:
            if v is None:
                opts.append([(a,None) for a in C if L>1 or primitive(ps[u],unit(a))])
            elif L==1:opts.append([(a,a) for a in C] if primitive(ps[u],ps[v]) else [])
            elif L==2:opts.append([(a,b) for a,b in product(C,repeat=2) if primitive(ps[u],pair(a,b)) and primitive(ps[v],pair(a,b))])
            elif L==3:opts.append([(a,b) for a,b in product(C,repeat=2) if a!=b])
            else:opts.append(list(product(C,repeat=2)))
        cur=[[0]*3 for _ in range(n)]
        def rec(e):
            if e==len(paths):return all(tuple(cur[u])==ps[u] for u in range(n))
            u,v,L=paths[e]
            for a,b in opts[e]:
                cur[u][a]+=1
                if v is not None:cur[v][b]+=1
                ok=cur[u][a]<=ps[u][a] and (v is None or cur[v][b]<=ps[v][b]) and rec(e+1)
                cur[u][a]-=1
                if v is not None:cur[v][b]-=1
                if ok:return True
            return False
        if rec(0):return True
    return False


def two_tree(n,rng):
    es=[(0,1)] if n>=2 else []
    for u in range(2,n):
        a,b=rng.choice(es);es.extend([(a,u),(b,u)])
    return es


def regressions():
    # All local actual profiles for many independent degrees; no modular shortcuts.
    local=0
    for d,b in product(range(2,101),C):
        p=profile(b,d)
        if min(p)<0:continue
        assert primitive(p,unit(b))
        assert all(primitive(p,pair(b,c)) for c in C if c!=b)
        assert all(sum(primitive(p,pair(a,c)) for c in C)>=2 for a in C)
        for e,c in product(range(2,101),C):
            q=profile(c,e)
            if b!=c and min(q)>=0:assert primitive(p,q);local+=1
    rng=random.Random(541206)
    total=0;dense=0;reserve=0;match_fail=0;dp_pass=0;dp_fail=0;brute=0
    # No private arms or long paths: every 2-tree adjacency has direct edge,
    # >=5 L3 paths and arbitrary numbers of L2 paths. High degree unlimited.
    for n in (3,4,10,30,100,1000):
        es=two_tree(n,rng);paths=[]
        for u,v in es:
            paths.append((u,v,1))
            paths.extend((u,v,2) for _ in range(rng.randrange(1,8)))
            paths.extend((u,v,3) for _ in range(rng.randrange(5,12)))
        order,later=elimination(n,paths);bs=bulk_coloring(order,later)
        w=resource_matching(n,paths,bs,order)
        assert w is not None
        total+=literal(n,paths,w,bs);dense+=1
    # Arbitrary returning loops, short/long multiplicities and direct leaves,
    # with sufficient independent reserves after mandatory returning triangles.
    for rep in range(120):
        n=rng.randrange(1,35);paths=[]
        for u,v in two_tree(n,rng):
            if rng.randrange(2):paths.append((u,v,1))
            paths.extend((u,v,rng.randrange(2,10)) for _ in range(rng.randrange(1,8)))
        for u in range(n):
            paths.extend((u,None,rng.randrange(2,9)) for _ in range(6))
            paths.extend((u,None,1) for _ in range(rng.randrange(5)))
            if rng.randrange(3)==0:paths.append((u,u,3))
            if rng.randrange(3)==0:paths.append((u,u,rng.randrange(4,9)))
        order,later=elimination(n,paths);bs=bulk_coloring(order,later)
        w=resource_matching(n,paths,bs,order)
        # A returning triangle can exceed remaining deficit at low-budget hub;
        # this is a sufficient-criterion failure, not a graph obstruction.
        if w is None:match_fail+=1;continue
        total+=literal(n,paths,w,bs);reserve+=1
    # Exact DP vs independent exhaustive typed endpoints, including rejections.
    for rep in range(150):
        n=rng.randrange(1,4);paths=[]
        for u,v in two_tree(n,rng):
            if rng.randrange(2):paths.append((u,v,1))
            if rng.randrange(2):paths.append((u,v,rng.randrange(2,5)))
        for u in range(n):
            paths.extend((u,None,rng.randrange(1,5)) for _ in range(rng.randrange(3)))
            if rng.randrange(4)==0:paths.append((u,u,3))
        if len(paths)>9:continue
        z=fixed_table_dp(n,paths);assert (z is not None)==brute_typed(n,paths),(n,paths)
        brute+=1
        if z is None:dp_fail+=1;continue
        bs,w=z;total+=literal(n,paths,w,bs);dp_pass+=1
    print(f'PASS local_direct={local} dense={dense} reserve={reserve} matching_fail={match_fail} dp_brute={brute} dp_pass={dp_pass} dp_fail={dp_fail} literal_edges={total}')

if __name__=='__main__':regressions()
