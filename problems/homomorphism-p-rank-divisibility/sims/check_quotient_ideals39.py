"""Exact small linear-code checks, not a proof of the group construction."""
from itertools import product, combinations
from math import prod
from random import Random

rng = Random(391210)

def span(p, d, rows):
    out = {(0,)*d}
    for row in rows:
        out = {tuple((x+a*y)%p for x,y in zip(v,row))
               for v in out for a in range(p)}
    return out

def rank_size(p,n):
    k=0
    while n>1:
        assert n%p==0
        n//=p; k+=1
    return k

def vp(p,n):
    assert n>0
    k=0
    while n%p==0:
        n//=p; k+=1
    return k

def fourier(p, C, good, b):
    d=len(b); c=p-1
    anchor=tuple(int(x) for x in good)
    D={tuple((x+a*y)%p for x,y in zip(v,anchor))
       for v in C for a in range(p)}
    U={q for q in product(range(p),repeat=d)
       if all(sum(x*y for x,y in zip(q,z))%p==0 for z in D)}
    t=rank_size(p,len(U)); eps=rank_size(p,len(C)*p//len(D))
    assert len(D)*len(U)==p**d and eps in (0,1)
    lhs=sum(prod(1+p**bi*(int((yi+a)%p!=0) if gi else c*int(yi==0))
                 for yi,gi,bi in zip(y,good,b)) for y in C for a in range(p))
    F=[(1+c*p**(bi-1),(-1 if gi else c)*p**(bi-1))
       for gi,bi in zip(good,b)]
    def T(W):
        ans=sum(prod(Fi[int(x!=0)] for x,Fi in zip(w,F)) for w in W)
        assert ans>0
        return ans
    assert lhs==p**(d-t+eps)*T(U)
    # Support jump proof, including early stops.
    v=[bi-1 for bi in b]
    W={u for u in U if all(x==0 or vi==0 for x,vi in zip(u,v))}
    supp=lambda X:{i for i in range(d) if any(u[i] for u in X)}
    ss=supp(W); jumps=[]; stopped=False
    assert vp(p,T(W))<=d+t
    for V in sorted(set(v)-{0}):
        W1={u for u in U if all(x==0 or vi<=V for x,vi in zip(u,v))}
        if W1==W: continue
        s1=supp(W1); n=len(s1-ss)
        assert n>=1 and (T(U)-T(W))%p**V==0
        if V>vp(p,T(W)):
            assert vp(p,T(U))==vp(p,T(W)); stopped=True; break
        assert V<=d+t+sum(v[i] for i in ss)
        jumps.append(n); W,ss=W1,s1
        assert vp(p,T(W))<=d+t+sum(v[i] for i in ss)
    assert sum(jumps)<=d and len(jumps)<=t
    bound=(d+t)*prod(1+n for n in jumps)
    assert vp(p,T(U))<=bound
    cg=rank_size(p,sum(all(good[i] or y[i]==0 for i in range(d)) for y in C))
    g=sum(good); h=d-g; r=(p-1)*d+g-cg
    assert ((bound**p <= (d+t)**p*2**(r+h)) if d else bound==0)
    if all(all(gi or yi==0 for gi,yi in zip(good,y)) for y in C):
        split=prod(1+c*p**bi for gi,bi in zip(good,b) if not gi)
        assert lhs%split==0 and split%p==1
    return vp(p,T(U))

def matroid(p,C,b):
    d=len(b); c=p-1
    lhs=sum(prod(1+c*p**bi*int(yi==0) for yi,bi in zip(y,b)) for y in C)
    val=0
    for j in range(d+1):
        for J in combinations(range(d),j):
            r=rank_size(p,len({tuple(y[i] for i in J) for y in C}))
            assert r<=j
            val+=c**j*p**(sum(b[i] for i in J)-r)
    assert lhs==len(C)*val
    return vp(p,val)

mx={p:0 for p in (3,5,7)}; mm=mx.copy(); cases=0
for p,n,maxd in [(3,300,6),(5,150,4),(7,75,3)]:
    for _ in range(n):
        d=rng.randrange(maxd+1)
        C=span(p,d,[tuple(rng.randrange(p) for _ in range(d))
                    for _ in range(rng.randrange(d+1))])
        good=[bool(rng.randrange(2)) for _ in range(d)]
        b=[rng.randrange(1,11) for _ in range(d)]
        mx[p]=max(mx[p],fourier(p,C,good,b)); mm[p]=max(mm[p],matroid(p,C,b))
        cases+=1
print('PASS',cases,'mixed Fourier / support-jump / rank-budget / matroid cases')
print('max mixed valuations',mx,'max matroid valuations',mm)
