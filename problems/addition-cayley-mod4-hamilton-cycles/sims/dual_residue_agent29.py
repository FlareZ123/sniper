#!/usr/bin/env python3
"""Independent primal 2-factor check for the closed residue formulas.

No compressed-graph computation is used in primal_cycle_count.  The finite
replay is a diagnostic; the all-orders result follows from the proof.
"""
from itertools import permutations
from math import gcd


def primal_cycle_count(n, r, s):
    assert n % 4 == 1 and r % 2 == s % 2 == 1
    d = r + s
    assert d <= (n - 1) // 2 and gcd(n, gcd(r, s)) == 1
    c = s * pow(2, -1, n) % n

    def face(x):
        u = (x - c) % n
        return min(u, n-u)

    adj = [[] for _ in range(n)]
    for tag, a in enumerate((0, r, d)):
        for u in range(n):
            v = (a-u) % n
            if u >= v:
                continue
            if tag == 0:
                x, y = u, v
            elif tag == 1:
                x, y = -u, -v
            else:
                x, y = u-r, v-r
            if (face(x) ^ face(y)) & 1:
                adj[u].append(v)
                adj[v].append(u)
    assert all(len(a) == 2 for a in adj), (n,r,s)
    seen = set()
    count = 0
    for x in range(n):
        if x in seen:
            continue
        count += 1
        queue = [x]
        seen.add(x)
        for u in queue:
            for v in adj[u]:
                if v not in seen:
                    seen.add(v)
                    queue.append(v)
    return count


def normalized_ratios(n, r, s):
    return sorted({(z-x)*pow((y-x)%n,-1,n)%n
                   for x,y,z in permutations((0,r,r+s))
                   if gcd(y-x,n) == 1})


def replay():
    tests = [0,0]
    for n in range(5,402,4):
        m=(n-1)//2
        for r in range(1,m,2):
            for s in range(r,m-r+1,2):
                d=r+s
                if (n-1)%d == 0:
                    got=primal_cycle_count(n,r,s)
                    assert got==gcd(r+1,s+1)//2, (n,r,s,got)
                    tests[0]+=1
                if (n+1)%d == 0:
                    got=primal_cycle_count(n,r,s)
                    assert got==1+gcd(r-1,s-1)//2, (n,r,s,got)
                    tests[1]+=1
    # A family with exactly one unit pair difference and all affine
    # normalizations odd.  Check arithmetic for growing r, plus primal
    # cycles at modest sizes (not needed for the unbounded proof).
    for r in range(3,104,2):
        s=r+2; d=r+s
        q=(-pow(d,-1,r*s))%(r*s)
        if q%2:q+=r*s
        n=q*d+1
        assert n%4==1 and n%r==n%s==0 and gcd(n,d)==1
        assert normalized_ratios(n,r,s)==[q*r+1,q*s+1]
        if n<200000:
            assert primal_cycle_count(n,r,s)==1
    print('PASS: independent primal checks for',tests,'residue cases; 51 arithmetic family members')

if __name__ == '__main__':
    replay()
