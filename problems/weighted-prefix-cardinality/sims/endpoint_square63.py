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

def effective_candidates(D,H,m,E,ms):
    X={i for i,j in D if j==0};Y={j for i,j in D if i==0}
    S={}
    for x in X:
        for y in Y:
            assert x+y not in S
            S[x+y]=(x,y)
    assert all(r in S for r in range(m))
    for g,e in E.items():
        mg=ms[g]
        if g in S: assert mg==0
        if mg:
            Xg={i for i,j in e if j==0};Yg={j for i,j in e if i==0}
            assert Xg&Y=={0} and Yg&X=={0}
            bound=min(m,mg)
            assert {x for x in Xg if x<bound}=={x for x in X if x<bound}
            assert {y for y in Yg if y<bound}=={y for y in Y if y<bound}
    out={}
    for i,j in D:
        if i+j<m: continue
        assert i+j>m
        c=set()
        if i in S and j in S:
            x,y=S[i];a,b=S[j];g=x+b
            assert g>=m and ms.get(g,0)==0
            c.add((g,y+a))
        if i not in S:c.add((i,j-ms.get(i,0)))
        if j not in S:c.add((j,i-ms.get(j,0)))
        out[i,j]=c
    for i,t,j in H:
        if t>=m:continue
        x,y=S[t];c=set()
        if i in S:
            a,b=S[i];g=a+y
            if g>=m:c.add((g,b+x+j))
        elif ms.get(i,0)<=y:c.add((i,x+y-ms.get(i,0)+j))
        if j in S:
            a,b=S[j];g=x+b
            if g>=m:c.add((g,i+y+a))
        elif ms.get(j,0)<=x:c.add((j,i+x-ms.get(j,0)+y))
        out[i,t,j]=c
    # Verify not merely the selected assignment but the entire candidate incidence.
    counts=Counter()
    for w,c in out.items():
        assert c
        for g,u in c:
            assert g>=m and u>=0 and sum(w)-g-ms.get(g,0)==u
            counts[g,u,len(w)-1]+=1
    assert all(n<=(2 if r==1 else 2*comb(u+2,2)) for (g,u,r),n in counts.items())
    return out

assert (34**2+7*34+24)*P**34<Fraction(1,648)
assert comb(60,18)>=2**37*(79**2+4*79+2)
assert all(comb(k-19,18)>=2**37*(k*k+4*k+2) for k in range(79,200))

def lanes(C,check_square=True,effective=False):
    D,H,m,E,ms=data(C,check_square)
    local=defaultdict(Counter)
    canonical=defaultdict(Counter)
    cand=effective_candidates(D,H,m,E,ms) if effective else None
    assigned=Counter()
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
        if effective:
            eligible=[(g,u) for g,u in cand[(i,j)] if u>=34]
            if not eligible: return None
            g,u=min(eligible)
        else:
            eligible=[g for g in {i,j} if g>=m and A-g-ms.get(g,0)>=L]
            if not eligible: return None
            g=min(eligible); u=A-g-ms.get(g,0)
        local[g][(u,0)]+=1
        assigned[g,u,1]+=1
    for i,t,j in H:
        if t>=m: continue
        A=i+t+j
        if effective:
            eligible=[(g,u) for g,u in cand[(i,t,j)] if u>=34]
            if not eligible: return None
            g,u=min(eligible)
        else:
            eligible=[g for g in {i,j} if g>=m and ms.get(g,0)==0 and A-g>=L]
            if not eligible: return None
            g=min(eligible); u=A-g
        local[g][(u+1,1)]+=1
        assigned[g,u,2]+=1
    if effective:
        assert all(n<= (2 if r==1 else 2*comb(u+2,2)) for (g,u,r),n in assigned.items())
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

