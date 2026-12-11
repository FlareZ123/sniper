"""Independent five-power-sum coefficient certificate, standard library only."""
from itertools import combinations
from functools import lru_cache
from math import factorial

n=18
low=set(combinations(range(7),2))-{(0,1),(0,2),(1,2),(3,4),(4,5),(5,6),(3,6)}
high=set(combinations(range(7,18),2))-{(7,8),(7,9),(10,11),(12,13),(14,15),(16,17)}
edges=low|high|{(0,7)}
adj=[0]*n
for i,j in edges:
    adj[i]|=1<<j;adj[j]|=1<<i
F=(1<<n)-1
opts=[[] for _ in range(n)]
def enum(s,allowed):
    while allowed:
        b=allowed&-allowed;allowed^=b;i=b.bit_length()-1
        m=s|b;opts[(m&-m).bit_length()-1].append(m)
        enum(m,allowed&~adj[i])
enum(0,F)
@lru_cache(None)
def stable_poly(B):
    if not B:return (1,)
    i=(B&-B).bit_length()-1
    p=[0]*(B.bit_count()+1)
    for C in opts[i]:
        if C&B==C:
            for k,c in enumerate(stable_poly(B^C)):p[k+1]+=c
    return tuple(p)
fact=[0]+[(-1)**(k-1)*factorial(k-1) for k in range(1,n+1)]
@lru_cache(None)
def linear(B):
    return sum(a*b for a,b in zip(stable_poly(B),fact))
def subsets(B,k):
    bits=[1<<i for i in range(n) if B>>i&1]
    return (sum(c) for c in combinations(bits,k))
def pcoef(part,B=F):
    if len(part)==1:return linear(B) if B.bit_count()==part[0] else 0
    return sum(linear(C)*pcoef(part[1:],B^C) for C in subsets(B,part[0]))
# Distinct block sizes in all five partitions, so each vertex partition counted once.
parts=[(18,),(16,2),(14,4),(12,6),(12,4,2)]
coeffs=[pcoef(tuple(sorted(p))) for p in parts]
print('degrees', sorted(d.bit_count() for d in adj),'edges',len(edges),flush=True)
print('power-sum coefficients',list(zip(parts,coeffs)),flush=True)
ans=sum(a*b for a,b in zip(coeffs,[-36,-32,-56,-72,-96]))
print('e_(12,4,2)=',ans,flush=True)
assert ans==-25319424
