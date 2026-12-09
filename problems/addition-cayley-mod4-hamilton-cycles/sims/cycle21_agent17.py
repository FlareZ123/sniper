#!/usr/bin/env python3
"""Exact replay of Beisegel 4.23 counterexample and minimal-order claim."""
from itertools import permutations, combinations
from math import gcd

def edges(n, S):
    return {(x, y) for x in range(n) for y in range(x+1,n)
            if (x+y)%n in S}


def matchings(U, E):
    if not U:
        yield frozenset()
        return
    x = min(U, key=lambda a: (sum(tuple(sorted((a,b))) in E for b in U-{a}), a))
    for y in sorted(U-{x}):
        e = tuple(sorted((x,y)))
        if e in E:
            for M in matchings(U-{x,y}, E):
                yield M | {e}


def cycle_components(n, E):
    adj = [sorted(y if x == i else x for x,y in E if i in (x,y)) for i in range(n)]
    assert all(len(a)==2 for a in adj)
    U = set(range(n)); ans=[]
    while U:
        a=min(U); path=[a]; U.remove(a); p=a; x=adj[a][0]
        while x!=a:
            assert x in U
            path.append(x); U.remove(x)
            p,x=x,next(y for y in adj[x] if y!=p)
        ans.append(path)
    return ans


def witness(n,S):
    E=edges(n,S)
    adj=[sorted(y if x==i else x for x,y in E if i in (x,y)) for i in range(n)]
    def dfs(path, U):
        if not U:
            if path[0] in adj[path[-1]]:return path
            return None
        for x in adj[path[-1]]:
            if x in U:
                C=dfs(path+[x],U-{x})
                if C:return C
        return None
    return dfs([0],set(range(1,n)))


def verify_cycle(n,S,C):
    assert len(C)==n and set(C)==set(range(n))
    assert all((x+y)%n in S for x,y in zip(C,C[1:]+C[:1]))


def orbit(n,b):
    return {(z-x)*pow((y-x)%n,-1,n)%n for x,y,z in permutations((0,1,b)) if gcd(y-x,n)==1}


def main():
    n=21; S={0,1,5}; E=edges(n,S)
    D={i for i in range(n) if sum(i in e for e in E)==2}
    assert D=={0,11,13}; U=set(range(n))-D
    assert all(sum(i in e for e in E)==3 for i in U)
    Ms=list(matchings(U,E)); assert len(Ms)==8 and len(set(Ms))==8
    for M in Ms:
        C=cycle_components(n,E-M)
        assert len(C)>1
        print('omitted',sorted(M),'components',C)
    for n in (5,9,13,17,21):
        for a,b in combinations(range(1,n),2):
            if gcd(gcd(n,a),b)==1:
                assert any(gcd(d,n)==1 for d in (a,b,b-a))
        unseen=set(range(2,n)); reps=[]
        while unseen:
            b=min(unseen); ob=orbit(n,b); unseen-=ob
            C=witness(n,{0,1,b})
            if C is not None: verify_cycle(n,{0,1,b},C)
            else: assert (n,b)==(21,5)
            reps.append(b)
            print('orbit',n,b,sorted(ob),'cycle',C)
    print('PASS: all eight complement matchings, and all connected triples at n=5,9,13,17,21')

if __name__=='__main__':main()
