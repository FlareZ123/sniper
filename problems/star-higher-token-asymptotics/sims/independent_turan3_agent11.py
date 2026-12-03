from itertools import combinations
from math import comb, gcd

def construction(n):
    m = n // 3
    A, B, C = range(m), range(m, 2*m), range(2*m, 3*m)
    spinesA = [(a,b,2*m+(a+b)%m) for a,b in combinations(A,2)]
    spinesB = [s for s in combinations(B,3) if sum(s)%m == 0]
    spinesC = [s for s in combinations(C,3) if sum(s)%m == 0]
    T = {tuple(sorted(s+(b,))) for s in spinesA for b in B}
    T |= {tuple(sorted(s+(c,))) for s in spinesB for c in C}
    T |= {tuple(sorted(s+(a,))) for s in spinesC for a in A}
    H = {face for t in T for face in combinations(t,3)}
    return H,T

def check(n):
    H,T = construction(n)
    m = n//3
    s = (5*comb(m,2)-2*m+2*gcd(3,m))//3
    assert len(T) == m*s and len(H) == (3*m+1)*s
    for a in combinations(range(n),4):
        assert (a in T) == all(f in H for f in combinations(a,3)), a
    assert all(f in H for t in T for f in combinations(t,3))
    return comb(n,3)-len(H)+len(T)

if __name__ == '__main__':
    for n in range(3,51):
        check(n)
    print('Exact independence/domination closure for all 3 <= n <= 50: PASS')
