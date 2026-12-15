from collections import Counter, defaultdict
from itertools import permutations
from math import factorial

def literal(n, k, sigma):
    out = Counter()
    for p in permutations(range(1, n + 1)):
        m = sum(2*i-sigma <= n and p[i-1] >= k and
                sum(x < p[i-1] for x in p[:2*i-sigma]) < k
                for i in range(1, n+1))
        out[m] += 1
    return out

def slots(n, k, sigma):
    states = {(tuple(range(1, k+1)), 0): 1}
    for j in range(k+1, n+1):
        nxt = defaultdict(int)
        for (births, w), mass in states.items():
            nxt[births, w] += (j-k)*mass
            for a, i in enumerate(births):
                b = births[:a]+(j,)+births[a+1:]
                nxt[b, w+(j > 2*i-sigma)] += mass
        states = nxt
    out = Counter()
    for (births, w), mass in states.items():
        a = sum(n >= 2*i-sigma for i in births)
        out[w] += (k-a)*mass
        out[w+1] += a*mass
    return +out

def main():
    checks = 0
    for n in range(1, 9):
        for k in range(1, n+1):
            for sigma in (0, 1):
                lhs, rhs = literal(n,k,sigma), slots(n,k,sigma)
                assert sum(lhs.values()) == factorial(n)
                assert sum(rhs.values())*factorial(k) == k*factorial(n)
                assert {m:k*v for m,v in lhs.items()} == {m:factorial(k)*v for m,v in rhs.items()}, (n,k,sigma,lhs,rhs)
                checks += 1
    print(f'PASS: {checks} exact literal-permutation vs rank-free slot distributions, both tie rules, n<=8')

if __name__ == '__main__':
    main()
