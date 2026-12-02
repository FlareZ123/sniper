#!/usr/bin/env python3
"""Finite diagnostics for star-port exceptional attachments and low-mass adhesions.
Standard library; imports the earlier independent component oracle in the repository.
The algorithmic results are analytic, not a practical MSO/representative solver.
"""
from collections import Counter, defaultdict
from itertools import combinations, product
from random import Random
import json
from pathlib import Path
import sys
try:
    from deficient_crossing_components import global_defects, marks, radius, component_records, boundary
except ImportError:
    import importlib.util
    p = Path(__file__).with_name('deficient-crossing-components-agent12.py')
    spec = importlib.util.spec_from_file_location('deficient_crossing_components', p)
    old = importlib.util.module_from_spec(spec); spec.loader.exec_module(old)
    global_defects, marks, radius, component_records, boundary = (
        old.global_defects, old.marks, old.radius, old.component_records, old.boundary)


def bits(mask):
    while mask:
        x = mask & -mask; mask ^= x
        yield x.bit_length()-1


def aggregate(occ):
    d=defaultdict(int)
    for u,v,w in occ:
        if u!=v: d[min(u,v),max(u,v)] += w
    return [(u,v,w) for (u,v),w in sorted(d.items()) if w]


def degrees(n,edges):
    d=[0]*n
    for u,v,w in edges: d[u]+=w; d[v]+=w
    return d


def connected_components(adj, remaining):
    while remaining:
        C=0; todo=remaining & -remaining
        while todo:
            x=todo & -todo; todo ^= x
            if C & x: continue
            C |= x
            todo |= adj[x.bit_length()-1] & remaining & ~C
        yield C
        remaining &= ~C


def actual_graph(n, edges, extras=0, additions=()):
    """Centres first, then original distinct ports, then extra vertices."""
    groups=list(range(n)); adj=[0]*n; pairs=[]
    def add_vertex(group):
        x=len(adj); adj.append(0); groups.append(group); return x
    def link(u,v):
        adj[u] |= 1<<v; adj[v] |= 1<<u
    for u,v,w in edges:
        for _ in range(w):
            x=add_vertex(u); y=add_vertex(v)
            link(u,x); link(v,y); link(x,y)
            pairs.append((u,v,x,y))
    extra_ids=[add_vertex(n+j) for j in range(extras)]
    for u,v,w in additions:
        if u!=v: link(u,v)
    return adj,groups,pairs,extra_ids


def cut_data(n,edges,k):
    d=degrees(n,edges); mass=[x+1 for x in d]; N=sum(mass)
    full=(1<<n)-1; forced=[]; free=[]
    for S in range(1,full):
        if not (S&1): continue
        c=sum(w for u,v,w in edges if bool(S>>u&1)!=bool(S>>v&1))
        if c>=k: continue
        m=sum(mass[u] for u in bits(S))
        if m<k and N-m<k: return None,None
        if m<k: forced.append(full^S)
        elif N-m<k: forced.append(S)
        else: free.append(S)
    return forced,free


