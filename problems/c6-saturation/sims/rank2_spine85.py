#!/usr/bin/env python3
"""Exact rank-two peripheral high-far spine and witness extension.
The proof explains the profile/role enumeration, rooted forest cost, and witness extension.
"""
from collections import Counter, defaultdict
from itertools import product
import argparse, time
from rank2_profiles85 import cores,core,profile_graph,max_clique,path_masks

F=-2; B=-1; A=2 # mark before color assignment

def add(adj,v):
    n=len(adj);adj.append({v});adj[v].add(n);return n

def clone(adj):return [set(x) for x in adj]

def cliques(g,minsize=5):
    def go(S,c):
        if len(c)>=minsize:yield tuple(c)
        while S and len(c)+S.bit_count()>=minsize:
            x=S&-S;S^=x;v=x.bit_length()-1
            yield from go(S&g[v],c+[v])
    yield from go((1<<len(g))-1,[])

def skeleta(adj,profiles):
    roots=defaultdict(list)
    for i,d in profiles:roots[i].append(d)
    opts=[]
    for i,hs in sorted(roots.items()):
        hs.sort();assert len(hs)<=2
        if len(hs)==1:opts.append([(i,hs,0)])
        else:
            a,b=hs
            opts.append([(i,hs,(a+b-z)//2) for z in (1,5) if abs(a-b)<=z<=a+b and (a+b-z)%2==0])
    for o in product(*opts):
        H=clone(adj);far=[]
        def path(v,k):
            for _ in range(k):v=add(H,v)
            return v
        for i,hs,lca in o:
            if len(hs)==1:far.append(path(i,hs[0]))
            else:
                r=path(i,lca);far.extend(path(r,h-lca) for h in hs)
        assert len(set(far))==len(profiles)
        yield H,set(far)

def role_colorings(adj,far):
    # Full rank two is already contained: omitted witnesses must be distinct tree extensions.
    apos=sorted(set(range(len(adj)))-far-set().union(*(adj[z] for z in far)))
    for mask in range(1<<len(apos)):
        marks={x for j,x in enumerate(apos) if mask>>j&1}
        H=clone(adj);roles=[F if v in far else A if v in marks else B for v in range(len(adj))]
        for z in sorted(far):
            if not any(roles[v]==B for v in H[z]):
                add(H,z);roles.append(B)
        for b in range(len(H)):
            if roles[b]==B and not any(roles[v]==A for v in H[b]):
                a=add(H,b);roles.append(A);marks.add(a)
        # Enforce every same/opposite hub color constraint by XOR graph.
        constraints={v:[] for v in marks};bad=False
        for v in marks:
            def dfs(w,d,seen):
                nonlocal bad
                if w>v and w in marks and d in (1,3,4):
                    parity=int(d==4)
                    constraints[v].append((w,parity));constraints[w].append((v,parity))
                if d<4:
                    for u in H[w]:
                        if u not in seen:dfs(u,d+1,seen|{u})
            dfs(v,0,{v})
        comp=[];assign={}
        for v in sorted(marks):
            if v in assign:continue
            assign[v]=0;S=[v];cc=[]
            while S:
                x=S.pop();cc.append(x)
                for y,p in constraints[x]:
                    r=assign[x]^p
                    if y in assign:
                        if assign[y]!=r:bad=True
                    else:assign[y]=r;S.append(y)
            comp.append(cc)
        if bad:continue
        assert comp
        for switches in product((0,1),repeat=len(comp)-1):
            R=roles[:]
            for cc,s in zip(comp,(0,)+switches):
                for v in cc:R[v]=assign[v]^s
            yield H,R

def lower(adj,roles):
    a=sum(x>=0 for x in roles);b=roles.count(B);f=roles.count(F)
    low={v for v in range(len(adj)) if roles[v]==B and len(adj[v])==2}
    free=sum(roles[v]>=0 and not(adj[v]&low) for v in range(len(adj)))
    double=sum(all(roles[w]>=0 for w in adj[v]) for v in low)
    return 3+2*a-b-f-free-double

def check(adj,roles):
    # Only existing edges and paths are used for exclusions.
    for v in range(len(adj)):
        if roles[v]<0:continue
        c=roles[v]
        if any(roles[w]==F or roles[w]==1-c for w in adj[v]):return False
        def dfs(w,d,seen):
            if d==3 and roles[w]==1-c:return False
            if d==4:return roles[w]!=c
            return all(dfs(u,d+1,seen|{u}) for u in adj[w] if u not in seen)
        if not dfs(v,0,{v}):return False
    return True

def portclosed(adj,roles):
    bad=[b for b in range(len(adj)) if roles[b]==B and not any(roles[a]>=0 for a in adj[b])]
    for cs in product((0,1),repeat=len(bad)):
        H=clone(adj);R=roles[:]
        for b,c in zip(bad,cs):add(H,b);R.append(c)
        if check(H,R):yield H,R

def ray_ext(adj,roles,v,d,c):
    for rs in product((B,0,1),repeat=d-1):
        H=clone(adj);R=roles[:];w=v
        for r in rs+(c,):w=add(H,w);R.append(r)
        if check(H,R):yield from portclosed(H,R)

def ray_options(adj,roles):
    rays={}
    for v in range(len(adj)):
        for d in range(1,5):
            for c in (0,1):
                k=v,d,c;o=list(ray_ext(adj,roles,*k))
                if o:rays[k]=o
    return rays

def augmented(adj,roles,rays):
    K=clone(adj);n=len(K);x=n;y=n+1;K.extend([{y},{x}])
    for a,r in enumerate(roles):
        if r>=0:K[a].add(x+r);K[x+r].add(a)
    E=set(range(len(K)))
    for d in (3,4,4):
        w=x
        for _ in range(d-1):
            w=add(K,w)
            if d==4:E.add(w)
        K[w].add(y);K[y].add(w)
    features=list(rays);tags={}
    for i,(v,d,c) in enumerate(features):
        w=v
        for _ in range(d):w=add(K,w);tags[w]=1<<i
        K[w].add(x+c);K[x+c].add(w)
    # Two distinct-root feature rays conflict if their combination yields C6.
    masks=path_masks(adj);conflicts=[0]*len(features)
    for i,(v,d,c) in enumerate(features):
        for j,(w,e,k) in enumerate(features):
            if v==w:continue
            t=(4 if c==k else 3)-d-e
            if t>0 and masks[v][w]>>t&1:conflicts[i]|=1<<j
    return K,E,features,tags,conflicts

def indices(mask):
    while mask:
        z=mask&-mask;mask^=z;yield z.bit_length()-1

def requirements(adj,E,tags,conflicts):
    for a in sorted(E):
        want={b for b in E if b>a and b not in adj[a]};alts={b:set() for b in want}
        def dfs(v,d,seen,feat):
            if d==5:
                if v in want:alts[v].add(feat)
                return
            for w in adj[v]:
                if w not in seen:dfs(w,d+1,seen|{w},feat|tags.get(w,0))
        dfs(a,0,{a},0)
        for b,X in sorted(alts.items()):
            if 0 in X:continue
            keep=[]
            for m in sorted(X,key=lambda x:(x.bit_count(),x)):
                if any(m&k==k for k in keep):continue
                if not any(conflicts[i]&m for i in indices(m)):keep.append(m)
            yield a,b,keep

def merge(n,G,J):
    H,R=clone(G[0]),G[1][:];z=len(H)
    adj,roles=J;R.extend(roles[n:]);H.extend(set() for _ in roles[n:])
    def remap(u):return u if u<n else z+u-n
    for u in range(len(adj)):
        for v in adj[u]:
            if u<v and v>=n:
                a,b=remap(u),remap(v);H[a].add(b);H[b].add(a)
    return H,R

def search(adj,roles,counts,depth=0):
    counts['states']+=1;counts['max_n']=max(counts['max_n'],len(adj));counts['max_depth']=max(counts['max_depth'],depth)
    if lower(adj,roles)>=0:counts['bound']+=1;return
    rays=ray_options(adj,roles);K,E,F,tags,C=augmented(adj,roles,rays)
    def alternatives_cost(opts):
        return sum(prod(len(rays[F[i]]) for i in indices(o)) for o in opts)
    best=None
    for a,b,opts in requirements(K,E,tags,C):
        if not opts:counts['missing']+=1;return
        cost=alternatives_cost(opts)
        if best is None or cost<best[0]:best=cost,a,b,opts
    if best is None:raise RuntimeError('unresolved base: '+repr((adj,roles,lower(adj,roles))))
    counts['branch']+=1
    for o in best[3]:
        ids=list(indices(o));assert 1<=len(ids)<=2
        if len(ids)==2:assert F[ids[0]][0]!=F[ids[1]][0]
        for zs in product(*(rays[F[i]] for i in ids)):
            H,R=zs[0] if len(zs)==1 else merge(len(adj),*zs)
            if len(zs)==2 and not check(H,R):counts['conflict_extension']+=1;continue
            search(H,R,counts,depth+1)

def prod(xs):
    n=1
    for x in xs:n*=x
    return n

def run(minf,maxf,initial_only,offset=0,limit=100000):
    t0=time.time();counts=defaultdict(Counter)
    selected=0
    for kind,lens in cores():
        base=core(kind,lens);p,g=profile_graph(base)
        if len(max_clique(g))<minf:continue
        selected+=1
        if selected<=offset:continue
        if selected>offset+limit:break
        assert max(lens)<16, (kind,lens)
        for C in cliques(g,minf):
            f=len(C)
            if f>maxf:continue
            c=counts[f];c['profiles']+=1
            for H,Fset in skeleta(base,[p[i] for i in C]):
                c['skeleta']+=1
                for K,R in role_colorings(H,Fset):
                    c['initial']+=1
                    lo=lower(K,R)
                    c['min_lower']=min(c.get('min_lower',lo),lo)
                    if lo<0:
                        c['negative_initial']+=1
                        if initial_only:continue
                    if initial_only:continue
                    search(K,R,c)
        print(kind,lens,{f:dict(c) for f,c in sorted(counts.items())},'sec',round(time.time()-t0,2),flush=True)
    print('FINAL',{f:dict(c) for f,c in sorted(counts.items())},'sec',round(time.time()-t0,2))
if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--minf',type=int,default=5);parser.add_argument('--maxf',type=int,default=7);parser.add_argument('--initial-only',action='store_true');parser.add_argument('--offset',type=int,default=0);parser.add_argument('--limit',type=int,default=100000);args=parser.parse_args()
    run(args.minf,args.maxf,args.initial_only,args.offset,args.limit)
