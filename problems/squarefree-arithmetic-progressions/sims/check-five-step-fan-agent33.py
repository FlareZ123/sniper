"""Reproduce the exact five-step fan example, using only Python integers."""
from itertools import combinations, product
from math import gcd

def squarefree(w):
    return all(w[i:i+h] != w[i+h:i+2*h]
               for h in range(1,len(w)//2+1)
               for i in range(len(w)-2*h+1))

words = [w for w in product(range(3), repeat=4) if squarefree(w)]
assert len(words) == 18
assert all(len(set(w)) == 3 for w in words)
p, b = 6000000042, 43096909795
assert p % 6 == 0 and b % 6 == 1 and gcd(p,b) == 1
steps = [p] + [b-i*p for i in range(4)]
assert all(gcd(s,t) == 1 for s,t in combinations(steps,2))
A, M = 0, 1
for s,r in zip(steps,[0,0,-p,-2*p,-3*p]):
    A += M*((r-A)*pow(M,-1,s) % s)
    M *= s
assert A == 4865553236734450689650116340680725087276561843506880
assert A % p == 0
assert all((A+i*p) % steps[i+1] == 0 and A+b-(A+i*p) == steps[i+1]
           for i in range(4))
minimum = min(abs(h*s-j*t) for s,t in product(steps,steps) if s!=t
              for h in range(1,1001) for j in (h*s//t,h*s//t+1))
assert minimum == 3090032
print("PASS: 18 square-free words; coprime steps; CRT witness; resonance",minimum)