def exact_star(n,edges,k,protected=None,stats=None):
    """Exact small star-port threshold by all cheap orientations and all compressed
    deletion states. Assumes every original bag has size <k; no added edges.
    Protected=None or a set B, requiring eggs to meet the actual induced
    star-port subgraph on B (only ports of bundles internal to B).
    """
    mass=[d+1 for d in degrees(n,edges)]
    assert max(mass,default=0)<k
    if sum(mass)<k: return False,None
    forced,free=cut_data(n,edges,k)
    if forced is None: return False,None
    if len(free)>18: return None,None
    full=(1<<n)-1; n_assign=1<<len(free); universal=(1<<n_assign)-1
    pos=[]
    for i in range(len(free)):
        chunk=1<<i
        # Consecutive runs of chunk zeroes and chunk ones.
        pat=0
        for start in range(chunk,n_assign,2*chunk):
            pat |= ((1<<chunk)-1)<<start
        pos.append(pat)
    support_cache={}
    def compatible(support):
        if support in support_cache: return support_cache[support]
        if any(not (support&S) for S in forced):
            support_cache[support]=0; return 0
        value=universal
        for i,S in enumerate(free):
            if not (support&S): value &= universal^pos[i]
            elif not (support&(full^S)): value &= pos[i]
        support_cache[support]=value
        return value
    # Enumerate fully destroyed bundles of total cost <=k-1, once.
    jstates=[]
    def generate_j(i,mask,cost):
        if i==len(edges): jstates.append((cost,mask)); return
        generate_j(i+1,mask,cost)
        if cost+edges[i][2]<k: generate_j(i+1,mask|(1<<i),cost+edges[i][2])
    generate_j(0,0,0); jstates.sort()
    protected_mask=full if protected is None else sum(1<<u for u in protected)
    possible=universal
    # Try largest centre deletions first for fast rejection.
    for D in sorted(range(1<<n),key=int.bit_count,reverse=True):
        dc=D.bit_count()
        if dc>=k: continue
        remaining=full^D
        for jc,J in jstates:
            if dc+jc>=k: break
            if stats is not None: stats['oracle_deletion_states']+=1
            adj=[0]*n; options=0
            for i,(u,v,w) in enumerate(edges):
                if J>>i&1: continue
                adj[u]|=1<<v; adj[v]|=1<<u
                if D>>u&1 and D>>v&1 and protected_mask>>u&1 and protected_mask>>v&1:
                    options |= compatible((1<<u)|(1<<v))
            for C in connected_components(adj,remaining):
                if not C&protected_mask: continue
                support=C
                for u in bits(C): support |= adj[u]
                options |= compatible(support)
            possible &= options
            if not possible: return False,None
    a=(possible & -possible).bit_length()-1
    allowed=forced+[S if a>>i&1 else full^S for i,S in enumerate(free)]
    return True,allowed


def validate_decomp(n,edges,bags,tree):
    B=[set(b) for b in bags]; adj=[0]*len(B)
    for u,v in tree: adj[u]|=1<<v; adj[v]|=1<<u
    assert len(tree)==len(B)-1 and len(list(connected_components(adj,(1<<len(B))-1)))==1
    assert set.union(*B)==set(range(n))
    assert all(any(u in bag and v in bag for bag in B) for u,v,w in edges)
    for v in range(n):
        containing=sum(1<<i for i,b in enumerate(B) if v in b)
        assert len(list(connected_components(adj,containing)))==1
    return B,adj


def sink_check(n,edges,k,bags,tree,allowed,stats):
    B,adj=validate_decomp(n,edges,bags,tree)
    d=degrees(n,edges); full=(1<<n)-1
    allowed=set(allowed); out=[0]*len(B)
    for u,v in tree:
        X=B[u]&B[v]; assert sum(d[x]+1 for x in X)<k
        # Remove edge, compute union of bags on either side.
        copy=adj.copy(); copy[u]&=~(1<<v); copy[v]&=~(1<<u)
        sides=list(connected_components(copy,(1<<len(B))-1)); assert len(sides)==2
        U=set.union(*(B[i] for i in bits(next(s for s in sides if s>>u&1))))-X
        V=set(range(n))-U-X
        a=sum(1<<i for i in U); b=sum(1<<i for i in V)
        # Empty/full orientations are fixed; nonempty cheap cuts are in allowed.
        au=(a==full or a in allowed); av=(b==full or b in allowed)
        assert au!=av,(n,edges,k,B,tree,U,V,allowed)
        out[v if au else u]+=1
    assert max(out,default=0)<=1 and out.count(0)==1
    sink=out.index(0); core=B[sink]
    actual,groups,pairs,_=actual_graph(n,edges)
    core_actual=sum(1<<v for v in core)
    for u,v,x,y in pairs:
        if u in core and v in core: core_actual|=(1<<x)|(1<<y)
    outside=((1<<len(actual))-1)^core_actual
    for C in connected_components(actual,outside):
        support=0
        for v in bits(C): support |= 1<<groups[v]
        assert any(not support&S for S in allowed),(n,edges,k,sink,core,support)
        stats['outside_components_excluded']+=1
    stats['sink_checks']+=1
    return sink


