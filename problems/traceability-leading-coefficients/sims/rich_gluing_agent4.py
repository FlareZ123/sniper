"""Finite diagnostics for the equality-type gluing lemma.
The degree-band argument is analytic; these tests exercise type matching,
rare-type pruning, and simultaneous gluing, not all code parameters.
"""
from itertools import permutations, combinations, product


def descriptor(words, S):
    n = len(words[0]); cols=[]; residual=set()
    for i in range(n):
        d={}; col=[]
        for x in words:
            if (i,x[i]) in S:
                col.append(('S',x[i]))
            else:
                col.append(('P',d.setdefault(x[i],len(d))))
                residual.add((i,x[i]))
        cols.append(tuple(col))
    return tuple(cols),residual


def all_types(C,S,h):
    return {descriptor(w,S)[0] for k in range(1,min(h,len(C))+1)
            for w in permutations(C,k)}


def greedy_reserves(C,S,h,R):
    # Greedy matching (sufficient for a robustness certificate, not maximum).
    records={}
    for k in range(1,min(h,len(C))+1):
        for w in permutations(C,k):
            p,A=descriptor(w,S)
            if not A: continue
            if p not in records: records[p]=(0,set())
            m,U=records[p]
            if m<R and A.isdisjoint(U): records[p]=(m+1,U|A)
    return records


def prune(C,S,h,R):
    C=tuple(C); steps=0
    while True:
        bad=next(((p,U) for p,(m,U) in greedy_reserves(C,S,h,R).items() if m<R),None)
        if bad is None: return C,steps
        p,U=bad
        new=tuple(x for x in C if all((i,a) not in U for i,a in enumerate(x)))
        assert len(new)<len(C)
        assert p not in all_types(new,S,h)
        C=new;steps+=1


def glue(C,S,k):
    n=len(C[0]); used=[{x[i] for x in C} for i in range(n)]
    nxt=[max(u)+1 for u in used]; maps=[]
    for b in range(k):
        D={}
        for i in range(n):
            for a in sorted(used[i]):
                if (i,a) in S: D[i,a]=a
                else: D[i,a]=nxt[i];nxt[i]+=1
        maps.append(D)
    return tuple(sorted({tuple(D[i,a] for i,a in enumerate(x)) for x in C for D in maps}))


def is_ta(C,t):
    for k in range(1,min(t,len(C)-1)+1):
        for Y in combinations(C,k):
            for z in product(*(set(col) for col in zip(*Y))):
                best=max(sum(a==b for a,b in zip(y,z)) for y in Y)
                if any(sum(a==b for a,b in zip(x,z))>=best for x in C if x not in Y):
                    return False
    return True


def cert(C,S,t):
    h=t+1;R=h*len(C[0])+1
    rec=greedy_reserves(C,S,h,R)
    assert all(m>=R for m,U in rec.values())
    D=glue(C,S,2)
    assert all_types(D,S,h).issubset(all_types(C,S,h))
    assert is_ta(C,t) and is_ta(D,t)
    F=sum(all((i,a) in S for i,a in enumerate(x)) for x in C)
    assert len(D)==2*(len(C)-F)+F
    return len(rec),len(C),len(D)


def main():
    # Naive disjoint copies can destroy TA: a length-4 code sharing 3 constants.
    C=tuple((0,0,0,i) for i in range(4))
    assert is_ta(C,2)
    assert not is_ta(glue(C,set(),2),2)
    assert is_ta(glue(C,{(0,0),(1,0),(2,0)},2),2)
    # Robust type families with both disjoint and shared distinguished labels.
    cases=[]
    C=tuple((i,i) for i in range(21))
    cases.append(cert(C,set(),2))
    C=tuple((0,0,i) for i in range(30))
    cases.append(cert(C,{(0,0),(1,0)},2))
    # An all-distinguished word is retained once, and can never be duplicated
    # in an ordered distinct-word tuple, even if it belongs to multiple copies.
    C=tuple((0,i,i) for i in range(1,31))+((0,0,0),)
    cases.append(cert(C,{(0,0),(1,0),(2,0)},2))
    # Prune a rare type by deleting a hitting set of residual labels.
    C=tuple((i,i) for i in range(1,22))+((0,0),)
    S={(0,0)};D,steps=prune(C,S,3,7)
    assert len(D)==21 and steps>=1
    cases.append(cert(D,S,2))
    print('PASS: 4 robust gluing cases,',sum(x[0] for x in cases),'nonempty residual types,',sum(x[1] for x in cases),'base and',sum(x[2] for x in cases),'glued words; rare-type pruning and naive-disjoint counterexample.')


if __name__=='__main__': main()
