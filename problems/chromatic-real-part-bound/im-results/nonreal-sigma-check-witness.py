"""Exact standard-library certificate for the eight-vertex witness."""
from fractions import Fraction as F
from functools import lru_cache

edges = [(3,7),(2,5),(0,4),(1,5),(2,6),(0,1),(4,7),(0,7),(3,5),(1,3)]
adj = [0]*8
for u,v in edges:
    adj[u] |= 1<<v
    adj[v] |= 1<<u

@lru_cache(None)
def clique(mask):
    if not mask:
        return True
    bit = mask & -mask
    v = bit.bit_length()-1
    rem = mask ^ bit
    return (adj[v] & rem) == rem and clique(rem)

@lru_cache(None)
def partitions(mask):
    if mask == 0:
        return (1,)+(0,)*8
    out = [0]*9
    bit = mask & -mask
    sub = mask
    while sub:
        if sub & bit and clique(sub):
            child = partitions(mask ^ sub)
            for k in range(1,9):
                out[k] += child[k-1]
        sub = (sub-1) & mask
    return tuple(out)

assert partitions(255) == (0,0,0,1,10,31,30,10,1)
f = list(map(F,[-1,10,-31,30,-10,1]))

def trim(p):
    while p and not p[-1]:
        p.pop()
    return p

def rem(a,b):
    a = a[:]
    while a and len(a) >= len(b):
        q = a[-1]/b[-1]
        k = len(a)-len(b)
        for j,c in enumerate(b):
            a[k+j] -= q*c
        trim(a)
    return a

def sign(x):
    return (x>0)-(x<0)

def variations(s):
    s = [x for x in s if x]
    return sum(a!=b for a,b in zip(s,s[1:]))

sturm = [f,[i*f[i] for i in range(1,len(f))]]
while True:
    r = [-c for c in rem(sturm[-2],sturm[-1])]
    if not r:
        break
    sturm.append(r)
assert len(sturm[-1]) == 1
plus = [sign(p[-1]) for p in sturm]
minus = [sign(p[-1])*(-1)**(len(p)-1) for p in sturm]
assert variations(minus)-variations(plus) == 3

def evalp(p,x):
    y = F(0)
    for c in reversed(p):
        y = y*x+c
    return y

intervals = [(5531937,5531938),(2798874,2798875),(1207329,1207330)]
lo = [F(a,10**6) for a,b in intervals]
hi = [F(b,10**6) for a,b in intervals]
assert all(evalp(f,a)*evalp(f,b)<0 for a,b in zip(lo,hi))
assert hi[2]<lo[1] and hi[1]<lo[0]
a_lo = (10-sum(hi))/2
a_hi = (10-sum(lo))/2
mod2_upper = 1/(lo[0]*lo[1]*lo[2])
assert 0 < a_lo < a_hi < min(lo)
assert mod2_upper < (a_lo+F(4,10000))**2
assert 577*F(4,10000) < a_lo
print('PASS: partition coefficients, three real roots, positive pair real part, and 578-copy bound')
print('sigma coefficients ascending:',partitions(255))
print('Sturm signs at -/+ infinity:',minus,plus)
print('pair real part strictly between:',a_lo,a_hi)
