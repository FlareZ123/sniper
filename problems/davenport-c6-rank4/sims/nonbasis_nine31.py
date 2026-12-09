#!/usr/bin/env python3
"""Exact orbit and symmetry coverage for nonbasis nine-position obstruction."""
from itertools import combinations, permutations, product
from math import prod
CASES = [[[1,2,3,4,5],1,[1576,1300,3202,78],[[9],[8],[11],[6]]],[[1,2,3,4,8],2,[1928,2168,2884,1204,3362,722],[[9,10],[5,6],[9,11],[5,7],[10,11],[6,7]]],[[1,2,3,4,9],1,[1608,2692,786,46],[[10],[11],[8],[5]]],[[1,2,4,5,6],1,[232,3108,2626],[[3],[10],[9]]],[[1,2,4,5,8],1,[232,3108,2626],[[3],[10],[9]]],[[1,2,4,5,10],1,[1576,1300,3202,78],[[9],[8],[11],[6]]],[[1,2,4,7,8],1,[3592,708,1186],[[3],[6],[5]]],[[1,2,4,7,9],1,[3592,708,1186],[[3],[6],[5]]]]
words=[sum(1<<g for g in range(12) if ((g+4)&w).bit_count()%2)
       for w in range(16)]
def bits(e):return [j for j in range(12) if e>>j&1]
def good(E):
    return len(E)==3 and (len({j//4 for j in E})==1 or
        (len({j//4 for j in E})==3 and ((E[0]^E[1]^E[2])&3)==0))
perms=[]
for rp in [(0,1,2),(0,2,1)]:
    for pp in permutations(range(1,4)):
        lp=(0,)+pp
        for b in range(4):
            tr=(0,b,b)
            perms.append(tuple(4*rp[r]+(lp[i]^tr[r])
                               for r in range(3) for i in range(4)))
covered=set()
for m,d,oo,ss in CASES:
    acc=set(range(1,12))-set(m)
    assert len(m)==5 and sum(j<4 for j in m)>=2
    assert any({4+i,8+i}<=acc for i in range(4))
    assert len(oo)==len(ss)
    for e,s in zip(oo,ss):
        assert not e&1 and e.bit_count()==3+d
        mins=[]
        for w in words:
            diff=w.bit_count()+2*d*(w&1!=0)-2*(w&e).bit_count()
            assert diff>=0
            if diff==0:
                assert not w&1
                mins.append(e^w)
        assert sorted(mins)==sorted(oo)
        assert len(set(s))==d and set(s)<=acc&set(bits(e))
        assert good([j for j in bits(e) if j not in s])
    for b,c in product(range(1,5),repeat=2):
        if (b+c)%5!=1:continue
        assert sum(prod(1 if j<4 else b if j<8 else c for j in s)
                   for s in ss)%5!=1
    orbit={tuple(sorted(p[j] for j in m)) for p in perms}
    assert not covered&orbit
    covered|=orbit
    print(m,"orbit size",len(orbit))
assert covered=={m for m in combinations(range(1,12),5)
                 if sum(j<4 for j in m)>=2}
assert len(covered)==196
print("PASS: 196 five-missing masks with >=2 in the target row, 8 reps")
