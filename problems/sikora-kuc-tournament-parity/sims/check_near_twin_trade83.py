#!/usr/bin/env python3
"""Literal finite verification of unmarked near-twin trade factorization."""
from itertools import combinations
from collections import defaultdict
from random import Random

def bits(s):
    while s:
        b=s&-s
        yield b.bit_length()-1
        s^=b

def submasks(s):
    x=s
    while True:
        yield x
        if not x:return
        x=(x-1)&s

def graph(rows,B):
    n=len(rows)
    near=[0]*n
    edges=[0]*n
    def add(a,b):
        edges[a]|=1<<b
        edges[b]|=1<<a
    for i,j in combinations(range(n),2):
        D=(rows[i]^rows[j])&~((1<<i)|(1<<j))
        if D.bit_count()<=B:
            near[i]|=1<<j
            near[j]|=1<<i
            add(i,j)
            for k in bits(D):
                add(i,k);add(j,k)
    assert max(map(int.bit_count,near),default=0)<=4*B+2
    assert sum(map(int.bit_count,edges))<=2*(2*B+1)**2*n
    return near,edges

def components(edges,A):
    out=[]
    while A:
        C=A&-A
        todo=C
        A^=C
        while todo:
            v=(todo&-todo).bit_length()-1
            todo^=1<<v
            new=edges[v]&A
            todo|=new;C|=new;A^=new
        out.append(C)
    return out

def incoming(rows,S,x):
    return ((S&~(1<<x)&~rows[x]).bit_count()&1)

def success(rows,S,target):
    return all(incoming(rows,S,x)==((target>>x)&1) for x in bits(S))

def check(rows,B,A,targets):
    n=len(rows);full=(1<<n)-1
    near,E=graph(rows,B)
    Cs=[C for C in components(E,A) if C.bit_count()<=B]
    groups=[components(near,C) for C in Cs]
    exterior=full^sum(Cs)
    for i,gs in enumerate(groups):
        for j,hs in enumerate(groups):
            if i>=j:continue
            for g in gs:
                for h in hs:
                    arcs={bool(rows[x]&(1<<y)) for x in bits(g) for y in bits(h)}
                    assert len(arcs)==1
    def signature(S):
        O=S&exterior
        parity=tuple(tuple((S&g).bit_count()%2 for g in gs) for gs in groups)
        profiles=tuple(tuple(incoming(rows,S&C,x) for x in bits(O)) for C in Cs)
        return O,parity,profiles
    for target in targets:
        actual=defaultdict(set)
        for S in submasks(full):
            if success(rows,S,target):
                actual[signature(S)].add(S)
        for (O,pat,prof),good in actual.items():
            assert all((incoming(rows,O,x)^sum(p[j] for p in prof)%2)
                       ==((target>>x)&1)
                       for j,x in enumerate(bits(O)))
            pred={O}
            for i,C in enumerate(Cs):
                # Compute every candidate's incoming parity from revealed
                # outside labels and other groups using representative arcs.
                ext=0
                for x in bits(C):
                    v=incoming(rows,O,x)
                    for j,gs in enumerate(groups):
                        if j==i:continue
                        for q,g in enumerate(gs):
                            y=next(bits(g))
                            if rows[y]&(1<<x):
                                v^=pat[j][q]
                    ext|=v<<x
                local=[S for S in submasks(C)
                       if tuple((S&g).bit_count()%2 for g in groups[i])==pat[i]
                       and tuple(incoming(rows,S,x) for x in bits(O))==prof[i]
                       and success(rows,S,target^ext)]
                pred={S|Q for S in pred for Q in local}
            assert pred==good
    return len(Cs)

def tournament(n,code):
    rows=[0]*n
    for k,(i,j) in enumerate(combinations(range(n),2)):
        if code>>k&1:rows[i]|=1<<j
        else:rows[j]|=1<<i
    return rows

def main():
    checks=0
    for n in range(1,6):
        F=(1<<n)-1
        for code in range(1<<(n*(n-1)//2)):
            rows=tournament(n,code)
            for B in range(1,min(n,3)+1):
                for A in [F,F^1,F&0x55]:
                    check(rows,B,A,[0,F,F&0x55]);checks+=1
    rng=Random(8305082)
    for n in range(6,10):
        F=(1<<n)-1
        for _ in range(40):
            rows=tournament(n,rng.getrandbits(n*(n-1)//2))
            B=rng.randrange(1,5)
            A=rng.getrandbits(n)
            check(rows,B,A,[0,F,rng.getrandbits(n)]);checks+=1
    # Planted two transitive triples with cyclic quotient plus a singleton.
    # Reverse exactly one middle-middle cross arc. Roots 0,3,6 have odd
    # indegrees; the full seven also has odd indegrees. Each triple agrees
    # externally to the singleton, and the 2-to-6 trade is count-changing.
    rows=[0]*7
    core=lambda i: min(i//3,2)
    for i,j in combinations(range(7),2):
        a,b=core(i),core(j)
        win=True if a==b else (b-a)%3==1
        if (i,j)==(1,4):win=not win
        if win:rows[i]|=1<<j
        else:rows[j]|=1<<i
    root=(1<<0)|(1<<3)|(1<<6)
    assert success(rows,root,127) and success(rows,127,127)
    assert check(rows,6,63,[127])==1
    print(f"PASS {checks} finite graph/factorization cases and planted 2-to-6 trade")
if __name__=="__main__":
    main()
