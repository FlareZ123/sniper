"""Exact integer diagnostics for the endpoint-square / delayed-overflow theorem.

No bounded search is used as a proof of the unbounded theorem. This verifies
the analytic constants, literal UD examples, and constructive inventories.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, product
from math import comb
from random import Random

P=Fraction(2,3)
Q=1-P
L=27
assert (2*L+12)*P**L < Fraction(1,648)
assert P**18 < Fraction(1,1296)
assert comb(53,15) >= 2**34*(5*72+2)
assert all(comb(k-19,15)>=2**34*(5*k+2) for k in range(72,200))

def sp(code):
    """Literal Sardinas-Patterson, including finite residual closure."""
    C=set(code)
    assert "" not in C
    if len(C)!=len(code): return False
    R={y[len(x):] for x in C for y in C if x!=y and y.startswith(x)}
    seen=set()
    while R:
        if "" in R: return False
        R-=seen
        if not R: return True
        seen|=R
        R={r[len(w):] for r in R for w in C if r.startswith(w)} | {
            w[len(r):] for r in R for w in C if w.startswith(r)}
    return True

def runs(w):
    return tuple(map(len,w.split("b")))

def first_missing(count):
    m=0
    while count[m]:
        assert count[m]==1
        m+=1
    return m

def data(C,check_square=True):
    D=[runs(w) for w in C if w.count("b")==1]
    H=[runs(w) for w in C if w.count("b")==2]
    assert (0,0) in D and len(D)+len(H)==len(C)
    m=first_missing(Counter(i+j for i,j in D))
    assert all(i+g+j>=m for i,g,j in H)
    E=defaultdict(list)
    for i,g,j in H: E[g].append((i,j))
    ms={g:first_missing(Counter(i+j for i,j in e)) for g,e in E.items()}
    for i,j in D:
        assert ms.get(i,0)<=j and ms.get(j,0)<=i
    if check_square:
        square=["a"*i+"b"+"a"*(j+k)+"b"+"a"*t
                for i,j in D for k,t in D]
        enlarged=square+[w for w in C if w.count("b")==2]
        assert len(set(enlarged))==len(enlarged)
        assert sp(enlarged)
        for i,j in D:
            for k,t in D: assert ms.get(j+k,0)<=i+t
    return D,H,m,E,ms

def lanes(C,check_square=True):
    D,H,m,E,ms=data(C,check_square)
    local=defaultdict(Counter)
    canonical=defaultdict(Counter)
    for s in range(m): canonical[s+1][1]+=1
    for g,e in E.items():
        if g<m: continue
        mg=ms[g]
        for s in range(mg): canonical[g+s+2][2]+=1
        for i,j in e:
            s=i+j
            if s>mg: local[g][(s-mg+1,1)]+=1
    for i,j in D:
        A=i+j
        if A<m: continue
        eligible=[g for g in {i,j} if g>=m and A-g-ms.get(g,0)>=L]
        if not eligible: return None
        g=min(eligible)
        local[g][(A-g-ms.get(g,0),0)]+=1
    for i,t,j in H:
        if t>=m: continue
        A=i+t+j
        eligible=[g for g in {i,j} if g>=m and ms.get(g,0)==0 and A-g>=L]
        if not eligible: return None
        g=min(eligible)
        local[g][(A-g+1,1)]+=1
    return local,canonical,ms

def expand(h):
    return [h[0]]+[h[j-1]+h[j] for j in range(1,len(h))]+[h[-1]]

def pay(h,k,W):
    out=Counter()
    for b in range(len(h)):
        w=1<<(k-b)
        x=min(h[b],W//w)
        h[b]-=x
        W-=x*w
        if x: out[b]+=x
    assert W==0
    return out

def pack_local(target):
    weights=Counter()
    counts=Counter()
    for (k,b),n in target.items():
        assert k>=1 and b in (0,1) and b<=k
        counts[k]+=n
        weights[k]+=n*(1<<(k-b))
    assert all(n<=5*k+2 for k,n in counts.items())
    mass=sum(Fraction(W,3**k) for k,W in weights.items())
    assert mass<=1-Fraction(1,648)
    K=max(weights,default=0)
    h=[1]
    out={}
    reserve=None
    for k in range(1,min(K,71)+1):
        h=expand(h)
        out[k]=pay(h,k,weights[k])
        if k==18 and K>=72:
            reserve=next(b for b,n in enumerate(h) if n)
            h[reserve]-=1
            assert any(h)
    for k in range(72,K+1):
        r=reserve+16
        unit=1<<(k-r)
        n,rem=divmod(weights[k],unit)
        assert rem==0 and n<=comb(k-19,15)
        out[k]=Counter({r:n}) if n else Counter()
    for k,ranks in out.items():
        assert sum(n*(1<<(k-b)) for b,n in ranks.items())==weights[k]
        assert all(b<=71 for b,n in ranks.items() if n)
    return out

def construct(C,check_square=True):
    info=lanes(C,check_square)
    if info is None: return False
    local,ans,ms=info
    for g,targets in local.items():
        h=g+ms.get(g,0)+1
        for k,ranks in pack_local(targets).items():
            for b,n in ranks.items(): ans[h+k][b+1]+=n
    W=Counter()
    for w in C: W[len(w)]+=1<<w.count("a")
    K=max(W)
    # Verify a concrete rank inventory witness independently of lane packing.
    # This proves literal prefix realizability of the recorded integer counts.
    stock=[1]
    for k in range(1,K+2):
        stock=expand(stock)
        ranks=ans[k]
        if k==K+1: ranks[0]+=1  # literal a^(K+1)
        assert sum(n*(1<<(k-b)) for b,n in ranks.items())==(W[k] if k<=K else 1<<k)
        for b,n in ranks.items():
            assert 0<=b<=72 and b<=k and n<=stock[b]
            stock[b]-=n
            if k<=K and n: assert b>=1
    assert sum(sum(r.values()) for k,r in ans.items() if k<=K)<=2**72*len(C)
    return True

# The local-marker shortcut fails on a genuine literal UD code.
obstruction=["b","baab","aabaab","abaa"]
assert sp(obstruction)
assert not sp(["b","aab","a"])
data(obstruction)

# All subsets of up to four additional short words, plus seeded larger cases.
small=["".join(w) for k in range(2,5) for w in product("ab",repeat=k)
       if 1<=w.count("b")<=2]
checked=eligible=0
for n in range(5):
    for subset in combinations(small,n):
        C=["b",*subset]
        if not sp(C): continue
        checked+=1
        eligible+=construct(C)
rng=Random(6320261215)
large=["".join(w) for k in range(2,9) for w in product("ab",repeat=k)
       if 1<=w.count("b")<=2]
for _ in range(2000):
    C=["b",*rng.sample(large,rng.randrange(1,9))]
    if not sp(C): continue
    checked+=1
    eligible+=construct(C)

macro=["b","aabba","aabaabaaaa","aaabaaaba","aaaba"]
assert sp(macro)
assert any(x!=y and y.startswith(x) for x in macro for y in macro)
assert any(x!=y and y.endswith(x) for x in macro for y in macro)
def lift(C,M):
    return ["a"*s+"b" for s in range(M)]+[
        w.replace("a","a"*M) for w in C if w!="b"]
families=0
for M in [27,28,40,80,120]:
    C=lift(macro,M)
    assert sp(C)
    assert construct(C,check_square=False)
    assert sp(C+["a"*(2*max(map(len,C))+1)])
    families+=1
# Further genuine mixed macro examples, with long relative ages.
macros=["".join(w) for k in range(4,10) for w in product("ab",repeat=k)
        if w[0]==w[-1]=="a" and 1<=w.count("b")<=2 and w.count("a")>=2]
for _ in range(120):
    C0=["b",*rng.sample(macros,rng.randrange(2,7))]
    if not sp(C0): continue
    C=lift(C0,27)
    assert sp(C)
    if construct(C,check_square=False): families+=1
print(f"PASS: {checked} small literal UD square/head cases, {eligible} eligible constructions, {families} lifted long-age constructions")
