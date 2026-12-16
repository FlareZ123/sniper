#!/usr/bin/env python3
"""Kernel diagnostic for leaf-saturated ZF with compulsory path segments.
Segment lengths include endpoints; leaves are designated segment endpoints.
Every unselected cross edge is a constraint event; selected links identify
segment exit/entry markers. Analytic proof is independent of these tests.
"""
from collections import defaultdict
from itertools import combinations, product
from random import Random
from forced_track_kernel_agent54 import acyclic, closure

def edge(u,v):
    assert u[0]!=v[0]
    return (u,v) if u[0]<v[0] else (v,u)
def ev(e): return ('e',)+e
def mark(i,s): return ('m',i,s)
def incident(e): return (e[1][0],e[2][0]) if e[0]=='e' else (e[1],)
def positions(e,L):
    if e[0]=='e': return e[1:]
    _,i,s=e; return ((i,-1 if s==0 else L[i]),)
def is_port(u,L,leaves): return u not in leaves and u[1] in (0,L[u[0]]-1)
def optional(E,L,leaves): return {e for e in E if all(is_port(u,L,leaves) for u in e)}

def dag(events,L,signs,C=None):
    if C is None: C=set(range(len(L)))
    adj={e:set() for e in events}; by=defaultdict(list)
    for e in events:
        for i,p in positions(e,L):
            if i in C: by[i].append((p*signs[i],e))
    for es in by.values():
        for (p,e),(q,f) in combinations(es,2):
            if p<q: adj[e].add(f)
            elif q<p: adj[f].add(e)
    return adj

def restricted_reach(adj,s,B):
    reached=set(); targets=set(); stack=[s]
    while stack:
        u=stack.pop()
        for v in adj[u]:
            if v in B: targets.add(v)
            elif v not in reached: reached.add(v); stack.append(v)
    return reached,targets

def valid(L,leaves,E):
    deg=defaultdict(int)
    for e in E:
        for u in e: deg[u]+=1
    for i,n in enumerate(L):
        for p in (0,n-1):
            u=(i,p)
            if u in leaves:
                if n==1 or deg[u]: return False
            elif deg[u]+(n>1)<3: return False
    return True

def kernel(L,leaves,E):
    E=set(E); p=len(L); assert valid(L,leaves,E)
    O=optional(E,L,leaves); N=E-O
    by=defaultdict(list)
    for e in sorted(N): by[e[0][0],e[1][0]].append(e)
    rel=defaultdict(list); witnesses={}
    for (i,j),es in by.items():
        vals={}
        for a,b in combinations(es,2):
            x=a[0][1]-b[0][1]; y=a[1][1]-b[1][1]
            if x and y: vals[1 if x*y>0 else -1]=(a,b)
        if len(vals)>1: return None
        if vals:
            v,ab=next(iter(vals.items())); rel[i].append((j,v)); rel[j].append((i,v)); witnesses[i,j]=ab
    comps=[]; comp_id=[None]*p; signs=[0]*p; keep=set(O)
    for r in range(p):
        if signs[r]: continue
        ci=len(comps); signs[r]=1; comp_id[r]=ci; C={r}; stack=[r]
        while stack:
            i=stack.pop()
            for j,v in rel[i]:
                s=signs[i]*v
                if signs[j]:
                    if signs[j]!=s: return None
                else:
                    signs[j]=s; comp_id[j]=ci; C.add(j); stack.append(j); keep.update(witnesses[min(i,j),max(i,j)])
        comps.append(C)
    # Keep enough port-incidence edges so high-degree ports stay high-degree.
    extra=set()
    for i,n in enumerate(L):
        for u in {(i,0),(i,n-1)}-leaves:
            candidates=[e for e in sorted(N) if u in e]
            extra.update(candidates[:3]); keep.update(candidates[:3])
    B=[{mark(i,s) for i in C for s in (0,1)} for C in comps]
    I=[set() for C in comps]
    for e in O:
        for a in {comp_id[e[0][0]],comp_id[e[1][0]]}: B[a].add(ev(e))
    for (i,j),es in by.items():
        a,b=comp_id[i],comp_id[j]
        if a==b:
            I[a].update(map(ev,es)); continue
        if len(es)==1: retain=set(es)
        else:
            if len({e[0] for e in es})==1: t=1
            else: assert len({e[1] for e in es})==1; t=0
            retain={min(es,key=lambda e:e[t][1]),max(es,key=lambda e:e[t][1])}
        retain.update(set(es)&extra); keep.update(retain)
        for a in {a,b}: B[a].update(map(ev,retain))
    for C,BQ,IQ in zip(comps,B,I):
        if not acyclic(dag(IQ,L,signs,C)): return None
        adj=dag(BQ|IQ,L,signs,C)
        for s in BQ:
            reached,targets=restricted_reach(adj,s,BQ)
            mins={}
            for e in [s]+sorted(reached):
                for i,pos in positions(e,L):
                    if i not in C: continue
                    q=pos*signs[i]
                    if i not in mins or q<mins[i][0]: mins[i]=(q,e)
            selected={e for _,e in mins.values()}-{s}
            assert selected<=IQ
            keep.update(e[1:] for e in selected)
            small=dag(BQ|selected,L,signs,C)
            assert restricted_reach(small,s,BQ)[1]==targets
    assert valid(L,leaves,keep) and optional(keep,L,leaves)==O
    return keep

