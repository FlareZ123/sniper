"""Exact finite diagnostic for the uncontracted medico-face criterion.
All normalized rooted isometric families on <=4 coordinates are enumerated.
Membership, comparable geodesic steps, majority, and face checks are literal.
The analytic proof, not this finite diagnostic, establishes arbitrary dimension.
"""
from itertools import combinations

def rooted_isometric(f, n):
    return (0 in f and all(x & y in f for x in f for y in f)
            and all(any(x ^ (1 << i) in f for i in range(n)
                        if (x ^ y) >> i & 1)
                    for x in f for y in f if x != y and x & y == y))

def roots_and_faces(f,n):
    roots = {r for r in f if all((r & x) | (r & y) | (x & y) in f
                                for x in f for y in f)}
    bad = set()
    for bits in combinations(range(n),3):
        mask = sum(1 << i for i in bits)
        for p in range(1 << n):
            if p & mask: continue
            corners = [p | sum((b >> j & 1) << i
                               for j,i in enumerate(bits)) for b in range(8)]
            missing = [x for x in corners if x not in f]
            if len(missing) == 1:
                bad.update(r for r in f if ((r ^ missing[0]) & mask).bit_count() <= 1)
    return roots, f-bad

def main():
    for n in range(1,5):
        count=0
        for m in range(1,1 << (1 << n),2):
            f={i for i in range(1 << n) if m >> i & 1}
            if not rooted_isometric(f,n): continue
            count += 1
            r,s=roots_and_faces(f,n)
            assert r==s,(n,f,r,s)
        print("PASS",n,count)
if __name__=="__main__": main()
