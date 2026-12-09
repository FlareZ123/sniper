"""Exact arithmetic certificates for WOWII 166 (Python 3 standard library)."""
from functools import lru_cache
from fractions import Fraction
from itertools import product
from math import isqrt


def radius_two():
    raw, final = {}, {}
    for L in range(3, 50):
        for t in range(isqrt(2*L*L)-L+1, (L+1)//2+1):
            B = L+t
            for e, f in [(0, 0), (1, 0), (0, 1)]:
                for a in range(max(2, 2*t+f-1), L+1):
                    for d in (range(a+1, L+1) if not f else (a,)):
                        for u in range(max(1, L+2*t+f-1-a), L+1):
                            for m in range(t+f, 1+a+u-B+1):
                                for mo in range(t-e, min(m-e-f, u)+1):
                                    if not e and not f and m != mo:
                                        continue
                                    for q in range(t-e, mo+1):
                                        D = d-u+mo+1
                                        K = min(q, (a+mo)//D) if D > 0 else q
                                        if 2*(t-e) > q+K or t-e > a:
                                            continue
                                        z = (L,B,e,f,a,d,u,m,mo,q,K)
                                        raw.setdefault(L, []).append(z)
                                        if u == L and d-u+q > 1 and a > u-mo:
                                            continue
                                        final.setdefault(L, []).append(z)
    assert {L:len(z) for L,z in raw.items()} == {4:2,6:1,7:10,9:2,12:3}
    assert [z for vals in final.values() for z in vals] == [
        (4,6,1,0,3,4,4,2,1,1,1),
        (7,10,1,0,5,6,7,3,2,2,2),
        (7,10,1,0,5,7,7,3,2,2,2),
        (7,10,1,0,6,7,6,3,2,2,2),
    ]
    for vals in final.values():
        for L,B,e,f,a,d,u,m,mo,q,K in vals:
            assert mo == q == m-1 and e == 1 and f == 0
            assert 2*d > B and B-(m-1) > L
    print("Radius two: 18 integer tuples, 4 after private-neighbor filter, 0 surviving.")


def tree_score(d,r,p,q):
    # Table indexed by (root belongs to M, subtree contains a member of M).
    @lru_cache(None)
    def sub(h,parentM):
        out = {}
        for k in range(d if h else 1):
            X = (k == d-1)
            for children in product(sub(h-1,X).items(),repeat=k) if k else [()]:
                am = any(z[0][0] for z in children)
                H = X or any(z[0][1] for z in children)
                s = sum(z[1] for z in children)+q*(not X and (parentM or am))-p*(k==0)
                key = X,H
                if key not in out or s > out[key]:
                    out[key] = s
        return out
    best = None
    for k in range(2,d+1):
        X = k == d
        for cs in product(sub(r-1,X).items(),repeat=k):
            if not (X or any(z[0][1] for z in cs)):
                continue
            s = sum(z[1] for z in cs)+q*(not X and any(z[0][0] for z in cs))
            if best is None or s > best:
                best = s
    return best


def trees():
    for d,fracs in [(3,[1,Fraction(5,4),Fraction(3,2),2,Fraction(17,8),
                         Fraction(9,4),Fraction(5,2),Fraction(41,16)]),
                    (4,[1,Fraction(7,6),Fraction(4,3)])]:
        for r,f in enumerate(map(Fraction,fracs),1):
            p,q = f.numerator,f.denominator
            assert tree_score(d,r,p,q) == 0
            assert p*p <= r*q*q
            print(f"d={d} r={r} exact maximum={f}")


if __name__ == "__main__":
    radius_two()
    trees()