def decomp_trials(rng,stats):
    def test(n,edges,bags,tree,kind):
        B,_=validate_decomp(n,edges,bags,tree); d=degrees(n,edges)
        k=max([max(d)+2]+[sum(d[x]+1 for x in B[u]&B[v])+1 for u,v in tree])
        if kind.startswith('planted'): k=max(k,7 if kind=='planted_one' else 8)
        if k>sum(d)+n: return
        yes,allowed=exact_star(n,edges,k,stats=stats)
        if yes is None: stats['skipped_oracle_width']+=1; return
        dirs=[]
        for b in B:
            z,_=exact_star(n,edges,k,b,stats=stats)
            assert z is not None
            dirs.append(z)
        assert yes==any(dirs),(n,edges,k,B,tree,yes,dirs)
        if yes:
            sink=sink_check(n,edges,k,bags,tree,allowed,stats)
            assert dirs[sink]
        if kind in ('one','planted_one'):
            block=[]
            for bag in B:
                ids={v:i for i,v in enumerate(sorted(bag))}
                es=[(ids[u],ids[v],w) for u,v,w in edges if u in bag and v in bag]
                q,_=exact_star(len(bag),es,k,stats=stats)
                assert q is not None; block.append(q)
            assert yes==any(block),(n,edges,k,B,yes,block)
            stats['exact_block_or']+=1
        if kind.startswith('planted'): assert yes
        stats['decomposition_cases']+=1; stats['decomposition_yes' if yes else 'decomposition_no']+=1
        stats['decomposition_'+kind]+=1
    # Positive one- and two-adhesion witnesses: triangle port-pair families.
    test(4,[(0,1,2),(0,2,2),(1,2,3),(0,3,1)], [{0,1,2},{0,3}],[(0,1)],'planted_one')
    test(6,[(0,1,2),(0,2,3),(1,2,3),(0,3,1),(1,4,1),(3,5,1),(4,5,1)], [{0,1,2,3,4},{3,4,5}],[(0,1)],'planted_two')
    # Random connected pieces with one- or two-vertex adhesions, bounded order.
    for _ in range(160):
        kind=rng.choice(['one','two']); p=1 if kind=='one' else 2
        a=rng.randint(p+1,4); b=rng.randint(p+1,4)
        n=a+b-p; L=set(range(a)); X=set(range(p)); R=X|set(range(a,n))
        d={}
        for bag in (L,R):
            vv=sorted(bag); rng.shuffle(vv)
            for u,v in zip(vv,vv[1:]): d.setdefault(tuple(sorted((u,v))),rng.randint(1,3))
            for u,v in combinations(sorted(bag),2):
                if rng.random()<.30: d.setdefault((u,v),rng.randint(1,3))
        edges=[(u,v,w) for (u,v),w in sorted(d.items())]
        test(n,edges,[L,R],[(0,1)],kind)
    # Multi-branch / multi-node trees; shared pairs are valid adhesion sets.
    for _ in range(50):
        p=rng.choice([1,2]); n=p+3; X=set(range(p)); bags=[X|{p+i} for i in range(3)]
        edges=[]
        if p==2 and rng.random()<.5: edges.append((0,1,rng.randint(1,2)))
        for i in range(3):
            for x in X: edges.append((x,p+i,rng.randint(1,2)))
        test(n,edges,bags,[(0,1),(1,2)],'one' if p==1 else 'two')


