from fractions import Fraction as Q
from itertools import combinations
from random import Random
from math import prod, factorial, comb
from collections import defaultdict
from functools import lru_cache

rng=Random(13981)
def W(F,s):
    C=sorted(set().union(*F)) if F else []
    total=Q(0)
    for k in range(min(len(C),len(F))+1):
        for T in combinations(C,k):
            t=set(T)
            if all(t&f for f in F) and all(any(t&f=={c} for f in F) for c in t):
                total+=Q(1,s**k)
    return total

for case in range(150):
    n=rng.randrange(1,6);s=rng.randrange(2,5);F=[set() for _ in range(n+1)];c=0
    for i,j in rng.sample(list(combinations(range(n+1),2)),n*(n+1)//2):
        k=rng.randrange(min(s-len(F[i]),s-len(F[j]))+1)
        for _ in range(k):
            F[i].add(c);F[j].add(c);c+=1
    for i in range(n+1):
        size=s if i<n else rng.randrange(len(F[i]),s+1)
        for _ in range(size-len(F[i])):
            F[i].add(c);c+=1
    old=W(F[:-1],s);new=W(F,s);a=Q(len(F[-1]),s)
    assert new>=old*(1-1/sum(a**j/Q(factorial(j)) for j in range(7)))
    if len(F[-1])==s:
        N=[i for i in range(n) if F[i]&F[-1]]
        if all(not(F[i]&F[k] and F[j]&F[k]) for i,j in combinations(N,2) for k in range(n) if k not in (i,j)):
            m=len(N);z=[Q(len(F[i]&F[-1]),s) for i in N]
            b=max(sum(z[i] for i in I)*prod(1-z[i] for i in I)
                  for k in range(m+1) for I in combinations(range(m),k))
            assert new>=old*(1-b)
            assert new>=old*(1-Q(m,m+1)**(m+1))
print('PASS rank2 extension and no-C4 bound: 150 literal families')

for case in range(120):
    s=rng.randrange(2,5);root=set(range(s));a=rng.randrange(s+1);X=set(range(a))
    F=[root];G=[root];c=s
    A=list(root-X);B=list(X)
    for L,eligible in [(F,A),(G,B)]:
        for _ in range(rng.randrange(1,4)):
            avail=list(set(eligible)|set().union(*L[1:])) if len(L)>1 else list(eligible)
            t=set(rng.sample(avail,rng.randrange(min(s,len(avail))+1)))
            while len(t)<s:
                t.add(c);c+=1
            L.append(t)
    assert W(F+G[1:],s)>=W(F,s)*W(G,s)
print('PASS general one-root gluing: 120 literal families')

# C5: convex-hull Bernstein certificate on the fractional matching polytope.
n=5
V=[]
for mask in range(1<<n):
    if any(mask>>i&1 and mask>>((i+1)%n)&1 for i in range(n)):continue
    e=[2*((mask>>i)&1) for i in range(n)]
    V.append(e+[2-e[(i-1)%n]-e[i] for i in range(n)])
V.append([1]*n+[0]*n)
m=len(V)
assert m==12
tiles=[(1<<i,(n+i,)) for i in range(n)]
tiles += [((1<<i)|(1<<((i+1)%n)),(i,)) for i in range(n)]
tiles += [((1<<i)|(1<<((i+1)%n))|(1<<((i+2)%n)),(i,(i+1)%n)) for i in range(n)]
@lru_cache(None)
def go(mask):
    if not mask:return ((),)
    u=mask&-mask
    return tuple(tuple(sorted(t+c)) for z,c in tiles if z&u and z&mask==z for t in go(mask^z))
P=go((1<<n)-1)
def mul(d,factors):
    out=defaultdict(int)
    for key,v in d.items():
        for i,c in factors:
            if c:out[tuple(sorted(key+(i,)))]+=v*c
    return out
D=defaultdict(int)
for p in P:
    d={():2**(n-len(p))}
    for i in p:d=mul(d,[(j,v[i]) for j,v in enumerate(V)])
    for _ in range(n-len(p)):d=mul(d,[(j,1) for j in range(m)])
    for k,v in d.items():D[k]+=v
assert len(D)==comb(m+n-1,n)==4368
minimum=min(Q(v*prod(factorial(k.count(i)) for i in set(k)),2**n*factorial(n)) for k,v in D.items())
assert minimum==Q(13,30)
p=Q(1719,2719)
assert Q(13,30)>p*p and Q(2,3)>p and Q(19,27)>p
assert Q(3,4)*Q(19,27)**3>p**3
print('PASS C5:',len(D),'coefficients; minimum',minimum)