def completions(L,leaves,E):
    p=len(L); k=len(leaves)//2; O=sorted(optional(E,L,leaves)); ports={}
    for i,n in enumerate(L):
        for u in {(i,0),(i,n-1)}-leaves: ports[u]=2 if n==1 else 1
    for chosen in combinations(O,p-k):
        counts=defaultdict(int); adj=[[] for _ in L]; par=list(range(p))
        def root(i):
            while par[i]!=i: i=par[i]
            return i
        ok=True
        for u,v in chosen:
            counts[u]+=1; counts[v]+=1
            a,b=root(u[0]),root(v[0])
            if a==b: ok=False; break
            par[a]=b; adj[u[0]].append((u,v)); adj[v[0]].append((v,u))
        if not ok or dict(counts)!=ports: continue
        paths=[]; used=set()
        for i in range(p):
            if i in used or len(adj[i])>1: continue
            path=[]; prev=None; cur=i; incoming=None
            while True:
                used.add(cur); opts=[(u,v) for u,v in adj[cur] if v[0]!=prev]
                outgoing=opts[0][0] if opts else None
                path.append((cur,incoming,outgoing))
                if not opts: break
                u,v=opts[0]; prev,cur,incoming=cur,v[0],v
            paths.append(path)
        assert len(used)==p and len(paths)==k
        for flips in product((False,True),repeat=k):
            signs=[1]*p; pairs=[]
            for path,flip in zip(paths,flips):
                if flip: path=[(i,out,inc) for i,inc,out in reversed(path)]
                for i,inc,out in path:
                    if L[i]==1: signs[i]=1
                    elif inc is not None: signs[i]=1 if inc[1]==0 else -1
                    elif out is not None: signs[i]=1 if out[1]==L[i]-1 else -1
                    else: signs[i]=-1 if flip else 1
                for (i,_,_),(j,_,_) in zip(path,path[1:]):
                    pairs.append((mark(i,1 if signs[i]==1 else 0),mark(j,0 if signs[j]==1 else 1)))
            yield set(chosen),signs,pairs

def orient_feasible(L,E,chosen,signs,pairs):
    es={ev(e) for e in E-chosen}|{mark(i,s) for i in range(len(L)) for s in (0,1)}
    adj=dag(es,L,signs); rep={b:a for a,b in pairs}
    q={rep.get(u,u):set() for u in adj}
    for u,ns in adj.items(): q[rep.get(u,u)].update(rep.get(v,v) for v in ns)
    return acyclic(q)

def literal_graph(L,leaves,E,compress=False):
    adj=[]; ids={}; keep=[{0,n-1} for n in L]
    for e in E:
        for i,pos in e: keep[i].add(pos)
    def add(): adj.append(set()); return len(adj)-1
    def join(u,v): adj[u].add(v); adj[v].add(u)
    for i,n in enumerate(L):
        prev=None
        for pos in (sorted(keep[i]) if compress else range(n)):
            u=add(); ids[i,pos]=u
            if prev is not None:
                w=add(); join(prev,w); join(w,u)
            prev=u
    for u,v in E: join(ids[u],ids[v])
    ls=[ids[u] for u in leaves]; assert set(ls)=={i for i,a in enumerate(adj) if len(a)==1}
    return adj,ls

