#!/usr/bin/env python3
"""Independent gadget audit: enumerate disjoint tooth packings before colorings.
All weights doubled. No import from the original author's checker.
"""
from itertools import combinations
from fractions import Fraction

def audit(n, root, ports, half, unit):
    edges = [(u,v,1) for u,v in half] + [(u,v,2) for u,v in unit]
    full=(1<<n)-1
    assert len({tuple(sorted((u,v))) for u,v,w in edges})==len(edges)
    assert all(sum(w for u,v,w in edges if i in (u,v))==4 for i in range(n))
    def crossing(s):
        return sum(1<<i for i,(u,v,w) in enumerate(edges) if ((s>>u)^(s>>v))&1)
    def weight(e):
        return sum(w for i,(u,v,w) in enumerate(edges) if e>>i&1)
    cuts=[crossing(s) for s in range(full+1)]
    tight={s for s in range(1,full) if weight(cuts[s])==4}
    assert min(map(weight,cuts[1:full]))==4
    # Unordered pairs of already-tight shores, rather than union-first submask enumeration.
    domino=[]
    for a,b in combinations(sorted(tight),2):
        if a&b or (a|b) not in tight: continue
        seam=cuts[a]&cuts[b]
        assert weight(seam)==2
        domino.append((a,b,a|b,seam))
    def packs(ds):
        # Unordered disjoint tooth families, independently of handles.
        def go(i, used, seam, d):
            yield (seam,d)
            for j in range(i,len(ds)):
                a,b,t,s=ds[j]
                if used&t==0:
                    yield from go(j+1,used|t,seam|s,d+((a,b),))
        return list(go(0,0,0,()))
    def aligned(h,d):
        return all((a&h==a and b&h==0) or (b&h==b and a&h==0) for a,b in d)
    def colors(ps, external):
        by_seam={}
        for seam,d in ps: by_seam.setdefault(seam,[]).append(d)
        table={}; handles=0; teeth_sizes=set()
        for h in range(full+1):
            if h>>root&1: continue
            ds=[d for d in by_seam.get(cuts[h]&external,[]) if aligned(h,d)]
            if ds:
                handles+=1
                bits=''.join(str(h>>v&1) for v in ports)
                table.setdefault(bits,set()).update(map(len,ds))
                for d in ds:
                    if len(d)%2 and len(d)>=3:
                        teeth_sizes.update((a|b).bit_count() for a,b in d)
        return table,handles,teeth_sizes
    local=[d for d in domino if not (d[2]>>root&1)]
    ps,p_local=packs(domino),packs(local)
    all_mask=(1<<len(edges))-1
    int_mask=sum(1<<i for i,(u,v,w) in enumerate(edges) if root not in (u,v))
    global_tab,global_h,global_sizes=colors(ps,all_mask)
    local_tab,local_h,local_sizes=colors(p_local,int_mask)
    assert not global_sizes, (global_tab,global_sizes)
    # Independent row reduction on all tight cuts, including singleton degree rows.
    basis={}
    for s in sorted(tight):
        row=[Fraction(cuts[s]>>i&1) for i in range(len(edges))]
        for j,r in sorted(basis.items()):
            a=row[j]
            if a: row=[x-a*y for x,y in zip(row,r)]
        j=next((i for i,x in enumerate(row) if x),None)
        if j is not None: basis[j]=[x/row[j] for x in row]
    print(dict(n=n,tight=len(tight),dominoes=len(domino),local_dominoes=len(local),packs=len(ps),local_packs=len(p_local),global_compatible_handles=global_h,local_handles=local_h,rank=len(basis),table={k:sorted(v) for k,v in sorted(local_tab.items())},odd_local_teeth_sizes=sorted(local_sizes)))
    return local_tab,len(basis)

def main():
    r,rr=audit(11,1,(0,2,3,4),[(0,1),(1,2),(2,3),(1,3),(1,4),(4,5),(5,6),(6,7),(7,8),(8,9),(9,10),(0,10)],[(2,6),(3,10),(5,9),(0,7),(4,8)])
    assert r=={'0000':{0},'0110':{2},'1001':{2},'1111':{0}} and rr==17
    l,lr=audit(7,6,(0,5,2,3),[(0,1),(1,2),(3,4),(4,5),(0,6),(2,6),(3,6),(5,6)],[(0,3),(1,4),(2,5)])
    assert l=={'0000':{0},'1111':{0},'1010':{3},'0101':{3},'1001':{1},'0110':{1}}
    print('PASS: independently enumerated tooth packings, all root-fixed colorings, and rational rank.')
if __name__=='__main__': main()
