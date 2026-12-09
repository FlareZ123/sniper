"""Exhaustive integer certificate: the parity bound 1064 at 14 x 17 is unattainable.
No external solver. Mathematical reduction is in all-width-13-14-agent32.md.
"""
from itertools import combinations, combinations_with_replacement, permutations

V = range(7)
EDGES = tuple(combinations(V, 2))
EI = {e:i for i,e in enumerate(EDGES)}
PAIRS = tuple(sum(1<<i for i in e) for e in EDGES)
TRIPLES = tuple(sum(1<<i for i in t) for t in combinations(V,3))
TE = tuple(tuple(EI[e] for e in EDGES if all(t>>i&1 for i in e)) for t in TRIPLES)
ET = tuple(tuple(t for t,ee in enumerate(TE) if e in ee) for e in range(21))


def high_graph(graph):
    cycles = ((0,1,2,3,4,5,6),) if graph==0 else ((0,1,2),(3,4,5,6))
    return {tuple(sorted((c[i],c[(i+1)%len(c)]))) for c in cycles for i in range(len(c))}


def automorphisms(H):
    return [p for p in permutations(V)
            if {tuple(sorted((p[i],p[j]))) for i,j in H}==H]


def permute_mask(mask,p):
    return sum(1<<p[i] for i in V if mask>>i&1)


def canonical(special,autos,typ):
    for p in autos:
        image=tuple(permute_mask(x,p) for x in special)
        if typ==0: image=tuple(sorted(image))
        if image<special: return False
    return True


def decompose(residual,m):
    """All multisets of m triples with the prescribed pair multiplicities.
    Consume all copies of the lexicographically first remaining edge at once.
    Its incident triangles are chosen in nondecreasing order; hence unique.
    """
    if m==0:
        if not any(residual): yield ()
        return
    e=next((i for i,v in enumerate(residual) if v),None)
    if e is None:return
    k=residual[e]
    options=tuple(t for t in ET[e] if all(residual[a] for a in TE[t]))
    for chosen in combinations_with_replacement(options,k):
        r=list(residual)
        for t in chosen:
            for a in TE[t]:r[a]-=1
        if min(r)<0:continue
        for tail in decompose(tuple(r),m-k):
            yield tuple(TRIPLES[t] for t in chosen)+tail


def first_rows(special,H,typ):
    m,L=(13,9) if typ==0 else (15,8)
    # Normalized column weights: 3 (ordinary), 2 or 1 (special).
    d=[L-sum(7-2*x.bit_count() for x in special if x>>i&1) for i in V]
    if min(d)<0 or max(d)>m:return None
    h=[d[i]+sum(x>>i&1 for x in special) for i in V]
    residual=[]
    for i,j in EDGES:
        x=h[i]+h[j]-(8 if (i,j) in H else 10)
        if x<0 or x%2:return None
        r=x//2-sum(bool(x>>i&1 and x>>j&1) for x in special)
        if r<0:return None
        residual.append(r)
    if sum(residual)!=3*m:return None
    if any(sum(residual[EI[tuple(sorted((i,j)))]] for j in V if i!=j)!=2*d[i] for i in V):return None
    return tuple(residual),m


def all_row_masks(typ):
    if typ==0:
        return [r for r in range(1<<17) if r.bit_count()+2*(r&15).bit_count()==9]
    return [r for r in range(1<<17) if r.bit_count()+4*(r&1)+2*((r>>1)&1)==8]


def second_groups(P,possible):
    """Choose seven rows at distance 8 from each first-group row.
    Internal distances are 8 or 10, exactly two 8-neighbors at every row.
    """
    C=tuple(r for r in possible if all((r^p).bit_count()==8 for p in P))
    def go(chosen,degree,remaining):
        if len(chosen)==7:
            if all(d==2 for d in degree):yield chosen
            return
        if len(chosen)+len(remaining)<7:return
        for i,r in enumerate(remaining):
            high=tuple((r^x).bit_count()==8 for x in chosen)
            if sum(high)>2 or any(d+e>2 for d,e in zip(degree,high)):continue
            next_deg=tuple(d+e for d,e in zip(degree,high))+(sum(high),)
            if any(d+6-len(chosen)<2 for d in next_deg):continue
            tail=tuple(s for s in remaining[i+1:] if (r^s).bit_count() in (8,10))
            yield from go(chosen+(r,),next_deg,tail)
    for N in go((),(),C):
        # An orientation is equivalent to an extra row O at distance 8 from
        # every P and N row. O is the complement of the column-flip mask.
        orientation=next((o for o in C if all((o^n).bit_count()==8 for n in N)),None)
        yield N,orientation


def run(typ,graph):
    H=high_graph(graph);autos=automorphisms(H);possible=all_row_masks(typ)
    if typ==0:
        pool=combinations_with_replacement(sorted(PAIRS),4)
    else:
        pool=((1<<i,p) for i in V for p in PAIRS)
    raw=canonical_count=feasible=first=second=orientations=0
    for sp in pool:
        raw+=1
        if not canonical(sp,autos,typ):continue
        canonical_count+=1
        setup=first_rows(sp,H,typ)
        if setup is None:continue
        feasible+=1
        for ordinary in decompose(*setup):
            first+=1
            cols=sp+tuple(sorted(ordinary))
            assert len(cols)==17
            P=tuple(sum(((x>>i)&1)<<z for z,x in enumerate(cols)) for i in V)
            assert all((P[i]^P[j]).bit_count()==(8 if (i,j) in H else 10) for i,j in EDGES)
            for N,o in second_groups(P,possible):
                second+=1
                # Cauchy equality guarantees the second-group column sums.
                assert all(sum((p>>z)&1 for p in P)==sum((n>>z)&1 for n in N) for z in range(17))
                if o is not None:orientations+=1
    return (raw,canonical_count,feasible,first,second,orientations)


def main():
    expected={(0,0):(10626,816,118,832,717,0),
              (0,1):(10626,438,60,508,37,0),
              (1,0):(147,12,9,169,0,0),
              (1,1):(147,14,9,244,0,0)}
    for key,want in expected.items():
        got=run(*key)
        print(key,got,flush=True)
        assert got==want,(key,got,want)
    print('PASS: 1753 first groups, 754 two-group completions, no orientation')

if __name__=='__main__':main()
