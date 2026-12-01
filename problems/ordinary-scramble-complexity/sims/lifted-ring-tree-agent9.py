#!/usr/bin/env python3
"""Finite diagnostics for core projection and compatible near-mincut ring trees.
The proofs are analytic; these tests do not implement the MSO solver.
"""
from itertools import combinations, permutations, product
from collections import Counter, defaultdict
import random


def projection_checks():
    total = 0
    for c in range(1, 5):
        masks = range(1, 1 << c)
        fams = []
        for f in range(1, 1 << len(masks)):
            fs = [s for i, s in enumerate(masks) if f >> i & 1]
            if any(x & y == x or x & y == y for x, y in combinations(fs, 2)):
                continue
            fams.append(fs)
        allmask = (1 << c) - 1
        count = 0
        for L in fams:
            for R in fams:
                if not all(x & y for x in L for y in R):
                    continue
                S = min(L, key=int.bit_count)
                p = S & -S
                left, right = (allmask ^ S) | p, S
                assert left | right == allmask
                assert left.bit_count() + right.bit_count() == c + 1
                assert all(x & left for x in L) and all(y & right for y in R)
                count += 1
        print('projection', c, 'antichains', len(fams), 'cross-intersecting pairs', count)
        total += count
    return total


def prism(l):
    return [(2*i, 2*i+1) for i in range(l)] + [(2*i+j, 2*((i+1)%l)+j) for i in range(l) for j in range(2)]


def joined_prisms(a, b, perm):
    # Delete one rung from each prism, then join the four open ports.
    A = [(u-2,v-2) for u,v in prism(a) if min(u,v)>=2]
    shift=2*(a-1)
    B = [(u-2+shift,v-2+shift) for u,v in prism(b) if min(u,v)>=2]
    left=[0,1,2*(a-2),2*(a-2)+1]
    right=[shift,shift+1,shift+2*(b-2),shift+2*(b-2)+1]
    return 2*(a+b-2), A+B+[(left[i],right[perm[i]]) for i in range(4)]


def crossing(a,b,full):
    return bool(a&b and a&(full^b) and (full^a)&b and (full^a)&(full^b))


def cuts(n, edges):
    full=(1<<n)-1
    by=defaultdict(list)
    for s in range(1,1<<(n-1)):
        v=sum(((s>>a)^(s>>b))&1 for a,b in edges)
        if v<=4: by[v].append(s)
    return full, by


def normal(s,full):
    return s if not (s>>(full.bit_length()-1)) else full^s


def ring_components(n, edges):
    full,by=cuts(n,edges)
    if any(by[c] for c in range(3)) or not by[3] or any(min(x.bit_count(),n-x.bit_count())!=1 for x in by[3]):
        return None
    large=[s for s in by[4] if min(s.bit_count(),n-s.bit_count())>2]
    adj=[[] for _ in large]
    for i,j in combinations(range(len(large)),2):
        if crossing(large[i],large[j],full):
            adj[i].append(j); adj[j].append(i)
    T={large[i] for i,a in enumerate(adj) if not a}
    comps=[]; seen=set()
    for i in range(len(large)):
        if i in seen or not adj[i]: continue
        q=[i]; seen.add(i)
        for u in q:
            for v in adj[u]:
                if v not in seen: seen.add(v); q.append(v)
        C={large[j] for j in q}
        atom=defaultdict(int)
        for v in range(n): atom[tuple((s>>v)&1 for s in sorted(C))]|=1<<v
        beads=list(atom.values())
        assert len(beads)>=4 and all(x.bit_count()%2==0 for x in beads)
        owners={v:i for i,x in enumerate(beads) for v in range(n) if x>>v&1}
        weights=Counter(tuple(sorted((owners[u],owners[v]))) for u,v in edges if owners[u]!=owners[v])
        assert all(w==2 for w in weights.values())
        nbr=[[] for _ in beads]
        for u,v in weights: nbr[u].append(v); nbr[v].append(u)
        assert all(len(x)==2 for x in nbr)
        cyc=[0,nbr[0][0]]
        while len(cyc)<len(beads):
            nxt=next(v for v in nbr[cyc[-1]] if v!=cyc[-2]); assert nxt not in cyc; cyc.append(nxt)
        assert 0 in nbr[cyc[-1]]
        beads=[beads[j] for j in cyc]; l=len(beads)
        target=set()
        for i in range(l):
            for r in range(2,l-1):
                target.add(normal(sum(beads[(i+j)%l] for j in range(r)),full))
        assert target==C
        assert all(any(s==normal(x,full) for x in beads) or s in C or any((s&x)==s or ((full^s)&x)==(full^s) for x in beads) for s in large)
        T.update(normal(x,full) for x in beads)
        comps.append(beads)
    assert all(not crossing(a,b,full) for a,b in combinations(T,2))
    # T is root-avoiding laminar.  Its nodes are shores plus the full root.
    nodes=list(T)+[full]
    parent={s:min((u for u in nodes if s!=u and s&u==s),key=int.bit_count) for s in T}
    children=defaultdict(list)
    for s,p in parent.items(): children[p].append(s)
    for beads in comps:
        splits={normal(x,full) for x in beads}
        centers=[s for s in nodes if set(children[s])|({s} if s!=full else set())==splits]
        assert len(centers)==1, (beads,centers)
        s=centers[0]; assert s==sum(children[s])
    return comps, len(by[4]), len(T)


