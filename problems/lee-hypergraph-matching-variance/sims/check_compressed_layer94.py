"""Exact finite replay of the shared-layer vacancy lemma at lambda=1.
A lower module has independent root stars or disjoint pairs of roots in one
edge (with private dummy leaves). All weights are actual matching counts.
No sampling or floating-point arithmetic enters the tests.
"""
from fractions import Fraction as Q
from itertools import product
from math import ceil


def layer(degrees, r, c):
    slots = [(a, j) for a, D in enumerate(degrees) for j in range(D)]
    n = len(slots)
    conflict = [set() for _ in slots]
    for i, (a, _) in enumerate(slots):
        conflict[i].update(j for j, (b, _) in enumerate(slots) if i != j and a == b)
    colors = []
    child_parts = []
    B = 0
    for _ in range(r):
        bins = [[] for _ in range(ceil(n/c)+max(degrees)+r*c+1)]
        which = []
        for i in range(n):
            forbidden = {which[j] for j in conflict[i] if j < i}
            b = next(b for b, old in enumerate(bins) if b not in forbidden and len(old) < c)
            bins[b].append(i)
            which.append(b)
        used = [b for b, group in enumerate(bins) if group]
        remap = {b:B+i for i,b in enumerate(used)}
        colors.append([remap[b] for b in which])
        child_parts.append(list(range(B,B+len(used))))
        B += len(used)
        for group in bins:
            for i in group:
                conflict[i].update(j for j in group if j != i)
    E = [tuple(col[i] for col in colors) for i in range(n)]
    assert all(len(set(e)) == r for e in E)
    for i,e in enumerate(E):
        for j,f in enumerate(E[:i]):
            assert (slots[i][0]==slots[j][0])+len(set(e)&set(f)) <= 1
    inc=[0]*B
    for e in E:
        for b in e: inc[b]+=1
    assert all(1 <= a <= c for a in inc)
    assert max(inc) == c
    by_parent=[[] for _ in degrees]
    for (a,_),e in zip(slots,E): by_parent[a].append(e)
    return by_parent, child_parts, B


def exact_check(degrees, r, c, mode):
    d=max(degrees)+1
    assert min(degrees)>=d-c
    E,parts,B=layer(degrees,r,c)
    # Descendant partition factor: each group loses its factor on deletion of
    # any one of its roots. For a pair mode, intact pair has one optional edge.
    if mode=='pairs':
        groups=[]
        for part in parts:
            groups.extend(part[i:i+2] for i in range(0,len(part),2))
        f=2
        L,U=Q(1,2),Q(1)
    else:
        groups=[[i] for i in range(B)]
        f=int(mode)+1
        L=U=Q(1,f)
    group={b:i for i,g in enumerate(groups) for b in g}
    opts=[]
    for es in E:
        opts.append([(0,0)]+[(sum(1<<b for b in e),sum(1<<group[b] for b in e)) for e in es])
    # Different child colors ensure distinct group indices within each edge.
    totals={}; states=0
    for active_mask in range(1<<len(E)):
        inds=[i for i in range(len(E)) if active_mask>>i&1]
        z=0
        for chosen in product(*(opts[i] for i in inds)):
            used=touch=0
            for b,g in chosen:
                if used&b: break
                used|=b; touch|=g
            else:
                z+=f**(len(groups)-touch.bit_count()); states+=1
        totals[active_mask]=z
    eta=Q(r*c*2**r,d-c)
    assert eta<=Q(1,4)
    lower=1/(1+(d-1)*U**r)
    upper=1/((1+(d-c)*L**r)*(1-2*eta))
    ncheck=0
    for mask,z in totals.items():
        for a in range(len(E)):
            if mask>>a&1:
                q=Q(totals[mask^(1<<a)],z)
                assert lower<=q<=upper,(mode,mask,a,q,lower,upper)
                ncheck+=1
    print(mode, 'parents',len(E),'slots',sum(degrees),'child roots',B,'valid layer states',states,'conditional ratios',ncheck)
    return states,ncheck

if __name__=='__main__':
    a=[exact_check([78,79,79],2,2,x) for x in ('pairs','0','4','15')]
    print('TOTAL',sum(x[0] for x in a),sum(x[1] for x in a))
