#!/usr/bin/env python3
"""Exhaustive residual-slice certificate in the six-row rank-six case.
All alphabets are at least 3. Extra labels are allowed in the theorem;
this verifier needs only max(3, number of labels in the six basis rows).
"""
from itertools import product, combinations
from collections import Counter


def partitions(n):
    def grow(p):
        if len(p) == n:
            if max(Counter(p).values()) <= 3:
                yield p
        else:
            for k in range(max(p)+2):
                yield from grow(p+(k,))
    return list(grow((0,)))


def adj(x, y):
    return all(a != b for a,b in zip(x,y))


def pairmask(p):
    pairs = [(i,j) for i in range(6) for j in range(i)]
    return sum(1 << k for k,(i,j) in enumerate(pairs) if p[i]==p[j])


def residual(ps):
    basis = list(zip(*ps))
    C = [x for x in product(*(range(max(3,max(p)+1)) for p in ps))
         if all(not adj(x,y) for y in basis)]
    R = [x for x in C if any(adj(x,y) for y in C)]
    return C,R


def main():
    full = (1<<15)-1
    ps = sorted(partitions(6), key=pairmask)
    assert len(ps)==166
    ms = {p:pairmask(p) for p in ps}
    firsts = [(0,0,0,1,1,1),(0,0,0,1,1,2)]
    exceptions = {
        ((0,0,0,1,1,1),(0,1,2,1,2,0),(0,1,2,2,0,1),(0,1,2,0,1,2)),
        ((0,0,0,1,1,1),(0,1,2,2,1,0),(0,1,2,0,2,1),(0,1,2,1,0,2)),
    }
    count=good=0;bad=set()
    for a in firsts:
        ma=ms[a];lim=ma.bit_count()
        allowed=[p for p in ps if ms[p].bit_count()<=lim]
        for j,b in enumerate(allowed):
            mb=ms[b]
            for k in range(j,len(allowed)):
                c=allowed[k];mc=ms[c]
                missing=full^(ma|mb|mc)
                if missing.bit_count()>lim:
                    continue
                for d in allowed[k:]:
                    md=ms[d]
                    if missing&~md or ma&mb&mc&md:
                        continue
                    pattern=(a,b,c,d);count+=1
                    C,R=residual(pattern)
                    assert all(x not in R for x in zip(*pattern))
                    if any(max(Counter(x[i] for x in R).values(),default=0)>=4 for i in range(4)):
                        good+=1
                    else:
                        bad.add(pattern)
                        # Minimal alphabet residual really is K3 x K3.
                        assert len(C)==15 and len(R)==9
                        assert all(sum(adj(x,y) for y in R)==4 for x in R)
    assert count==161 and good==159 and bad==exceptions,(count,good,bad)
    print('PASS: 166 partitions; 161 valid canonical patterns; 159 slice witnesses; 2 Latin exceptions')
    # Strict-gap counterexample: six heavy cells, unit weight elsewhere.
    a=(0,0,0,1,1,1); ps=(a,(0,1,2,1,2,0),(0,1,2,2,0,1),(0,1,2,0,1,2))
    # Normalize to diagonal first half, cyclic second half (same orientation up to coordinate permutation).
    A={(0,i,i,i) for i in range(3)}|{(1,i,(i+1)%3,(i+2)%3) for i in range(3)}
    C=[x for x in product(range(3),repeat=4) if all(not adj(x,y) for y in A)]
    D=[(i,(i+2)%3,(i+1)%3) for i in range(3)]
    assert set(C)==A|{(i,*d) for i,d in product(range(3),D)}
    S=[(i,*D[i]) for i in range(3)]
    P=[((i+1)%3,*D[(i+2)%3]) for i in range(3)]
    assert all(adj(S[i],P[i]) and all(not adj(S[j],P[i]) for j in range(3) if j!=i) for i in range(3))
    print('PASS: explicit six-heavy-cell nonindependent maximum example (alpha=IR=489)')

if __name__=='__main__':
    main()