def exceptional_trials(rng,stats):
    for trial in range(430):
        n=rng.randint(4,7); mode=rng.randrange(4)
        edges=[]
        for u,v in combinations(range(n),2):
            if rng.random()<.38:
                w=rng.choice([1,2,3,4] if mode==0 else [3,3,4])
                edges.append((u,v,w))
        if not edges: edges=[(0,1,3)]
        k=max(degrees(n,edges))+2+rng.randrange(4)
        q=rng.randrange(3); adj,groups,pairs,extra_ids=actual_graph(n,edges,q)
        touched=set(rng.sample(range(n),rng.randrange(0, min(2,n)+1)))
        allowed_vertices=[i for i,g in enumerate(groups) if g in touched or g>=n]
        additions=[]
        for _ in range(rng.randrange(0,4)):
            if len(allowed_vertices)<2: break
            x,y=rng.sample(allowed_vertices,2); additions.append((x,y,rng.randint(1,3)))
            adj[x]|=1<<y; adj[y]|=1<<x
        touched_ports={x for u,v,w in additions for x in (u,v)}
        reg=[p for p in pairs if p[2] not in touched_ports and p[3] not in touched_ports]
        exc=[p for p in pairs if p not in reg]
        # Arbitrary mandatory regular pair deletions, not only entire bundles.
        b=min(len(reg),rng.randrange(0,3)); F=rng.sample(reg,b); H=[p for p in reg if p not in F]; g=k-b
        old_Z=marks(global_defects(n,edges,2*k-2))
        h_edges=aggregate((u,v,1) for u,v,x,y in H)
        Zh=marks(global_defects(n,h_edges,2*g-2))
        removed={v for u,v,x,y in exc+F for v in (u,v)}
        assert Zh<=old_Z|radius(n,edges,removed,2*k-2)
        ex_actual=[(x,y,1) for u,v,x,y in exc]+additions
        ex_edges=aggregate((groups[x],groups[y],w) for x,y,w in ex_actual)
        markset=Zh|set(range(n,n+q))|{v for u,v,w in ex_edges for v in (u,v)}|touched
        dF=sum(1<<p[2] for p in F)
        # enumerate all colors for small quotient, sample proper corners otherwise.
        alln=n+q
        choices=[(0,3) if v in markset else range(4) for v in range(alln)]
        num=1
        for a in choices: num*=len(a)
        cols=product(*choices) if num<=4000 else (tuple(rng.choice(tuple(a)) for a in choices) for _ in range(1500))
        for col in cols:
            I={v for v in range(alln) if col[v]==0}; S=I|{v for v in range(alln) if col[v]==1}; T=I|{v for v in range(alln) if col[v]==2}
            all_edges=h_edges+ex_edges
            a=boundary(alln,all_edges,S)
            if a>=g or boundary(alln,all_edges,T)!=a or boundary(alln,all_edges,I)>a: continue
            def construct(j):
                # Choose a concrete prescribed-form blocker, charging exceptional
                # occurrences at full weight but actually deleting just one endpoint.
                P=tuple(0 if x==0 else 1 if x==j else 2 for x in col)
                d=sum(w for u,v,w in ex_edges if P[u]!=P[v])
                chosen=set(); cost=d
                for x,y,w in ex_actual:
                    if P[groups[x]]!=P[groups[y]]: chosen.add(x)
                for C,W in component_records(n,h_edges,P[:n]):
                    cost+=min(len(C),W)
                    if len(C)<=W: chosen.update(C)
                    else:
                        for u,v,x,y in H:
                            if u in C and P[u]!=P[v]: chosen.add(x)
                return cost,chosen,P
            c1=construct(1);c2=construct(2); c,chosen,P=min((c1,c2),key=lambda x:x[0])
            assert c<=a and len(chosen)<=c,(n,edges,additions,F,col,c1[0],c2[0],a)
            D=dF
            for x in chosen: D|=1<<x
            assert D.bit_count()<k
            rem=((1<<len(adj))-1)^D
            pairmasks={(1<<x)|(1<<y) for u,v,x,y in H}
            for C in connected_components(adj,rem):
                cs={P[groups[x]] for x in bits(C)}
                if len(cs)>1:
                    assert C in pairmasks,(n,edges,additions,F,col,chosen,C,cs)
                    stats['isolated_residual_pairs']+=1
            stats['augmented_corners']+=1
            if len(set(col))==4: stats['proper_augmented_corners']+=1
        stats['augmented_graphs']+=1
        stats['modified_matching_occurrences']+=len(exc)
        stats['mandatory_matching_occurrences']+=len(F)
        stats['new_defect_vertices']+=len(Zh-old_Z)


def main():
    rng=Random(1202031); stats=Counter()
    decomp_trials(rng,stats); exceptional_trials(rng,stats)
    print(json.dumps(dict(sorted(stats.items())),sort_keys=True)); print('PASS')

if __name__=='__main__': main()
