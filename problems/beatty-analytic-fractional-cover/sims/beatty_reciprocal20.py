"""Exact finite certificate for reciprocal degree-20 classification.
Only integer arithmetic, no external dependencies. See companion proof.
"""
from itertools import product, combinations
from collections import defaultdict

N=5
Z=range(N)

def convolution(a,b):
    return tuple(sum(a[(i-j)%N]*b[j] for j in Z) for i in Z)

def cyclic_orbit(a):
    return {tuple(s*a[(i-j)%N] for i in Z) for s in (-1,1) for j in Z}

patterns=[a for a in product((-1,0,1), repeat=N) if len(set(a))>1]
canonical=sorted({min(cyclic_orbit(a)) for a in patterns})
balanced=[a for a in canonical if sum(a)==0]
assert len(patterns)==240 and len(canonical)==24 and len(balanced)==5

def ac(a):
    r=[sum(a[i]*a[(i+j)%N] for i in Z) for j in range(3)]
    u,v=r[0]-r[2],r[1]-r[2]
    return u,v,u*u-u*v-v*v

# A65's balanced table, checked by exact convolution and norms.
cs=[(1,0,0,0,0),(1,-1,0,0,-1),(0,-1,0,-1,0),
    (2,0,0,2,-1),(1,0,0,0,1),(1,0,0,1,0),(0,1,-1,1,0)]
for i,a in enumerate(balanced):
    for b in balanced[i:]:
        if ac(a)[2] == ac(b)[2]:
            assert any(convolution(c,a)==b for c in cs), (a,b)

# For V0 supported on A, trace graphA=3/2 yields 3 detB=2L-K+5 detA.
# Every possible T, after the canonical orientations, is balanced ternary
# convolution with exactly four nonzero coefficients and one zero.
cs4=[c for c in patterns if sum(c)==0 and c.count(0)==1]
assert len(cs4)==30
trace_pairs=[]
for a,b in product(canonical,balanced):
    u,v,D=ac(a);x,y,E=ac(b)
    L=x*(u-v)-y*v;K=y*u-x*v
    if 3*E == 2*L-K+5*D:
        good=[c for c in cs4 if convolution(c,a)==b]
        assert len(good)==1,(a,b,good)
        trace_pairs.append((a,b,good[0]))
print('canonical trace pairs:',len(trace_pairs))

# Exact 3-residue phase witnesses and omitted-support certificate.
allx=list(product(range(3),repeat=N))
balx=[x for x in allx if sum(x)%3==0]

def mask(x):return sum(1<<j for j,t in enumerate(x) if t%3!=0)

def masks(c,xs):return {mask(x+convolution(c,x)) for x in xs}

def select(k):return [sum(1<<j for j in J) for J in combinations(range(2*N),k)]

sels5=select(5);sels6=select(6)
full=(1<<(2*N))-1

def covered(m,ws):return any(w&m==m for w in ws)
for c in cs4:
    ws=masks(c,allx)
    assert all(covered(m,ws) for m in sels6),c
print('all 30 weight-four graph cases: each 6-set has margin 1/3')

# All balanced non-K5 cases; c[0] is the identity.
nonK5=[cs[i] for i in (0,1,3,6)]
for c in nonK5:
    ws=masks(c,balx)
    assert all(covered(m,ws) for m in sels5),c
    bad=[]
    for m in sels6:
        if covered(m,ws):continue
        o=full^m
        a=[i for i in Z if (o>>i)&1]
        b=[i for i in Z if (o>>(N+i))&1]
        # An omitted-support nonzero vector would have at least two
        # A and two B coordinates (sum-zero and invertible). Thus exactly
        # two in each, and must be x=t(e_i-e_j).
        if len(a)==2 and len(b)==2:
            x=tuple(int(i==a[0])-int(i==a[1]) for i in Z)
            y=convolution(c,x)
            assert any(y[i]!=0 for i in Z if i not in b),(c,m)
        bad.append(m)
    print('balanced c =',c,'bad six-sets excluded by support:',len(bad))
print('PASS')
