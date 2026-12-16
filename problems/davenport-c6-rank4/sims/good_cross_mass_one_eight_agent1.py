#!/usr/bin/env python3
"""Pure good-cross m8=1, Agent 1, 2026-12-14.

Four additive families, both choices of majority scalar. Exact integer
Walsh/Krawtchouk routines adapted from A94's two_projection_mass_p_agent94.py,
blob cc0830408a48c6361aad73ea0fbe3141df87e8ea. Standard library only.
Run without python -O. An optional output path saves all literal certificates.
"""
import itertools as it
import math,functools,sys,json
from fractions import Fraction as F
T=tuple(range(4,16))
E=(4,5,8,12)
def parity(x):return x.bit_count()%2

def profiles(E):
 U=tuple(g for g in T if g not in E)
 for r in range(5):
  for Q in it.combinations(U,r):
   G=tuple(sum((1-2*(g in Q))*parity(g&w) for g in U) for w in range(16))
   if min(G)>=0:yield Q,G

def comb(n,k):return math.comb(n,k) if 0<=k<=n else 0

def K(n,j,k):return sum((-1)**h*comb(k,h)*comb(n-k,j-h) for h in range(j+1))

def solve(mat,p=0,dual=False):
 # row reduction; rhs 1 for first (zero row) and 0 else
 n=len(mat);d=len(mat[0]);piv={}
 for i,row in enumerate(mat):
  row=list(row)+[int(i==0)]
  if p:row=[x%p for x in row]
  else:row=list(map(F,row))
  v={i:1 if p else F(1)} if dual else None
  for j in range(d):
   a=row[j]
   if not a:continue
   if j not in piv:
    inv=pow(a,-1,p) if p else 1/a
    row=[x*inv%p if p else x*inv for x in row]
    if dual:v={k:(x*inv%p if p else x*inv) for k,x in v.items() if x}
    piv[j]=(row,v);break
   b,u=piv[j]
   row=[(x-a*y)%p if p else x-a*y for x,y in zip(row,b)]
   if dual:
    for k,y in u.items():
     x=v.get(k,0)-a*y; x=x%p if p else x
     if x:v[k]=x
     elif k in v:del v[k]
  else:
   if row[-1]:
    if dual:
     assert all((sum(v.get(i,0)*mat[i][j] for i in v)%p if p else sum(v.get(i,0)*mat[i][j] for i in v))==0 for j in range(d))
     assert v.get(0,0)
     return v
    return True
 return None if dual else False

def prime_factors(n):
 n=abs(int(n));out=set();d=2
 while d*d<=n:
  if n%d==0:
   out.add(d)
   while n%d==0:n//=d
  d+=1
 if n>1:out.add(n)
 return out

@functools.lru_cache(maxsize=None)
def colopts(E,types,sizes):
 opts=[];seen=set()
 for Q,G in profiles(E):
  if len(Q)!=2:continue
  degs=[]
  for j in it.product(*(range(n+1) for n in sizes)):
   if sum(j)%2:continue
   if any(G[w]+sum(n-v if parity(w&t) else v for n,v,t in zip(sizes,j,types))<=2 for w in range(16)):degs.append(j)
  key=tuple(degs)
  if key in seen:continue
  seen.add(key);opts.append((len(degs),Q,key))
 return sorted(opts)

@functools.lru_cache(maxsize=None)
def rowvec(sizes,degs,x):
 return tuple(math.prod(K(n,j,k) for n,j,k in zip(sizes,j,x)) for j in degs)

E = (4, 5, 8, 12)


