#!/usr/bin/env python3
"""Quotient-only exact reconstruction number calculation (networkx >= 3)."""
from collections import Counter
from itertools import combinations, combinations_with_replacement
import networkx as nx


def orbit_maps(R):
    n=len(R); arcs=sorted((u,v) for u in R for v in R[u]);
    parent={a:a for a in arcs}; vp={v:v for v in R}
    def root(p,a):
        while p[a]!=a:
            p[a]=p[p[a]];a=p[a]
        return a
    def union(p,a,b):
        a,b=root(p,a),root(p,b)
        if a!=b:p[max(a,b)]=min(a,b)
    for p in nx.algorithms.isomorphism.GraphMatcher(R,R).isomorphisms_iter():
        for a,b in arcs:union(parent,(a,b),(p[a],p[b]))
        for v in R:union(vp,v,p[v])
    return {a:root(parent,a) for a in arcs},{v:root(vp,v) for v in R}


def quotient_profiles(R):
    """Transfer and triangle profiles, with raw distinct good deletion counts.
    Profile indices are marked arcs. Transfer profiles refer to saturation,
    i.e. mark at the unique deficient block (not the deleted endpoint)."""
    arc,vert=orbit_maps(R); arcs=sorted(arc); caps=Counter(arc.values())
    refhash=nx.weisfeiler_lehman_graph_hash(R,iterations=3)
    cache={}
    def iso(F):
        key=frozenset(tuple(sorted(e)) for e in F.edges)
        if key not in cache:
            if nx.weisfeiler_lehman_graph_hash(F,iterations=3)!=refhash:
                cache[key]=None
            else:
                cache[key]=next(nx.algorithms.isomorphism.GraphMatcher(F,R).isomorphisms_iter(),None)
        return cache[key]
    transfers=set(); triangles=set(); S=0; rawT=False
    def clipped(a):return tuple(sorted((k,min(v,caps[k])) for k,v in a.items()))
    for s,t in arcs:
        for u in R:
            if u==s or u==t or R.has_edge(t,u):continue
            J=R.copy(); J.remove_edge(s,t);J.add_edge(u,t)
            a=Counter()
            for v in list(J[u]):
                if v==s or J.has_edge(s,v):continue
                F=J.copy();F.remove_edge(u,v);F.add_edge(s,v)
                p=iso(F)
                if p is not None:a[arc[p[s],p[v]]]+=1
            S=max(S,sum(a.values())); transfers.add(clipped(a))
    for q in combinations(R,4):
        if R.subgraph(q).number_of_edges()!=2 or any(R.subgraph(q).degree(v)!=1 for v in q):continue
        for s in q:
            a=next(v for v in q if R.has_edge(s,v));b,c=[v for v in q if v not in (s,a)]
            J=R.copy();J.remove_edge(a,s);J.add_edges_from(((a,b),(a,c)))
            p=Counter()
            for x,y,z in ((a,b,c),(b,a,c),(c,a,b)):
                F=J.copy();F.remove_edges_from(((x,y),(x,z)));F.add_edge(x,s)
                f=iso(F)
                if f is None:break
                p[arc[f[x],f[s]]]+=1
            else:
                rawT=True;triangles.add(clipped(p))
    return arc,vert,transfers,triangles,S,rawT


def predicted(R,c,b=1):
    r=R.degree[next(iter(R))];m=len(R);d=c-r*b
    assert r>=2 and b>=1 and d>=0
    arc,vert,transfers,triangles,S,T=quotient_profiles(R)
    ac=Counter(arc.values());vc=Counter(vert.values());
    C=max((sum(v for k,v in p) for p in transfers),default=0)
    H=max((sum(v for k,v in p) for p in triangles),default=0)
    A=max(min(2*d+2,b*len({a for a in arc if arc[a] in (arc[u,v],arc[v,u])})) for u,v in R.edges)
    B=max(min(2*b+2,d*vc[vert[u]]) if vert[u]==vert[v] else min(b+1,d*vc[vert[u]])+min(b+1,d*vc[vert[v]]) for u,v in R.edges)
    M=b+max(min(d+1,d*x) for x in vc.values())
    if c==2:return 3,3,S,T,C,H
    if d>0:
        rn=min(b+2,d+3) if len(ac)==1 else 3
        arn=1+max(A,B,M,C if b==1 else 0,H if b==1 else 0)
    elif b>=2:
        arn=1+min(b+1,b*max(ac.values()))
        rn=arn if len(ac)==1 else 3
    else:
        arn=1+max(2,C,H)
        pp=[dict(p) for p in transfers|triangles if sum(v for _,v in p)>=3]
        for k in range(3,arn+1):
            for cs in combinations_with_replacement(ac,k):
                co=Counter(cs)
                if any(v>ac[a] for a,v in co.items()):continue
                if not any(all(v<=p.get(a,0) for a,v in co.items()) for p in pp):
                    rn=k;break
            else:continue
            break
        else:raise AssertionError('no identifying subdeck')
    return rn,arn,S,T,C,H


