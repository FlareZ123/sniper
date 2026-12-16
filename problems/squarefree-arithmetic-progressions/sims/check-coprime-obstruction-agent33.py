from collections import Counter
from itertools import combinations, permutations
from math import gcd, prod

E = [(0,9),(2,5),(4,7),(4,13),(5,0),(6,9),(7,2),(8,11),
     (9,4),(9,12),(10,1),(10,13),(11,0),(11,6),(12,3),
     (12,7),(13,2),(14,5),(14,9),(15,4),(15,10)]

def words(n):
    a = [()]
    for _ in range(n):
        nxt = []
        for w in a:
            for c in range(3):
                v = w + (c,)
                if all(v[-2*k:-k] != v[-k:] for k in range(1,len(v)//2+1)):
                    nxt.append(v)
        a = nxt
    return a

def main():
    a = words(16)
    b = [w for w in a if w[:2] == (0,1)]
    assert len(a)==798 and len(b)==133
    hist=Counter(sum(u[i]==v[j] for i,j in E) for u in b for v in a)
    assert hist[0]==0
    assert sum(hist.values())==106134
    print("histogram", sorted(hist.items()))
    p=16784521510954463539864607484799964893261
    q=33857169968393318707754702927299514803771
    b=1008428661535553195815290155826174259109578
    ds=[p,q]+[b+j*q-i*p for i,j in E]
    assert len(set(ds))==23
    assert all(gcd(s,t)==1 for s,t in combinations(ds,2))
    assert {j-i for i,j in E}=={-11,-9,-5,3,9}
    for l in [2,3,5]:
        assert set(range(l))-{(j-i)%l for i,j in E}
    mn=min(min((h*s)%t,(-h*s)%t) for s,t in permutations(ds,2) for h in range(1,1001))
    assert mn==624086227525378379850073352721587612
    residues=[0,-b]+[-i*p for i,j in E]
    m=prod(ds)
    A=sum(r*(m//d)*pow(m//d,-1,d) for r,d in zip(residues,ds))%m
    assert A%p==0 and (A+b)%q==0
    for (i,j),d in zip(E,ds[2:]):
        assert (A+i*p)%d==0 and (A+b+j*q)%d==0
        assert (A+b+j*q)-(A+i*p)==d
    print("pairwise coprime; minimum pairwise resonance residual:",mn)
    print("CRT checked; A digits",len(str(A)))

if __name__=="__main__":
    main()