def lift_ring_checks(n, edges, beads, rng):
    """Use actual path or triangle limbs replacing individual occurrences.
    For every pair of interfaces, enumerate minimal lifts and compare with
    independent interface variants; check consecutive-position containment.
    """
    nextv=n; actual=[]; limbs=[]; occurrence_limb={}
    for i,(u,v) in enumerate(edges):
        mode=rng.randrange(3)
        if mode==0: actual.append((u,v)); continue
        z=list(range(nextv,nextv+(1 if mode==1 else 3))); nextv+=len(z)
        actual.extend([(u,z[0]),(v,z[-1])])
        if len(z)==3: actual.extend([(z[0],z[1]),(z[1],z[2]),(z[2],z[0])])
        occurrence_limb[i]=len(limbs); limbs.append((u,v,z))
    owner={v:i for i,b in enumerate(beads) for v in range(n) if b>>v&1}
    l=len(beads)
    interfaces=[]
    for i in range(l):
        ids=[j for j,(u,v) in enumerate(edges) if {owner[u],owner[v]}=={i,(i+1)%l}]
        assert len(ids)==2
        interfaces.append([occurrence_limb[j] for j in ids if j in occurrence_limb])
    def extension(core, variant):
        s=core
        for j,(u,v,z) in enumerate(limbs):
            a,b=(core>>u)&1,(core>>v)&1
            if a==b:
                if a: s|=sum(1<<w for w in z)
            elif variant[j]: s|=sum(1<<w for w in z)
        return s
    def variants(core, i,j):
        L=interfaces[i]+interfaces[j]
        assert len(set(L))==len(L)
        return [extension(core,dict(zip(L,bits))) for bits in product(range(2),repeat=len(L))]
    total=0; nested=0
    for i,j in combinations(range(l),2):
        core=sum(beads[p] for p in range(i+1,j+1))
        split=[h for h,(u,v,z) in enumerate(limbs) if ((core>>u)^(core>>v))&1]
        assert set(split)==set(interfaces[i]+interfaces[j])
        actual_sets=variants(core,i,j)
        assert len(actual_sets)==2**len(split)
        # For a path singleton or triangle limb, all minimum extensions assign
        # the entire limb to one endpoint. Independently enumerate local masks.
        for h in split:
            u,v,z=limbs[h]
            loc=[(a,b) for a,b in actual if (a in z or b in z) and a in z+[u,v] and b in z+[u,v]]
            best=[]
            for mask in range(1<<len(z)):
                U={u} if core>>u&1 else {v}
                U|={w for q,w in enumerate(z) if mask>>q&1}
                if sum((a in U) != (b in U) for a,b in loc)==1: best.append(mask)
            assert best==[0,(1<<len(z))-1]
        assert all(sum(((s>>u)^(s>>v))&1 for u,v in actual)==4 for s in actual_sets)
        total+=len(actual_sets)
        # Advance j by one interface; hold i variant fixed. All new choices
        # at the advancing interface contain all old choices.
        if j+1<l:
            newcore=core|beads[j+1]
            for fixed in product(range(2),repeat=len(interfaces[i])):
                for oldbits in product(range(2),repeat=len(interfaces[j])):
                    old=extension(core,dict(zip(interfaces[i]+interfaces[j],fixed+oldbits)))
                    for newbits in product(range(2),repeat=len(interfaces[j+1])):
                        new=extension(newcore,dict(zip(interfaces[i]+interfaces[j+1],fixed+newbits)))
                        assert old&new==old; nested+=1
    return total,nested


def main():
    print('projection total',projection_checks())
    graphs=[(2*l,prism(l)) for l in range(4,9)]
    graphs += [joined_prisms(a,b,p) for a,b in [(4,4),(4,5),(5,5)] for p in permutations(range(4))]
    rng=random.Random(921201)
    # Random connected cubic multigraphs, preserving every occurrence.
    for n in (10,12,14):
        for _ in range(20):
            stubs=[v for v in range(n) for _ in range(3)]; rng.shuffle(stubs)
            E=list(zip(stubs[::2],stubs[1::2]))
            if all(u!=v for u,v in E): graphs.append((n,E))
    ct=Counter()
    for n,E in graphs:
        if n<=8: continue
        r=ring_components(n,E)
        if r is None: continue
        comps,cheap,tree=r; ct['graphs']+=1;ct['4-cuts']+=cheap;ct['tree-splits']+=tree;ct['rings']+=len(comps);ct['multiple-rings']+=len(comps)>1
        for beads in comps:
            lifts,nest=lift_ring_checks(n,E,beads,rng);ct['lift-variants']+=lifts;ct['nesting']+=nest
    print(dict(ct))
    assert ct['multiple-rings']>0

if __name__=='__main__': main()
