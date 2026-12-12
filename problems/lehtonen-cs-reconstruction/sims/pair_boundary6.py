"""Exact small allocation certificates for the two-surplus mixed-deck boundary."""
from pair_replacement_cert6 import TYPES, profiles, promotion


def triple_profiles():
    b = [(1,3),(2,1),(3,1),(3,1),(1,1)]
    for j in (0,2,3,4):
        yield tuple(sorted((a,c+int(i==1)+2*int(i==j))
                           for i,(a,c) in enumerate(b)
                           if (a,c+int(i==1)+2*int(i==j)) != (1,1)))


def groupcost(a,b):
    return a+max(0,2-min(a,b))-2


def run():
    P = sorted({v for m in TYPES for v in profiles(m)})
    T = sorted(set(triple_profiles()))
    pure = ((2,2),(2,3),(3,2))
    one_way = {((2,1),(2,1),(3,5)),((2,1),(2,2),(3,4)),((2,1),(2,3),(3,3))}
    assert len(P)==21 and len(T)==3 and pure in P and one_way.issubset(P)
    families = exchanges = 0
    for v in [x for x in P if x!=pure]+T:
        assert sum(a for a,b in v)==sum(b for a,b in v)
        w = v if any(a==1<b for a,b in v) else tuple(sorted((b,a) for a,b in v))
        for p,bound in [(1,7),(2,5),(3,4)]:
            c,i,gs = promotion(w,p)
            assert c<=bound and w[i][0]==1 and w[i][1]>=2
            assert sorted(x for g in gs for x in g)==list(w[:i]+w[i+1:]) and len(gs)<=p
            assert sum(groupcost(sum(a for a,b in g),sum(b for a,b in g)) for g in gs)==c
            families+=1
        opts = [(v[j][0]-2+sum(groupcost(a,b) for t,(a,b) in enumerate(v) if t not in (i,j)),i,j)
                for i,(a,b) in enumerate(v) if a==1<b
                for j,(a,b) in enumerate(v) if b==1<a]
        if opts:
            c,i,j = min(opts)
            assert c<=3 and len(v)-2<=4
            exchanges+=1
        else:
            assert v in one_way
    assert families==69 and exchanges==20
    print('pair profiles',len(P),'triple profiles',len(T),'promotion partitions',families,'exchange layouts',exchanges,'PASS')


if __name__=='__main__':
    run()