def pack_local(target,effective=False):
    early,tag,cap=(78,19,37) if effective else (71,16,34)
    envelope=(lambda k:k*k+4*k+2) if effective else (lambda k:5*k+2)
    weights=Counter()
    counts=Counter()
    for (k,b),n in target.items():
        assert k>=1 and b in (0,1) and b<=k
        counts[k]+=n
        weights[k]+=n*(1<<(k-b))
    assert all(n<=envelope(k) for k,n in counts.items())
    mass=sum(Fraction(W,3**k) for k,W in weights.items())
    assert mass<=1-Fraction(1,648)
    K=max(weights,default=0)
    h=[1]
    out={}
    reserve=None
    for k in range(1,min(K,early)+1):
        h=expand(h)
        out[k]=pay(h,k,weights[k])
        if k==18 and K>early:
            reserve=next(b for b,n in enumerate(h) if n)
            h[reserve]-=1
            assert any(h)
    for k in range(early+1,K+1):
        r=reserve+tag
        unit=1<<(k-r)
        n,rem=divmod(weights[k],unit)
        assert rem==0 and n<=comb(k-19,tag-1)
        out[k]=Counter({r:n}) if n else Counter()
    for k,ranks in out.items():
        assert sum(n*(1<<(k-b)) for b,n in ranks.items())==weights[k]
        assert all(b<=early for b,n in ranks.items() if n)
    return out

def construct(C,check_square=True,effective=False):
    cap=79 if effective else 72
    info=lanes(C,check_square,effective)
    if info is None: return False
    local,ans,ms=info
    for g,targets in local.items():
        h=g+ms.get(g,0)+1
        for k,ranks in pack_local(targets,effective).items():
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
            assert 0<=b<=cap and b<=k and n<=stock[b]
            stock[b]-=n
            if k<=K and n: assert b>=1
    assert sum(sum(r.values()) for k,r in ans.items() if k<=K)<=2**cap*len(C)
    return True

# The local-marker shortcut fails on a genuine literal UD code.
obstruction=["b","baab","aabaab","abaa"]
assert sp(obstruction)
assert not sp(["b","aab","a"])
data(obstruction)

# The fixed-lane whole-demand obstruction, with actual rank-two replacement.
fixed=["b","aba","bba","aaaabab","baabaa"]
replacement=["b","aab","abb","aaaabb","aaaaabb"]
assert sp(fixed)
assert all(not y.startswith(x) for x in replacement for y in replacement if x!=y)
def profile(C):
    W=Counter()
    for w in C: W[len(w)]+=2**w.count("a")
    return W
assert profile(fixed)==profile(replacement)
D,H,m,E,ms=data(fixed)
assert m==1 and not any(ms.values())
gap1=1-Q*P**4;gap2=1-Q*P**2
assert Q<=gap1 and Q+P>gap1 and 1>gap2
front=["aaa","aab","aba","abb"]
selections=[set(s) for j in range(5) for s in combinations(front,j)
            if sum(2**w.count("a") for w in s)==6]
assert len(selections)==2 and all("aab" in s or {"aba","abb"}<=s for s in selections)
assert effective_candidates(D,H,m,E,ms)
# All subsets of up to four additional short words, plus seeded larger cases.
small=["".join(w) for k in range(2,5) for w in product("ab",repeat=k)
       if 1<=w.count("b")<=2]
checked=eligible=effective_ok=0
for n in range(5):
    for subset in combinations(small,n):
        C=["b",*subset]
        if not sp(C): continue
        checked+=1
        eligible+=construct(C)
        effective_ok+=construct(C,effective=True)
rng=Random(6320261215)
large=["".join(w) for k in range(2,9) for w in product("ab",repeat=k)
       if 1<=w.count("b")<=2]
for _ in range(2000):
    C=["b",*rng.sample(large,rng.randrange(1,9))]
    if not sp(C): continue
    checked+=1
    eligible+=construct(C)
    effective_ok+=construct(C,effective=True)

macro=["b","aabba","aabaabaaaa","aaabaaaba","aaaba"]
assert sp(macro)
assert any(x!=y and y.startswith(x) for x in macro for y in macro)
assert any(x!=y and y.endswith(x) for x in macro for y in macro)
def lift(C,M):
    return ["a"*s+"b" for s in range(M)]+[
        w.replace("a","a"*M) for w in C if w!="b"]
families=effective_families=0
for M in [27,28,40,80,120]:
    C=lift(macro,M)
    assert sp(C)
    assert construct(C,check_square=False)
    assert construct(C,check_square=False,effective=True)
    effective_families+=1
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
    if construct(C,check_square=False,effective=True): effective_families+=1
print(f"PASS: {checked} literal UD square/head/effective-axis cases, {eligible} literal-delay and {effective_ok} effective-delay constructions, {families}/{effective_families} lifted long-age constructions; fixed-lane no-go witness verified")
