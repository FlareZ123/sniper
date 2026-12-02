"""Exact diagnostic for Agent 9's monotone-chain tree theorem."""
from fractions import Fraction
from itertools import combinations

def det(a):
    a = [r[:] for r in a]
    ans = 1
    n = len(a)
    for k in range(n):
        pivot = next((i for i in range(k,n) if a[i][k]), None)
        if pivot is None:
            return 0
        if pivot != k:
            a[k], a[pivot] = a[pivot], a[k]
            ans = -ans
        z = a[k][k]
        ans *= z
        for i in range(k+1,n):
            if a[i][k]:
                q = Fraction(a[i][k], z)
                for j in range(k+1,n):
                    a[i][j] -= q*a[k][j]
                a[i][k] = 0
    return ans

def count(p, forbidden):
    root = (1 << p)-1
    a = [[0]*root for _ in range(root)]
    for x in range(root):
        for b in (0,1):
            if x in forbidden and b == 0:
                continue
            y = ((x << 1)|b) & root
            a[x][x] += 1
            if y < root:
                a[x][y] -= 1
    return det(a)

def check(p):
    S = [((1 << j)-1) << (p-j) for j in range(1,p)]
    full = 2**((1 << p)-p-1)
    for k in range(p):
        for s in combinations(S,k):
            assert count(p,set(s)) == full//(1 << k), (p,s)
    print(p,len(S),full//(1 << (p-1)),flush=True)

if __name__ == "__main__":
    for p in range(1,7):
        check(p)