def build(family, c, s=1, p=0):
    # A=(1,1,z-1,z), B=(1,z,1-z,z), each with either majority.
    qa = family in (0, 3)
    num, den = (2*c+3, 2*c+4) if qa else (2*c-2, 2*c-1)
    if p:
        if den % p == 0:
            assert num % p != 0
            return None
        q = num * pow(den, -1, p) % p
        if q in (0, 1):
            return None
    else:
        q = F(num, den)
    single = ((1, 1, q-1, q), (q, q, 1-q, 1),
              (1, q, 1-q, q), (q, 1, q-1, 1))[family]
    if p:
        single = tuple(v % p for v in single)
    else:
        single = tuple(map(F, single))
    g = 4 if family in (0, 2) else 12
    types = (0, 8, g) + tuple(t for t in E if t not in (8, g))
    sizes = (c, 3, 2*s+1, 1, 1)
    vals = (2*q, single[2], 1) + tuple(single[E.index(t)]
                                    for t in E if t not in (8, g))
    C = c+s+1
    total = sum(n*v for n, v in zip(sizes, vals))
    assert (total - 2*C) % p == 0 if p else total == 2*C
    if p:
        assert 2 <= p-c-s-1 < p and max(sizes) < p
    known = []
    for k in it.product(*(range(n+1) for n in sizes)):
        z = sum(a*b for a, b in zip(k, vals))
        if p:
            z %= p
        if any(z == (2*h % p if p else 2*h) for h in range(1, C)):
            continue
        if k > tuple(n-a for n, a in zip(sizes, k)):
            continue
        known.append(k)
    return types, sizes, vals, known, num, den, g


def certificate(family, c, s=1, p=0):
    data = build(family, c, s, p)
    if data is None:
        return "void", set()
    types, sizes, vals, known, num, den, g = data
    for _, Q, degs in colopts(E, types, sizes):
        matrix = [rowvec(sizes, degs, k) for k in known]
        weights = solve(matrix, p, True)
        if not weights:
            continue
        exceptional = set()
        if not p:
            scale = math.lcm(*(a.denominator for a in weights.values()))
            weights = {i: int(a*scale) for i, a in weights.items()}
            common = math.gcd(*weights.values())
            weights = {i: a//common for i, a in weights.items()}
            exceptional = prime_factors(den) | prime_factors(weights[0])
            for i in weights:
                for h in range(1, c+s+1):
                    a = sum(x*y for x, y in zip(known[i], vals)) - 2*h
                    assert a
                    exceptional |= prime_factors(a.numerator)
                    exceptional |= prime_factors(a.denominator)
        assert all((sum(weights[i]*matrix[i][j] for i in weights) % p if p
                    else sum(weights[i]*matrix[i][j] for i in weights)) == 0
                   for j in range(len(degs)))
        assert weights[0] % p if p else weights[0]
        return {"family": family, "c": c, "g": g, "s": s, "p": p,
                "Q": Q, "columns": len(degs), "sizes": sizes,
                "vals": list(map(str, vals)),
                "weights": [(known[i], w) for i, w in sorted(weights.items())],
                "exceptions": sorted(exceptional)}, exceptional
    return None, set()


if __name__ == "__main__":
    import json
    certificates = []
    failures = []
    exceptional = {7, 11, 13}
    for family in range(4):
        for c in range(2, 5):
            result, exc = certificate(family, c)
            print("rational", family, c,
                  "PASS" if result else "OPEN",
                  len(result["weights"]) if isinstance(result, dict) else "",
                  sorted(exc), flush=True)
            if isinstance(result, dict):
                certificates.append(result)
                exceptional |= exc
            elif result is None:
                failures.append((family, c))
    print("rational residuals", failures, flush=True)
    assert not failures
    print("exceptional primes", sorted(exceptional), flush=True)
    for p in sorted(t for t in exceptional if t >= 7):
        count = void = 0
        bound = (p-1)//2 if p in (7, 11, 13) else 4
        for family in range(4):
            for c in range(2, bound+1):
                result, _ = certificate(family, c, p=p)
                assert result is not None, ("modular residual", p, family, c)
                if result == "void":
                    void += 1
                else:
                    count += 1
                    certificates.append(result)
        print("prime", p, "PASS", count, "duals", void, "void", flush=True)
    if len(sys.argv)>1:
        with open(sys.argv[1], "w") as f: json.dump(certificates, f, indent=2)
    print("PASS", len(certificates), "exact rational/modular certificates", flush=True)
