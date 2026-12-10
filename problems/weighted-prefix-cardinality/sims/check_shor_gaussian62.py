"""Exact arithmetic and UD certificates for Agent62's Gaussian smoothing result.
No floating point arithmetic is used. Gaussian inequalities in the manuscript
are analytic; this checks the finite stock and rational constant calculations.
"""
from collections import Counter
from fractions import Fraction as Q
from math import comb

PAIRS = ((0,0),(0,1),(0,7),(0,13),(0,14),
         (3,0),(3,2),(3,4),(3,6),
         (8,0),(8,2),(8,4),(8,6),(11,0),(11,1),(11,2))
S = tuple('a'*i+'b'+'a'*j for i,j in PAIRS)
M = Counter(map(len,S))

def sp(C):
    """Return Sardinas-Patterson nonempty residual sets, or reject ambiguity."""
    R = {y[len(x):] for x in C for y in C if x!=y and y.startswith(x)}
    seen=set(); sizes=[]
    while R:
        assert '' not in R, 'non-UD'
        sizes.append(len(R)); seen |= R
        R={u[len(v):] for r in R for w in C for u,v in ((r,w),(w,r))
           if u.startswith(v)}-seen
    return sizes

def mod_graph(N):
    """No nontrivial return to zero in difference graph for {a^N} + S."""
    G=[set() for _ in range(N)]
    for i,j in PAIRS:
        for k,l in PAIRS:
            if (i,j)!=(k,l): G[(k-i)%N].add((j-l)%N)
    reach=set(G[0]); todo=list(reach)
    while todo:
        u=todo.pop()
        for v in G[u]-reach:reach.add(v);todo.append(v)
    return sorted(reach)

def C(n,r):return comb(n,r) if 0<=r<=n else 0

def stock(k,N=None):
    return [C(k,r)-sum(m*C(k-j,r-1) for j,m in M.items() if j<=k)
            -(C(k-N,r) if N is not None and N<=k else 0)
            for r in range(k+1)]

assert len(S)==len(set(S))==16
assert max(map(len,S))==15
for N in range(26,31):
    assert 0 not in mod_graph(N)
    print('UD modular graph',N,mod_graph(N),'SP layer sizes',sp(S+('a'*N,)))
# The proof for every N>=26 uses the disjoint signed difference sets.
assert sp(S)
for k in range(1,15):assert min(stock(k))>=0
z=stock(15)
assert z==[1,-1,20,117,361,740,1079,1155,919,541,230,67,12,1,0,0]
assert min(stock(16))>=0
assert min(stock(26,26))>=0
print('length multiplicities',sorted(M.items()))
print('stock at 15',z)
print('stock at 16',stock(16))
print('stock at 26 with marker',stock(26,26))
assert z[0]==1 and Q(z[1],15)==-Q(1,15)
assert all(Q(z[r],comb(15,r))>=Q(19,250) for r in range(2,11))
assert all(Q(z[r],comb(15,r))>=Q(1,105) for r in range(2,14))
assert 15*14**196*100**15 < 49**15*15**196
assert 25*comb(15,11)*3**10 < 2*8**10
assert Q(19,250)*(1-Q(49,100)-Q(2,25))-Q(49,1500)==Q(1,75000)
assert Q(196,15)-Q(28,13)>Q(21,2)
assert 8**21 > 120**2*5**21
p=Q(99,100);q=1-p;W=sum(m*q*p**(j-1) for j,m in M.items())
assert W>1-p**15
print('discrete early demand excess (exact)',W-(1-p**15))
print('PASS: all exact coefficient/constant bounds')
