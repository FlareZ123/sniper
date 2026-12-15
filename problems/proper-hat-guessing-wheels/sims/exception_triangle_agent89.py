"""Exact necessary-condition census for W7, total exception count 13."""
from itertools import combinations, combinations_with_replacement
N = 7
def bit(x, i): return (x >> (i % N)) & 1
def independent(x):
    return not any(bit(x, i) and bit(x, i+1) for i in range(N))
def run3(x):
    return any(bit(x,i) and bit(x,i+1) and bit(x,i+2) for i in range(N))
def adjacent(x): return x.bit_count() == 2 and not independent(x)
def following(x):
    return next(i for i in range(N) if bit(x,i-1) and bit(x,i-2) and not bit(x,i))
def avoid(p,q,j):
    return not bit(p,j) and (independent(p|q) or
        (adjacent(p|q) and following(p|q)==j and not(bit(p,j-2) and bit(q,j-2))))
def forbidden(p,q,r):
    for a,b,c in ((p,q,r),(q,p,r),(r,p,q)):
        if independent(a|b) and independent(a|c) and not run3(b|c):
            return True
        if adjacent(b|c):
            j=following(b|c)
            if avoid(b,a,j) and avoid(c,a,j): return True
        if independent(b|c):
            for j in range(N):
                if not bit(b|c,j) and avoid(b,a,j) and avoid(c,a,j): return True
    return False
D = [x for x in range(1<<N) if x.bit_count()==2]
count = 0
for rest in combinations_with_replacement(D,5):
    A = (1,2,4)+rest
    if any(sum(independent(a|b) for j,b in enumerate(A) if j!=i)>2
           for i,a in enumerate(A)): continue
    if any(forbidden(*t) for t in combinations(A,3)): continue
    count+=1
assert count==366, count
print("W7 13-incidence necessary-condition patterns:",count)
