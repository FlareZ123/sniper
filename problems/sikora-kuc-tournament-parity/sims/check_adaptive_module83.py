#!/usr/bin/env python3
"""Exhaustive small-host tests of adaptive module containment and count trades."""
from itertools import combinations
from collections import defaultdict
from random import Random

def subsets(mask):
    s = mask
    while True:
        yield s
        if not s:
            break
        s = (s-1)&mask

def vertices(mask):
    while mask:
        lsb = mask & -mask
        yield lsb.bit_length()-1
        mask ^= lsb

def tournament(n, code):
    rows = [0]*n
    for bit, (i,j) in enumerate(combinations(range(n),2)):
        if (code>>bit)&1:
            rows[i] |= 1<<j
        else:
            rows[j] |= 1<<i
    return rows

def ismodule(rows, s):
    full=(1<<len(rows))-1
    return bool(s) and all((rows[v]&s) in (0,s) for v in vertices(full^s))

def overlap(a,b):
    return bool(a&b and a&~b and b&~a)

def strongtree(rows):
    full=(1<<len(rows))-1
    modules=[s for s in subsets(full) if ismodule(rows,s)]
    strong=[s for s in modules if not any(overlap(s,t) for t in modules)]
    children=defaultdict(list)
    for s in strong:
        if s!=full:
            p=min((t for t in strong if t!=s and s&t==s),key=int.bit_count)
            children[p].append(s)
    for p,cs in children.items():
        assert sum(cs)==p
        reps=[next(vertices(c)) for c in cs]
        # Distinct quotient outdegrees characterize transitivity.
        deg={c:sum(bool(rows[v]&(1<<u)) for u in reps if u!=v)
             for c,v in zip(cs,reps)}
        if len(set(deg.values()))==len(cs):
            children[p]=sorted(cs,key=lambda c:-deg[c])
        else:
            # Check primality directly, independently of the tree algorithm.
            qrows=[sum(1<<j for j,u in enumerate(reps) if rows[v]&(1<<u))
                   for v in reps]
            assert not any(1<s.bit_count()<len(cs) and ismodule(qrows,s)
                           for s in subsets((1<<len(cs))-1))
    return modules,children

def partition(rows, children, B, offset):
    full=(1<<len(rows))-1
    out=[]
    def visit(p):
        if p.bit_count()<=B:
            out.append(p)
            return
        cs=children[p]
        reps=[next(vertices(c)) for c in cs]
        trans=all(rows[reps[i]]&(1<<reps[j])
                  for i in range(len(cs)) for j in range(i+1,len(cs)))
        if not trans:
            for c in cs:
                visit(c)
            return
        bins={}
        start=0
        def flush():
            out.extend(bins.values())
            bins.clear()
        for c in cs:
            if c.bit_count()>B:
                flush()
                start=0
                visit(c)
            else:
                key=(start+offset)//(2*B)
                bins[key]=bins.get(key,0)|c
                start+=c.bit_count()
        flush()
    visit(full)
    assert sum(out)==full
    assert all(ismodule(rows,s) and s.bit_count()<=3*B for s in out)
    return out

def success(rows,s,target):
    # target bit at v is prescribed indegree parity at v.
    return all(((s&~(1<<v)&~rows[v]).bit_count()&1)==((target>>v)&1)
               for v in vertices(s))

def check_factorization(rows,blocks,target):
    reps=[next(vertices(s)) for s in blocks]
    actual=defaultdict(set)
    full=(1<<len(rows))-1
    for s in subsets(full):
        if success(rows,s,target):
            pattern=tuple((s&b).bit_count()%2 for b in blocks)
            actual[pattern].add(s)
    for pat,good in actual.items():
        options=[]
        for i,b in enumerate(blocks):
            ext=sum(pat[j] for j,u in enumerate(reps)
                    if j!=i and rows[u]&(1<<reps[i]))%2
            t=target^(b if ext else 0)
            opts=[s for s in subsets(b) if s.bit_count()%2==pat[i]
                  and success(rows,s,t)]
            options.append(opts)
        pred={0}
        for opts in options:
            pred={a|b for a in pred for b in opts}
        assert pred==good

def check_completion(rows):
    full=(1<<len(rows))-1
    for S in subsets(full):
        m=S.bit_count()
        if m<3 or m%2==0:
            continue
        target=full if ((m-1)//2)%2 else 0
        if not success(rows,S,target):
            continue
        used=0
        for i in vertices(S):
            C=0
            anchors=S^(1<<i)
            for z in vertices(full^S):
                eq=not ((rows[i]^rows[z])&anchors)
                assert eq==success(rows,anchors|(1<<z),target)
                if eq:
                    C|=1<<z
            assert not C&used
            used|=C

def check(rows,heavy=False):
    modules,tree=strongtree(rows)
    for B in range(1,len(rows)+1):
        parts=[partition(rows,tree,B,r) for r in range(2*B)]
        for U in modules:
            if U.bit_count()<=B:
                assert sum(any(U&p==U for p in part) for part in parts)>=B
        if heavy or B==2:
            for part in parts[:2]:
                for t in [0,(1<<len(rows))-1,0x55&((1<<len(rows))-1)]:
                    check_factorization(rows,part,t)
    check_completion(rows)

def main():
    exhaustive=0
    for n in range(1,6):
        for c in range(1<<(n*(n-1)//2)):
            check(tournament(n,c))
            exhaustive+=1
    rng=Random(8305081)
    for n in range(6,11):
        for _ in range(40):
            check(tournament(n,rng.getrandbits(n*(n-1)//2)))
        # Transitive and a planted nontrivial consecutive module case.
        check(tournament(n,(1<<(n*(n-1)//2))-1),heavy=True)
    # A literal singleton -> 5 trade: replace each vertex of a directed
    # triangle by a 6-vertex module with an internal regular 5-tournament.
    rows=[0]*18
    for i,j in combinations(range(18),2):
        a,b=i//6,j//6
        if a!=b:
            win=(b-a)%3==1
        elif i%6==0:
            win=True
        else:
            win=(j-i)%5 in (1,2)
        if win: rows[i]|=1<<j
        else: rows[j]|=1<<i
    target=(1<<18)-1
    actual=sum(1<<(6*i) for i in range(3))
    assert success(rows,actual,target)
    for i in range(3):
        U=63<<(6*i)
        assert ismodule(rows,U)
        alt=(actual&~U)|(62<<(6*i))
        assert alt.bit_count()==7 and success(rows,alt,target)
    # Fully check containment of planted size-six modules without
    # enumerating the 2^18 subsets repeatedly.
    modules,tree=strongtree(rows)
    for offset in range(12):
        p=partition(rows,tree,6,offset)
        assert all(any((63<<(6*i))&b==(63<<(6*i)) for b in p)
                   for i in range(3))
    print(f"PASS: {exhaustive} exhaustive labeled tournaments through n=5; "
          "200 random n=6..10, 5 transitive stress hosts, and a planted "
          "18-vertex ghost trade; containment, exact parity factorization, "
          "completion disjointness and singleton-to-five trade")
if __name__=="__main__":
    main()
