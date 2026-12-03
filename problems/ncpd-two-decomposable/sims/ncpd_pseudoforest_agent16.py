#!/usr/bin/env python3
"""Constructive pseudoforest criterion, including all 3-decomposable downsets."""
from ncpd_2decomp_construct_agent16 import (mobius,minzeros,empty,sub,add,lift,
    parity,pair_move,singleton,replay,all_downsets,subfaces)
from itertools import combinations
from random import Random

def matching(M,I):
    E=[(i,j) for i,j in combinations(range(len(M)),2) if M[i]|M[j] in I]
    owner={}
    def augment(e,seen):
        for i in e:
            if i in seen:continue
            seen.add(i)
            if i not in owner or augment(owner[i],seen):
                owner[i]=e;return True
        return False
    for e in E:
        if not augment(e,set()):return None
    assert len(owner)==len(E)
    return {i:e[1] if e[0]==i else e[0] for i,e in owner.items()}

def check(I,mu):
    Z=[x for x,v in mu.items() if not v]
    return all(matching(minzeros(Z,x),I) is not None for x in I)

def solve(I):
    I=frozenset(I)
    if not I:return empty
    mu=mobius(I);Z=[x for x,v in mu.items() if not v];M=minzeros(Z,0)
    m=matching(M,I);assert m is not None
    stars={}
    def star(z):
        if z not in I:return empty
        if z not in stars:
            L=frozenset(y^z for y in I if y&z==z)
            assert len(L)<len(I)
            stars[z]=lift(solve(L),z)
        return stars[z]
    P=[sub(star(z),star(z|M[m[i]])) if i in m else star(z) for i,z in enumerate(M)]
    P.extend(star(a|b|c) for a,b,c in combinations(M,3) if a|b|c in I)
    R=frozenset(x for x in I if not any(z&x==z for z in M));U=I-R
    assert all(not parity(A.val) for A in P)
    assert all(sum(x in A.val for A in P)==1 for x in U)
    A=empty
    if mu[0]:
        for B in P:
            for x in sorted(B.val&R):B=sub(B,singleton(x))
            A=add(A,B)
        for x in sorted(R):A=add(A,singleton(x))
    else:
        E=sorted(x for x in R if x.bit_count()%2==0)
        O=sorted(R-set(E))
        assert sum(parity(B.val&R) for B in P)==parity(R)
        while P:
            a=parity(A.val&R)
            j=next(j for j,B in enumerate(P) if -len(O)<=a+parity(B.val&R)<=len(E))
            B=P.pop(j);b=parity(B.val&R)
            T=set((E if a>=0 else O)[:abs(a)])
            Q=set([x for x in (E if b>=0 else O) if x not in T][:abs(b)])
            assert len(Q)==abs(b)
            A=add(pair_move(A,R,T),pair_move(B,R,Q))
        A=pair_move(A,R,R)
    assert A.val==I
    return A

def main():
    N=ok=three_not_two=large=nodes=0
    for n in range(6):
        for I in all_downsets(n):
            N+=1;mu=mobius(I);Z=[x for x,v in mu.items() if not v]
            k=max((len(minzeros(Z,x)) for x in I),default=0)
            yes=check(I,mu)
            if k<=3:assert yes
            if yes:
                ok+=1;three_not_two+=(k==3);large+=(k>3)
                nodes+=replay(solve(I),I,mu)
        print(n,N,ok,three_not_two,large,nodes,flush=True)
    rng=Random(161604);accepted=0
    for n in range(6,11):
        for _ in range(200):
            I=frozenset().union(*(subfaces(rng.randrange(1<<n)) for _ in range(rng.randrange(1,20))))
            mu=mobius(I)
            if check(I,mu):accepted+=1;nodes+=replay(solve(I),I,mu)
    for m in range(2,31):
        I=frozenset().union(*(subfaces(3<<(2*i)) for i in range(m)))
        mu=mobius(I);Z=[x for x,v in mu.items() if not v]
        assert len(minzeros(Z,0))==2*m and check(I,mu)
        nodes+=replay(solve(I),I,mu)
    print('exhaustive',N,ok,'3-not-2',three_not_two,'beyond-3',large,'random',accepted,'disjoint-edge families',29,'DAG nodes',nodes)
if __name__=='__main__':main()
