#!/usr/bin/env python3
"""Finite diagnostics for the analytic rank n+1 equality classification."""
from itertools import combinations
from math import comb
from fractions import Fraction


def star(n,z):
    return {z} | {z ^ (1<<i) for i in range(n)}


def ball2(n,z):
    return star(n,z) | {z ^ (1<<i) ^ (1<<j) for i,j in combinations(range(n),2)}


def layers(n,z):
    for t in (2,3):
        for p in combinations(range(n),t):
            yield frozenset(ball2(n,z) | star(n,z ^ sum(1<<i for i in p)))


def d1(n): return n+1


def d_next(n): return (n*n+3*n-2)//2


def deletebit(v,i): return (v & ((1<<i)-1)) | ((v>>(i+1))<<i)


def rank(mat,n):
    a=[[Fraction(x) for x in row] for row in mat]
    r=0
    for j in range(n):
        p=next((i for i in range(r,len(a)) if a[i][j]),None)
        if p is None: continue
        a[r],a[p]=a[p],a[r]
        for i in range(r+1,len(a)):
            if a[i][j]:
                f=a[i][j]/a[r][j]
                for k in range(j,n): a[i][k]-=f*a[r][k]
        r+=1
        if r==len(a): break
    return r


def shortened_dim(n,S,weights):
    E=sorted(v for v in S if v.bit_count()%2==0)
    O=[v for v in range(1<<n) if v not in S and v.bit_count()%2]
    mat=[]
    for v in O:
        row=[]
        for u in E:
            d=u^v
            if not d or d&(d-1): row.append(0);continue
            j=d.bit_length()-1
            row.append((-1)**((u&(d-1)).bit_count())*weights[j])
        mat.append(row)
    return len(E)-rank(mat,len(E))


def min3_q5():
    n=5
    out=set()
    for z in range(1<<n):
        for J in combinations(range(n),3):
            out.add(frozenset().union(*(star(n,z^(1<<i)) for i in J)))
        for J in combinations(range(n),2):
            out.add(frozenset(star(n,z).union(*(star(n,z^(1<<i)) for i in J))))
    return out


def main():
    q5=set().union(*(set(layers(5,z)) for z in range(32)))
    assert len(q5)==640
    all5=frozenset(range(32))
    assert {all5-s for s in min3_q5()}==q5
    print('Q5 exact complementary support set: 640/640 PASS')
    shapes=splits=ranks=0
    for n in range(5,10):
        # Distinct translations and shape choices, not a census of all subsets.
        allshapes=set()
        for z in range(1<<n):
            for S in layers(n,z):
                assert len(S)==d_next(n)
                allshapes.add(S);shapes+=1
        assert len(allshapes)==(1<<n)*comb(n+1,3)
        if n>5:
            smaller_ball={frozenset(ball2(n-1,z)) for z in range(1<<(n-1))}
            smaller_next=set().union(*(set(layers(n-1,z)) for z in range(1<<(n-1))))
            for S in layers(n,0):
                for i in range(n):
                    X={deletebit(v,i) for v in S if v&(1<<i)==0}
                    Y={deletebit(v,i) for v in S if v&(1<<i)}
                    U=frozenset(X|Y);D=X&Y
                    assert (U in smaller_ball and len(D)==2*(n-1)) or (U in smaller_next and len(D)==n+1)
                    splits+=1
        for S in (frozenset(ball2(n,0)|star(n,3)),frozenset(ball2(n,0)|star(n,7))):
            for a in ([1]*n,list(range(1,n+1)),[(-1)**i*(i+2) for i in range(n)]):
                assert shortened_dim(n,S,a)==n+1
                ranks+=1
    print(f'{shapes} constructed supports; {splits} coordinate splits; {ranks} exact rational shortened-rank tests PASS')
    for m in range(5,101):
        r=m+2
        for k in range((r+1)//2,m):
            assert k*(r-k)>2*m
    print('split-gap arithmetic through m=100 PASS')


if __name__=='__main__': main()
