#!/usr/bin/env python3
"""Exact finite certificate for the oriented eternal/acyclic equality disproof."""
from itertools import combinations
from functools import lru_cache

N = 27
ALL = (1 << N) - 1

def add(a,b):
    return sum(((a//3**i%3+b//3**i%3)%3)*3**i for i in range(3))

def neg(a):
    return sum((-(a//3**i%3)%3)*3**i for i in range(3))

def mul(a,b):
    A=[a//3**i%3 for i in range(3)]
    B=[b//3**i%3 for i in range(3)]
    C=[0]*5
    for i in range(3):
        for j in range(3):
            C[i+j]+=A[i]*B[j]
    # t^3=t+1 and t^4=t^2+t
    for i in (4,3):
        C[i-3]+=C[i]
        C[i-2]+=C[i]
    return sum((C[i]%3)*3**i for i in range(3))

assert all((x**3-x-1)%3 != 0 for x in range(3))
R={mul(x,x) for x in range(1,N)}
assert len(R)==13 and not R&{neg(a) for a in R}
assert 1 in R
O=[sum(1<<j for j in range(N) if add(j,neg(i)) in R) for i in range(N)]
assert all(x.bit_count()==13 for x in O)
assert all((O[i]>>j&1)+(O[j]>>i&1)==1 for i in range(N) for j in range(i+1,N))

def bits(s):
    while s:
        b=s&-s
        yield b
        s-=b

@lru_cache(None)
def has_transitive(v,k):
    if k==0:return True
    if v.bit_count()<k:return False
    return any(has_transitive(v&O[b.bit_length()-1],k-1) for b in bits(v))

def game(removed,g):
    active=[i for i in range(N) if i not in removed]
    act=sum(1<<i for i in active)
    S=set()
    for C in combinations(active,g):
        s=sum(1<<i for i in C)
        d=s
        for i in C:d|=O[i]
        if d&act==act:S.add(s)
    counts=[len(S)]
    while S:
        bad=[]
        for s in S:
            c=s
            cov=s
            while c and cov&act!=act:
                b=c&-c
                c-=b
                i=b.bit_length()-1
                w=O[i]&~cov&act
                while w:
                    x=w&-w
                    w-=x
                    if ((s^b)|x) in S:cov|=x
            if cov&act!=act:bad.append(s)
        if not bad:break
        S.difference_update(bad)
        counts.append(len(S))
    print("removed",removed,"guards",g,"rounds",counts,"win",len(S),flush=True)
    return counts

def main():
    assert has_transitive(ALL,5) and not has_transitive(ALL,6)
    assert game((),5)==[48087,19656,0]
    assert game((0,),5)==[40313,18200,26,0]
    assert game((0,1),5)==[33480,16566,246,0]
    groups=[
        ([2],[27438,14796,759,0]),
        ([3,4,5,11,12,15,19,21,24],[27539,14817,655,0]),
        ([6,7,8,9,13,16,20,22,25],[27578,14851,640,0]),
        ([10,14,17],[27474,14829,704,1,0]),
        ([18,23,26],[27399,14673,704,0])
    ]
    assert sorted(z for zs,_ in groups for z in zs)==list(range(2,N))
    for zs,expected in groups:
        for z in zs:
            assert game((0,1,z),5)==expected
    assert game((),6)==[250029,235287,234234,231075,223704,203697,134550,14040,0]
    assert game((),7)==[841698,839241]
    print("PASS: strict inequality on K24 through K27; ST27 single-move number exactly 7.")

if __name__=="__main__":main()
