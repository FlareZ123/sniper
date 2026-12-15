#!/usr/bin/env python3
"""Literal, exact tests of statewise variable-horizon signed certificates."""
from fractions import Fraction as F
from itertools import permutations
from random import Random

def operator(n,t,L):
    queues=[q for p in range(t+1) for q in permutations(range(n),p)]
    def pi(q): return tuple(x if x<L else -1 for x in q)
    keys=sorted(set(map(pi,queues)))
    rows=[]
    for q in queues:
        succ=[]
        survivors=q[1:] if len(q)==t else q
        for y in range(n):
            x=next((x for x in range(y,-1,-1) if x not in q),None)
            if x is not None: succ.append(pi(survivors+(x,)))
        rows.append((pi(q),succ))
    def M(f):
        ans={}
        for p,row in rows:
            val=sum(f[q] for q in row)
            if p not in ans or val<ans[p]: ans[p]=val
        assert set(ans)==set(keys)
        return ans
    return keys,M

def check_bank(keys,M,bank,lam,sign):
    H=len(bank)-1
    assert H>=1 and all(sign*f[p]>0 for f in bank for p in keys)
    for j in range(H):
        v=M(bank[j])
        assert all(v[p]>=lam*bank[j+1][p] for p in keys)
    cov=[{p for p in keys if bank[j][p]>=bank[0][p]} for j in range(1,H+1)]
    if set.union(*cov)!=set(keys): return None
    g={p:max(f[p] for f in bank[:-1]) for p in keys}
    v=M(g)
    assert all(v[p]>=lam*g[p] for p in keys)
    D=(max if sign==1 else min)(g[p]/bank[0][p] for p in keys)
    assert D>0 and all(g[p]/D<=bank[0][p] for p in keys)
    return g,D,cov

def exact_case(L,sign,h,lam,expected):
    keys,M=operator(4,2,L)
    seed=dict.fromkeys(keys,F(sign))
    for _ in range(h): seed=M(seed)
    f1=M(seed); f2=M(f1)
    bank=[seed,{p:f1[p]/lam for p in keys},{p:f2[p]/lam**2 for p in keys}]
    result=check_bank(keys,M,bank,lam,sign)
    assert result is not None
    g,D,cov=result
    assert all(len(c)<len(keys) for c in cov)
    assert (D,g[()],g[()]/D)==expected
    print(f"PASS exact literal sign={sign} states={len(keys)} rate={lam} coverage={[len(c) for c in cov]} D={D} anchor={g[()]/D}")

def rounded_bank(keys,M,seed,lam,sign,ds,bits):
    B0=1<<bits
    B=B0
    score=seed.copy()
    bank=[{p:F(v) for p,v in score.items()}]
    for d in ds:
        r=M(score)
        score={p:r[p]//d for p in keys}
        assert all(sign*v>0 for v in score.values())
        frac=F(B*d,1)/lam
        B=frac.numerator//frac.denominator if sign==1 else -((-frac.numerator)//frac.denominator)
        assert B>0
        bank.append({p:F(B*v,B0) for p,v in score.items()})
    return bank

def rounded_case(L,sign,h,lam):
    keys,M=operator(4,2,L)
    f=dict.fromkeys(keys,sign*100000)
    for _ in range(h): f=M(f)
    bank=rounded_bank(keys,M,f,lam,sign,[2,3],32)
    result=check_bank(keys,M,bank,lam,sign)
    assert result is not None
    g,D,cov=result
    assert all(len(c)<len(keys) for c in cov)
    print(f"PASS directed dyadic sign={sign} states={len(keys)} rate={lam} coverage={[len(c) for c in cov]}")

def randomized():
    rng=Random(124)
    passes=0; checked=0
    for n in range(3,8):
        for t in range(1,min(4,n-1)+1):
            for L in range(1,n):
                keys,M=operator(n,t,L)
                for sign in (-1,1):
                    seed={p:sign*rng.randrange(10000,50001) for p in keys}
                    lam=F(n-t,1) if sign==1 else F(n,1)
                    bank=rounded_bank(keys,M,seed,lam,sign,[n,n,n,n],32)
                    checked+=1
                    if check_bank(keys,M,bank,lam,sign) is not None: passes+=1
    print(f"PASS randomized signed rounded cases={checked} successful_banks={passes}")

if __name__=="__main__":
    exact_case(1,1,1,F(5,2),(F(8,5),F(6),F(15,4)))
    exact_case(2,-1,3,F(173,50),(F(3200,3633),F(-8600,173),F(-903,16)))
    rounded_case(1,1,1,F(249,100))
    rounded_case(2,-1,3,F(173,50))
    randomized()
