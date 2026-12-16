from itertools import combinations, combinations_with_replacement
from math import gcd

def witness(m, weights):
    """Find a monochromatic simple closed 6-walk by residue/step DFS."""
    assert m >= 7 and m % 2 == 1
    n = len(weights)
    origin = (0,) * n
    g = gcd(m, *weights)
    for r0 in range(0, m, g):
        color = r0 % 2
        seen = {origin}
        steps = []
        def dfs(v, r):
            if len(steps) == 6:
                return v == origin
            for i, a in enumerate(weights):
                for d in (-1, 1):
                    rr = (r+d*a) % m
                    if rr % 2 != color:
                        continue
                    u = v[:i] + (v[i]+d,) + v[i+1:]
                    k = len(steps)+1
                    if k == 6:
                        if u != origin:
                            continue
                    elif u in seen:
                        continue
                    if sum(map(abs,u)) > 6-k:
                        continue
                    steps.append((i,d))
                    if k < 6:
                        seen.add(u)
                    if dfs(u,rr):
                        return True
                    if k < 6:
                        seen.remove(u)
                    steps.pop()
            return False
        if dfs(origin,r0):
            return r0,tuple(steps)
    return None

def triangle(weights):
    return any(2*max(a)<sum(a) for a in combinations(weights,3))

def main():
    tests=0
    for m in (7,9,11,13,15,17):
        for n in (2,3,4):
            for a in combinations_with_replacement(range(1,(m+1)//2,2),n):
                w=witness(m,a)
                assert (w is not None)==triangle(a),(m,a,w)
                tests+=1
    print('criterion exhaustive small tests:',tests)
    a=[1,3]
    for n in range(1,9):
        if n>len(a):
            a.append(a[-1]+a[-2]+1)
        b=tuple(a[:n]);m=max(7,2*max(b)+1)
        assert witness(m,b) is None,(n,m,b)
        print('counterexample',n,m,b,flush=True)
if __name__=='__main__':main()
