"""Exact local diagnostic for the analytic Fano-poset proof."""
from itertools import combinations
from math import comb

def cover(A):
    F = [z for z in range(64) if (z&15).bit_count() >= 3 and (z&48).bit_count() >= 1]
    M = []
    for y in range(64):
        above = [z for z in F if y&z == y]
        M.append({z for z in above if not any(w != z and w&z == w for w in above)})
    left, right = set(), set()
    for z in F:
        if A&z != A:
            continue
        X = {x for x in range(64) if A|x == z}
        Y = {y for y in range(64) if z in M[y]}
        assert len(X)==2**A.bit_count()
        assert len(Y)==(8 if (z&15).bit_count()==3 else 1)*(2 if (z&48).bit_count()==1 else 1)
        if ((A&15).bit_count(),(A&48).bit_count()) == (2,1) and z&48==48:
            right |= Y
        elif len(X)<=len(Y):
            left |= X
        else:
            right |= Y
    assert len(left)+len(right)<=31
    for x in range(64):
        for y in range(64):
            if A|x in M[y]:
                assert x in left or y in right
    return len(left)+len(right)

def run():
    covers = [cover(A) for A in range(64)]
    print("64 exact local covers, maximum",max(covers))
    B = [{2*l+b for l in range(7) for b in range(2) if i in {l,(l+1)%7,(l+3)%7}} for i in range(7)]
    V = [{2*i,2*i+1} for i in range(7)]
    H = [b-v for b,v in zip(B,V)]
    for i in range(7):
        assert len(B[i])==6 and len(V[i])==2 and len(H[i])==4
    for e in range(14):
        assert sum(e in b for b in B)==3
    for i,j in combinations(range(7),2):
        s=B[i]&B[j]
        assert len(s)==2 and len(s&V[i]) in (0,2) and len(s&V[j]) in (0,2)
    for e in range(14):
        zs=[]
        for i in range(7):
            if e not in B[i]:continue
            z=next(set(h)|{v} for h in combinations(H[i],3) for v in V[i] if e in set(h)|{v})
            zs.append(frozenset(z-{e}))
        assert len(set(zs))==3 and all(len(z)==3 and e not in z for z in zs)
    assert 31*256+14==7950 and 504*16+14==8078
    assert (2**14+7-1)//2==8195 and 2**13-1+3==8194
    print("Fano incidence, 14 sharp witnesses and global scalar bounds PASS")
if __name__=="__main__":
    run()