def literal(L,leaves,E,compress=False):
    adj,ls=literal_graph(L,leaves,E,compress)
    return any(closure(adj,S) for S in combinations(ls,len(ls)//2))

def check(L,leaves,E,all_completions=True):
    assert valid(L,leaves,E)
    K=kernel(L,leaves,E); n=0; truth=False
    for chosen,signs,pairs in completions(L,leaves,E):
        ok=orient_feasible(L,E,chosen,signs,pairs); truth|=ok; n+=1
        if K is None: assert not ok
        else: assert ok==orient_feasible(L,K,chosen,signs,pairs)
        if not all_completions and truth: break
    assert truth==literal(L,leaves,E)
    if K is not None: assert truth==literal(L,leaves,K,True)
    return truth,n,len(E),0 if K is None else len(K)

def generate(rng,k,n):
    # k actual chains, random compatible cross edges, then cut some chain edges
    # between two high-degree vertices so these become optional links.
    cur=[1]*k; shots=[tuple(cur)]; steps=[i for i in range(k) for _ in range(n-1)]; rng.shuffle(steps)
    for i in steps: cur[i]+=1; shots.append(tuple(cur))
    cross=set()
    for i,j in combinations(range(k),2):
        cross.update(e for e in {((i,s[i]),(j,s[j])) for s in shots} if rng.random()<.65)
    deg=defaultdict(int)
    for e in cross:
        for u in e: deg[u]+=1
    L=[]; leaves=set(); pos={}; links=set()
    for i in range(k):
        cuts=[j for j in range(1,n) if deg[i,j] and deg[i,j+1] and rng.random()<.35]
        # avoid consecutive cuts (singleton segments tested independently).
        cuts=[j for j in cuts if j-1 not in cuts]
        first=0; last_seg=None
        for end in cuts+[n+1]:
            seg=len(L); L.append(end-first+1)
            for j in range(first,end+1): pos[i,j]=(seg,j-first)
            if first==0: leaves.add((seg,0))
            if end==n+1: leaves.add((seg,end-first))
            if last_seg is not None: links.add(edge((last_seg,L[last_seg]-1),(seg,0)))
            last_seg=seg; first=end+1
    E={edge(pos[u],pos[v]) for u,v in cross}|links
    assert valid(L,leaves,E)
    return L,leaves,E

def main():
    # Exhaustive port-only 4 segments, each with a leaf and one high-degree port.
    L=[2]*4; leaves={(i,0) for i in range(4)}; P=[(i,1) for i in range(4)]
    es=[edge(u,v) for u,v in combinations(P,2)]; small=0; comps=0; yes=0
    for mask in range(1<<len(es)):
        E={e for i,e in enumerate(es) if mask>>i&1}
        if not valid(L,leaves,E): continue
        a,n,_,_=check(L,leaves,E); small+=1; comps+=n; yes+=a
    # Explicit singleton segment (degree four) with four leaf-bearing neighbors.
    L=[2]*4+[1]; leaves={(i,0) for i in range(4)}
    E={edge((i,1),(4,0)) for i in range(4)}|{edge((0,1),(1,1)),edge((2,1),(3,1))}
    a,n,_,_=check(L,leaves,E); small+=1; comps+=n; yes+=a
    rng=Random(541397203); structured=0; perturbed=0; removed=0; struct_yes=0
    for _ in range(200):
        L,leaves,E=generate(rng,rng.randrange(2,4),rng.randrange(4,9))
        a,n,b,c=check(L,leaves,E); assert a; structured+=1; struct_yes+=a; comps+=n; removed+=b-c
        us=[(i,j) for i,m in enumerate(L) for j in range(m) if (i,j) not in leaves]
        u,v=rng.sample(us,2)
        if u[0]!=v[0]:
            F=E|{edge(u,v)}
            a,n,b,c=check(L,leaves,F); perturbed+=1; comps+=n; removed+=b-c
    print(f'PASS {small} small valid segment graphs ({yes} yes), {structured} structured yes, {perturbed} perturbed; {comps} oriented completions; removed {removed} cross edges')
if __name__=='__main__': main()