def sharp_cubic(k):
    """Connected cubic quotient, r+1=4 transfer completions."""
    R=nx.Graph()
    for i in range(k):
        u,s,x,y,z,w=[12*i+j for j in range(6)]
        v=[12*i+j for j in range(6,10)];a,b=12*i+10,12*i+11
        R.add_edges_from((u,t) for t in v[1:]);R.add_edge(s,v[0])
        R.add_edges_from(((v[0],v[2]),(v[1],v[3]),(v[0],a),(v[2],a),(v[1],b),(v[3],b),(a,x),(b,x)))
        # K4 minus sy: y has one cross-module link, s one transfer edge.
        R.add_edges_from((j,l) for j,l in combinations((s,y,z,w),2) if {j,l}!={s,y})
        R.add_edge(x,12*((i+1)%k)+3)
    assert nx.is_connected(R) and all(d==3 for _,d in R.degree())
    return R


def sharp_witness(k=4):
    R=sharp_cubic(k);J=R.copy();J.remove_edge(1,6);J.add_edge(0,6)
    for i in range(4):
        # Rotate v_i -> v_0 by an automorphism of J. All completions iso.
        p={j:j for j in R}
        p.update({6+j:6+(j+i)%4 for j in range(4)})
        p.update({10+j:10+(j+i)%2 for j in range(2)})
        F=J.copy();F.remove_edge(0,6+i);F.add_edge(1,6+i)
        assert nx.relabel_nodes(R,p,copy=True).edges==F.edges
    for i in range(k):
        p={j:12*((j//12+i)%k)+j%12 for j in R}
        assert nx.relabel_nodes(R,p,copy=True).edges==R.edges
    print('sharp connected cubic witness:',len(R),'vertices; four completions, marked arc orbit capacity >=',k,'PASS',flush=True)


def check_profiles():
    import warnings
    warnings.filterwarnings('ignore',category=UserWarning)
    sharp_witness()
    count=0;bad=[]; stats=Counter()
    for R in nx.graph_atlas_g():
        if len(R)<3 or len(set(dict(R.degree()).values()))!=1 or R.degree[0]<2:continue
        c=R.degree[0]
        t=predicted(R,c)
        stats[t[:2]]+=1;count+=1
        if t[0]>3:bad.append((nx.to_graph6_bytes(R,header=False).decode().strip(),t))
    print('atlas regular graphs:',count,'(rn,arn) distribution:',dict(stats),'rn>3:',bad,'PASS',flush=True)


def bits(x):
    while x:
        y=x&-x;x^=y;yield y.bit_length()-1


def components(A,alive):
    result=[]
    while alive:
        todo=alive&-alive;seen=0
        while todo:
            y=todo&-todo;todo^=y;seen|=y
            todo |= A[y.bit_length()-1]&alive&~seen
        result.append(seen);alive&=~seen
    return result


def physical_graph(R,c,b):
    A=[0]*(len(R)*c)
    def add(i,j):A[i]|=1<<j;A[j]|=1<<i
    for v in R:
        for i,j in combinations(range(v*c,(v+1)*c),2):add(i,j)
    used=[0]*len(R)
    for u,v in sorted(R.edges):
        for _ in range(b):add(u*c+used[u],v*c+used[v]);used[u]+=1;used[v]+=1
    return A


def checker(R,c,b):
    m=len(R);r=R.degree[0];d=c-r*b;N=m*c
    arc,vert=orbit_maps(R);caps=Counter({('A',a):b*n for a,n in Counter(arc.values()).items()});caps.update({('B',v):d*n for v,n in Counter(vert.values()).items() if d})
    cache={}
    def classify(A,drop=None):
        alive=(1<<len(A))-1
        if drop is not None:alive^=1<<drop
        tri=[0]*len(A)
        for i in bits(alive):
            for j in bits(A[i]&alive):
                if A[i]&A[j]&alive:tri[i]|=1<<j
        intri=sum(1<<i for i in bits(alive) if tri[i]);B=components(tri,intri)
        if alive&~intri:B.append(alive&~intri)
        if sorted(x.bit_count() for x in B)!=([c]*m if drop is None else [c-1]+[c]*(m-1)):return None
        belong={v:i for i,S in enumerate(B) for v in bits(S)};Q=Counter()
        for i,S in enumerate(B):
            for v in bits(S):
                if A[v]&S!=S^(1<<v):return None
                cross=A[v]&alive&~S
                if cross.bit_count()>1:return None
                if cross:
                    w=cross.bit_length()-1
                    if v<w:Q[tuple(sorted((i,belong[w])))]+=1
        small=None if drop is None else next(i for i,S in enumerate(B) if S.bit_count()==c-1)
        key=(tuple(sorted(Q.items())),small)
        if key in cache:return cache[key]
        ans=None;rows=[0]*m
        for (u,v),w in Q.items():rows[u]+=w;rows[v]+=w
        isA=small is not None and sum(Q.values())==b*R.number_of_edges()-1
        if isA:
            deficient=[v for v in range(m) if rows[v]==r*b-1]
            if len(deficient)!=2 or small not in deficient or any(rows[v]!=r*b for v in range(m) if v not in deficient):cache[key]=None;return None
            edge=tuple(sorted(deficient));Q[edge]+=1
        elif sum(Q.values())!=b*R.number_of_edges():cache[key]=None;return None
        if any(w!=b for w in Q.values()):cache[key]=None;return None
        F=nx.Graph();F.add_nodes_from(range(m));F.add_edges_from(Q)
        p=next(nx.algorithms.isomorphism.GraphMatcher(F,R).isomorphisms_iter(),None)
        if p is not None:
            if drop is None:ans=('G',None)
            elif isA:
                other=deficient[0] if deficient[1]==small else deficient[1];ans=('A',arc[p[small],p[other]])
            elif d:ans=('B',vert[p[small]])
        cache[key]=ans;return ans
    G=physical_graph(R,c,b);assert classify(G)==('G',None)
    reps={};degseqs=set();target=Counter()
    for v in range(N):
        k=classify(G,v);assert k in caps;target[k]+=1;reps.setdefault(k,v)
        degseqs.add(tuple(sorted((G[i]&~(1<<v)).bit_count() for i in range(N) if i!=v)))
    assert target==caps
    maxsize=2;profiles=set();tested=0;good=0;full=(1<<N)-1
    for k,v in reps.items():
        alive=full^(1<<v);card=[x&alive for x in G];card[v]=0
        for i in range(m):
            S=(((1<<c)-1)<<(i*c))&alive;outside=list(bits(alive&~S))
            for t in range(3):
                for ext in combinations(outside,t):
                    nb=S|sum(1<<j for j in ext)
                    H=[x|((1<<v) if nb>>j&1 else 0) for j,x in enumerate(card)];H[v]=nb;tested+=1
                    deg=[x.bit_count() for x in H]
                    potential=[w for w in range(N) if tuple(sorted(deg[j]-(H[w]>>j&1) for j in range(N) if j!=w)) in degseqs]
                    if len(potential)<3:continue
                    if classify(H)==('G',None):continue
                    counts=Counter(x for w in potential if (x:=classify(H,w)) is not None)
                    co={a:min(n,caps[a]) for a,n in counts.items() if a in caps};size=sum(co.values())
                    if size>=3:
                        good+=1;maxsize=max(maxsize,size);profiles.add(tuple(sorted(co.items())))
    for k in range(3,maxsize+2):
        for ks in combinations_with_replacement(caps,k):
            co=Counter(ks)
            if any(v>caps[a] for a,v in co.items()):continue
            if not any(all(v<=dict(p).get(a,0) for a,v in co.items()) for p in profiles):
                rn=k;break
        else:continue
        break
    return rn,maxsize+1,tested,good,len(profiles)


def check_extensions():
    import warnings,time
    warnings.filterwarnings('ignore',category=UserWarning)
    C=nx.disjoint_union(nx.cycle_graph(3),nx.cycle_graph(4));F=nx.complement(C)
    cases=[('K4',nx.complete_graph(4),3,1),('C3+C4',C,3,1),('C3+C4',C,4,1),('complement(C3+C4)',F,4,1),('complement(C3+C4)',F,5,1),('complement(C3+C4)',F,8,2),('complement(C3+C4)',F,9,2),('prism',nx.circular_ladder_graph(3),3,1),('prism',nx.circular_ladder_graph(3),4,1),('K3,3',nx.complete_bipartite_graph(3,3),6,2)]
    total=0
    for name,R,c,b in cases:
        t=time.time();a=predicted(R,c,b);z=checker(R,c,b);assert a[:2]==z[:2],(name,c,b,a,z);total+=z[2]
        print(name,c,b,'predicted',a,'extension',z,'seconds',round(time.time()-t,2),'PASS',flush=True)
    print('TOTAL',total,'PASS',flush=True)


if __name__=='__main__':
    check_profiles()
    check_extensions()
