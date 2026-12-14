#!/usr/bin/env python3
"""Exact witness-extension exclusion for odd unicyclic peripheral P with f=3,4.
All graph-to-spine/extension/lower-bound completeness arguments are in the note.
No external SAT solver, isomorphism pruning or graph-order cutoff is used.
"""
import argparse,itertools as it,collections,time
from pathlib import Path
import networkx as nx

# Roles: F=-2 (all far vertices, including far leaves), B=-1 (core dist2), A=0,1.
def compatible(L,u,v):
    i,d=u;j,e=v
    if i==j:return any(abs(d-e)<=z<=d+e and (d+e-z)%2==0 for z in (1,5))
    return d+e+abs(i-j) in (1,5) or d+e+L-abs(i-j) in (1,5)
def cliques(L,k):
    V=[(i,d) for i in range(L) for d in range(5)]
    def go(V,k):
        if k==0:yield ();return
        for i,u in enumerate(V):
            for tail in go([v for v in V[i+1:] if compatible(L,u,v)],k-1):yield (u,)+tail
    return go(V,k)
def profiles(L,k):
    return sorted({min(tuple(sorted(((i*s+a)%L,d) for i,d in C)) for s in (-1,1) for a in range(L)) for C in cliques(L,k)})
def skeleta(L,c):
    roots=collections.defaultdict(list)
    for i,d in c:roots[i].append(d)
    opts=[]
    for i,hs in sorted(roots.items()):
        assert len(hs)<=2
        if len(hs)==1:opts.append([(i,hs,0)])
        else:
            a,b=sorted(hs)
            opts.append([(i,[a,b],(a+b-z)//2) for z in (1,5) if abs(a-b)<=z<=a+b and (a+b-z)%2==0])
    for o in it.product(*opts):
        G=nx.cycle_graph(L);F=[]
        def append(i,k):
            for _ in range(k):
                n=len(G);G.add_edge(i,n);i=n
            return i
        for i,hs,lca in o:
            if len(hs)==1:F.append(append(i,hs[0]))
            else:
                r=append(i,lca);F.extend(append(r,h-lca) for h in hs)
        yield G,set(F)

def check(H):
    # Necessary C6-free and peripheral constraints on P paths between marks.
    A=[v for v in H if H.nodes[v]['r']>=0]
    for a,b in H.edges:
        x,y=H.nodes[a]['r'],H.nodes[b]['r']
        if x>=0 and y>=0 and x!=y:return False
        if (x>=0 and y==-2) or (y>=0 and x==-2):return False
    for a in A:
        c=H.nodes[a]['r']
        def dfs(v,d,used):
            if d==3 and H.nodes[v]['r']>=0 and H.nodes[v]['r']!=c:return False
            if d==4:return H.nodes[v]['r']!=c
            return all(dfs(w,d+1,used|{w}) for w in H[v] if w not in used)
        if not dfs(a,0,{a}):return False
    return True

def portclosed(H):
    bad=[b for b in H if H.nodes[b]['r']==-1 and not any(H.nodes[a]['r']>=0 for a in H[b])]
    for cs in it.product((0,1),repeat=len(bad)):
        K=H.copy()
        for b,c in zip(bad,cs):
            a=len(K);K.add_node(a,r=c);K.add_edge(a,b)
        if check(K):yield K

def initial_roles(G,F):
    # The unique cycle is already present, so additional witnesses for distinct
    # missing B/mark neighbors are in separate rooted trees, never identified.
    Apossible=sorted(set(G)-F-set().union(*(set(G[z]) for z in F)))
    for mask in range(1<<len(Apossible)):
        A={x for j,x in enumerate(Apossible) if mask>>j&1};B=set(G)-F-A
        H=G.copy()
        for z in sorted(F):
            if not set(H[z])&B:
                b=len(H);H.add_edge(z,b);B.add(b)
        # Enumerate port colors including the required fresh port at each B.
        for cols in it.product((0,1),repeat=len(A)):
            if A and cols[0]!=0:continue # global hub swap
            r={v:-2 if v in F else -1 for v in H};r.update(dict(zip(sorted(A),cols)))
            K=H.copy();nx.set_node_attributes(K,r,'r')
            for Z in portclosed(K):
                # If A was empty, fix global hub swap at first newly added mark.
                aa=[v for v in Z if Z.nodes[v]['r']>=0]
                if not A and aa and Z.nodes[aa[0]]['r']!=0:continue
                yield Z

def lower(H):
    a=[v for v in H if H.nodes[v]['r']>=0];b=[v for v in H if H.nodes[v]['r']==-1];f=[v for v in H if H.nodes[v]['r']==-2]
    low={v for v in b if H.degree[v]==2}
    free=sum(not(set(H[v])&low) for v in a)
    double=sum(all(H.nodes[w]['r']>=0 for w in H[v]) for v in low)
    return 2*len(a)-len(b)-len(f)-free-double

def ray_ext(H,feature):
    v,d,c=feature
    # All additional far vertices are forbidden because H contains the entire F.
    for p in it.product((-1,0,1),repeat=d-1):
        K=H.copy();w=v
        for r in p+(c,):
            u=len(K);K.add_node(u,r=r);K.add_edge(w,u);w=u
        if not check(K):continue
        yield from portclosed(K)

def get_ray_opts(H):
    rays={}
    for v in H:
        for d in range(1,5):
            for c in (0,1):
                f=v,d,c;opts=list(ray_ext(H,f))
                if opts:rays[f]=opts
    return rays

def supergraph(H,rays):
    K=H.copy();n=len(K);x=n;y=n+1;K.add_edge(x,y)
    for a in H:
        r=H.nodes[a]['r']
        if r>=0:K.add_edge(a,x+r)
    E=set(K)
    for d in (3,4,4):
        v=x
        for _ in range(d-1):
            u=len(K);K.add_edge(v,u);v=u
            if d==4:E.add(u)
        K.add_edge(v,y)
    features=[];ft={}
    for v,d,c in rays:
        w=v;i=len(features);features.append((v,d,c))
        for _ in range(d):
            u=len(K);K.add_edge(w,u);w=u;ft[u]=1<<i
        K.add_edge(w,x+c)
    conflict=[0]*len(features)
    # Short simple paths between different roots are fixed forever.
    dist={}
    for v in H:
        D=collections.defaultdict(set)
        def dfs(w,d,used):
            if d:D[w].add(d)
            if d<3:
                for t in H[w]:
                    if t not in used:dfs(t,d+1,used|{t})
        dfs(v,0,{v});dist[v]=D
    for i,(v,d,c) in enumerate(features):
        for j,(w,e,k) in enumerate(features):
            if v!=w and any((ell+d+e==3 and c!=k) or (ell+d+e==4 and c==k) for ell in dist[v][w]):conflict[i]|=1<<j
    return K,E,features,ft,conflict

def indices(mask):
    return [i for i in range(mask.bit_length()) if mask>>i&1]

def requirements(K,E,ft,conflict):
    adj={v:tuple(K[v]) for v in K};R=[]
    for a in sorted(E):
        want={b for b in E if b>a and b not in K[a]};alts={b:set() for b in sorted(want)}
        def dfs(v,L,used,feat):
            if L==5:
                if v in want:alts[v].add(feat)
                return
            for w in adj[v]:
                if w not in used:dfs(w,L+1,used|{w},feat|ft.get(w,0))
        dfs(a,0,{a},0)
        for b,X in alts.items():
            if 0 in X:continue
            keep=[]
            for m in sorted(X,key=lambda x:(x.bit_count(),x)):
                if any((m&k)==k for k in keep):continue
                if not any(conflict[i]&m for i in indices(m)):keep.append(m)
            R.append((a,b,keep))
    return R

def merge(H,G,J):
    K=G.copy();n=len(H);z=len(G)
    for u in range(n,len(J)):K.add_node(z+u-n,r=J.nodes[u]['r'])
    for u,v in J.edges:
        if u<n and v<n:continue
        K.add_edge(u if u<n else z+u-n,v if v<n else z+v-n)
    return K

def adjacency(G):return [sorted(G[v]) for v in range(len(G))]

def search(H,records,bounds,counts,depth=0):
    counts['states']+=1;counts['max_n']=max(counts['max_n'],len(H));counts['max_depth']=max(counts['max_depth'],depth)
    if lower(H)>=0:
        counts['bound']+=1;bounds.append((adjacency(H),[H.nodes[v]['r']+2 for v in range(len(H))]));return
    rays=get_ray_opts(H);K,E,F,ft,C=supergraph(H,rays);R=requirements(K,E,ft,C)
    if not R:raise RuntimeError('unresolved core-saturated state: '+repr((list(H.edges),list(H.nodes(data=True)),lower(H))))
    def num_opts(o):
        n=1
        for i in indices(o):n*=len(rays[F[i]])
        return n
    a,b,opts=min(R,key=lambda t:(sum(num_opts(o) for o in t[2]),t[0],t[1]))
    # Lean certificate: every conflict-free 5-path has one listed feature subset.
    records.append((adjacency(K),[ft[v].bit_length() if v in ft else 0 for v in range(len(K))],
                    [indices(c) for c in C],a,b,[indices(o) for o in opts]))
    if not opts:counts['missing']+=1;return
    counts['branch']+=1
    for o in opts:
        ids=indices(o);assert 1<=len(ids)<=2
        if len(ids)==2:assert F[ids[0]][0]!=F[ids[1]][0]
        for zs in it.product(*(rays[F[i]] for i in ids)):
            J=zs[0] if len(zs)==1 else merge(H,*zs)
            if len(zs)==2 and not check(J):counts['conflict_extension']+=1;continue
            search(J,records,bounds,counts,depth+1)

def lean(x):return str(x).replace(' ','')
def emit(records,bounds,path):
    lines=['import C6SpineCertificate74','open C6SpineCertificate74','set_option maxRecDepth 100000','set_option maxHeartbeats 0','']
    for name,data,ty,fun,batch in [('path',records,'PathCase','checkCase',8),('bound',bounds,'BoundCase','checkBound',32)]:
        for i in range(0,len(data),batch):
            n=f'{name}{i//batch}'
            lines += [f'def {n} : List {ty} := [',',\n'.join('  ⟨'+','.join(lean(x) for x in t)+'⟩' for t in data[i:i+batch]),']',f'theorem {n}_checked : {n}.all {fun} = true := by decide',f'#print axioms {n}_checked','']
    Path(path).write_text('\n'.join(lines)+'\n')

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__);parser.add_argument('--emit-lean');args=parser.parse_args()
    records=[];bounds=[];t0=time.time()
    for f in (3,4):
        counts=collections.Counter();pr=0;sk=0;roots=0
        for L in range(3,16,2):
            for c in profiles(L,f):
                pr+=1
                for G,F in skeleta(L,c):
                    sk+=1
                    for H in initial_roles(G,F):
                        roots+=1;search(H,records,bounds,counts)
        print('DONE f',f,'profiles',pr,'skeleta',sk,'roots',roots,dict(counts),'sec',round(time.time()-t0,2),flush=True)
    print('TOTAL path cases',len(records),'bound cases',len(bounds),flush=True)
    if args.emit_lean:emit(records,bounds,args.emit_lean)
