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

# Staggered-root pooling. No contiguous-denomination assumption is used.
def can_pay(stock,k,W):
    assert k>=2 and len(stock)==k+1 and not stock[0]
    unit=1<<(k-2)
    assert W%unit==0
    d=W//unit
    A=stock[1]
    L=sum(stock[b]*(1<<(k-b)) for b in range(2,k+1))
    take=min(A,d//2)
    return (d-2*take)*unit<=L

# Exhaustively compare the exact early payment test with literal subset sums.
parity_cases=0
for h0 in product(range(3),repeat=4):
    h=[0,*h0]
    possible={0}
    for b,n in enumerate(h):
        possible={s+j*(1<<(4-b)) for s in possible for j in range(n+1)}
    for W in range(0,max(possible)+8,4):
        ok=can_pay(h,4,W)
        assert ok==(W in possible)
        if ok:
            tmp=h[:]
            pay(tmp,4,W)
        parity_cases+=1

def pool_constants(T,eta):
    ell=1
    while P**ell>eta/(16*(T+ell+1)): ell+=1
    H0=T+ell+1
    t=H0+16
    M=T+ell+t
    while eta*comb(M-T-ell-1,t-1)<16*H0*2**(H0+t)*(M*M+4*M+2):
        M*=2
    return ell,H0,t,M,max(1+M,H0+t)

def pack_pool(births,demands,T,eta):
    """births[n]=#rank-one roots, demands[(n,j)]=#source entries.
    Returns an exact bounded-rank output inventory, or None if the
    finite pooling certificate does not hold."""
    a=min(births); last=max(births); R=sum(births.values())
    assert a>=2 and last-a<=T and R>=1
    S=sum(n*P**(h-a)/2 for h,n in births.items())
    weights=Counter(); counts=Counter()
    for (n,j),c in demands.items():
        assert n>=a and j in (1,2) and c>=0
        weights[n]+=c*(1<<(n-j))
        counts[n]+=c
    assert all(c<=R*((n-a)**2+4*(n-a)+2) for n,c in counts.items())
    mass=sum(Fraction(W,3**n)/P**a for n,W in weights.items())
    if mass>(1-eta)*S:return None
    K=max([last,*weights])
    ell,H0,t,M,cap=pool_constants(T,eta)
    early=min(K,a+M)
    h=[0]; ans=defaultdict(Counter)
    reserve=None
    for k in range(1,early+1):
        h=expand(h);h[1]+=births.get(k,0)
        if k<a:continue
        if not can_pay(h,k,weights[k]):
            # Only the finite early birth window may fail.
            assert k<=last
            return None
        ans[k]=pay(h,k,weights[k])
        if k==a+T+ell and K>a+M:
            masses=[Fraction(c*(1<<(k-b)),3**k)/P**a for b,c in enumerate(h)]
            assert sum(masses)>=eta*S
            b0=max(range(1,len(h)),key=lambda b:masses[b])
            mu=P**(T+ell)/2**b0
            assert h[b0]>=16 and masses[b0]>=eta*S/H0
            Q0=min(h[b0]//2,int(eta*S/(8*mu)))
            assert Q0>=eta*R/(16*H0) and Q0*mu<=eta*S/8
            h[b0]-=Q0
            reserve=(b0,Q0)
    if K>a+M:
        assert reserve is not None
        b0,Q0=reserve; rank=b0+t
        for n in range(a+M+1,K+1):
            unit=1<<(n-rank)
            need,rem=divmod(weights[n],unit)
            assert rem==0 and need<=Q0*comb(n-a-T-ell-1,t-1)
            if need:ans[n][rank]+=need
    # Independent forest-stock audit (reserved and outside combined).
    h=[0]
    for k in range(1,K+1):
        h=expand(h);h[1]+=births.get(k,0)
        assert sum(c*(1<<(k-b)) for b,c in ans[k].items())==weights[k]
        for b,c in ans[k].items():
            assert 1<=b<=cap and c<=h[b]
            h[b]-=c
    return ans,cap

def pooled_lanes(C,T,eta):
    D,H,m,E,ms=data(C,False)
    cand=effective_candidates(D,H,m,E,ms)
    local=defaultdict(Counter); ans=defaultdict(Counter)
    for s in range(m):ans[s+1][1]+=1
    for g,e in E.items():
        if g<m:continue
        mg=ms[g]
        for s in range(mg):ans[g+s+2][2]+=1
        for i,j in e:
            if i+j>mg:local[g][g+i+j+2,2]+=1
    for w,c in cand.items():
        g,u=min(c)
        j=len(w)-1
        local[g][sum(w)+j,j]+=1
    # Greedy consecutive birth-span grouping is only one possible partition.
    groups=[]
    for g in sorted(local,key=lambda g:(g+ms.get(g,0)+1,g)):
        h=g+ms.get(g,0)+1
        if not groups or h-groups[-1][0]>T:groups.append((h,[]))
        groups[-1][1].append(g)
    cap=2
    for a,gs in groups:
        births=Counter(); demands=Counter()
        for g in gs:
            births[g+ms.get(g,0)+1]+=1
            demands.update(local[g])
        result=pack_pool(births,demands,T,eta)
        if result is None:return False
        out,c=result;cap=max(cap,c)
        for k,ranks in out.items():ans[k].update(ranks)
    W=profile(C);K=max(W);stock=[1]
    for k in range(1,K+2):
        stock=expand(stock)
        if k==K+1:ans[k][0]+=1
        assert sum(c*(1<<(k-b)) for b,c in ans[k].items())==(W[k] if k<=K else 1<<k)
        for b,c in ans[k].items():
            assert b<=cap and c<=stock[b]
            if k<=K:assert b>=1
            stock[b]-=c
    return True

assert not pooled_lanes(fixed,0,Fraction(1,4))
assert pooled_lanes(fixed,1,Fraction(1,4))
pool_checked=pool_ok=0
for _ in range(1200):
    C=["b",*rng.sample(large,rng.randrange(1,9))]
    if not sp(C):continue
    pool_checked+=1
    pool_ok+=pooled_lanes(C,3,Fraction(1,10))

# Exercise the analytic late-reserve construction, including staggered
# births, a nonzero early demand, and a far-tail target at the cutoff.
late_cases=0
for T in (0,1,3):
    eta=Fraction(1,4)
    ell,H0,t,M,cap=pool_constants(T,eta)
    a=2
    births=Counter({a:5});births[a+T]+=3
    K=a+M+5
    demands=Counter({(a,1):1,(a+M+1,2):17,(K,1):23})
    out=pack_pool(births,demands,T,eta)
    assert out is not None and max(out[0][K])>=t
    late_cases+=1

# Global effective-vector injection and exact two-slot construction.
def effective_vectors(C):
    D=[runs(w) for w in C if w.count("b")==1]
    X={i for i,j in D if j==0};Y={j for i,j in D if i==0}
    S={}
    for x in X:
        for y in Y:
            assert x+y not in S
            S[x+y]=(x,y)
    occupied={i+j for i,j in D if i in X and j in Y}
    seen={}
    for w in C:
        rs=runs(w)
        if not all(r in S for r in rs):continue
        xs=[S[r][0] for r in rs];ys=[S[r][1] for r in rs]
        g=tuple(xs[i]+ys[i+1] for i in range(len(rs)-1))
        assert g not in seen
        seen[g]=(w,ys[0],xs[-1])
        if len(g)>=2:assert any(t not in occupied for t in g)
        elif g[0] in occupied:assert ys[0]==xs[-1]==0
    return D,S,occupied,seen

def graph_code(C):
    D,S,occupied,seen=effective_vectors(C)
    H=[w for w in C if w.count("b")==2]
    if len(occupied)!=len(D) or sum(len(g)==2 for g in seen)!=len(H):return None
    items=[(w,set(g)-occupied) for g,(w,y,x) in seen.items() if len(g)==2]
    items.sort(key=lambda t:len(t[1]))
    assignment=defaultdict(list)
    def dfs(i):
        if i==len(items):return True
        w,gs=items[i]
        for g in sorted(gs):
            if len(assignment[g])>=2:continue
            assignment[g].append(w)
            if dfs(i+1):return True
            assignment[g].pop()
        return False
    if not dfs(0):return None
    out=["a"*g+"b" for g in occupied]
    for g,ws in assignment.items():
        u=sorted(w.count("a")-g for w in ws)
        root="a"*g+"b"
        if len(u)==1:out.append(root+"a"*u[0]+"b")
        elif len(u)==2:
            assert u[0]>=0 and u[1]>0
            out.extend([root+"b"+"a"*u[0],root+"a"*u[1]+"b"])
    assert sorted((len(w),w.count("b")) for w in C)==sorted((len(w),w.count("b")) for w in out)
    assert len(set(out))==len(out)==len(C)
    assert all(not y.startswith(x) for x in out for y in out if x!=y)
    return out

graph_example=["b","ab","baa","babaa","aaabaaba"]
assert sp(graph_example) and graph_code(graph_example) is not None
graph_checked=graph_ok=0
for _ in range(1600):
    C=["b",*rng.sample(large,rng.randrange(1,9))]
    if not sp(C):continue
    graph_checked+=1
    graph_ok+=graph_code(C) is not None
print(f"PASS: {parity_cases} exhaustive staggered payment tests; {pool_ok}/{pool_checked} certified literal pooled cases, {late_cases} analytic late-reserve constructions; {graph_ok}/{graph_checked} graph-prefix constructions (all effective-vector injections checked)")
