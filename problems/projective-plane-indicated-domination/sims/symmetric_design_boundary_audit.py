#!/usr/bin/env python3
"""Independent exact boundary diagnostics for s=k-lambda=1 and 2."""
from collections import Counter
from math import isqrt

def audit(name,v,lines):
    n=2*v
    k=len(lines[0])
    lam=len(set(lines[0])&set(lines[1]))
    assert all(len(L)==k for L in lines)
    assert all(len(set(L)&set(M))==lam for i,L in enumerate(lines) for M in lines[:i])
    assert all(sum(p in L for L in lines)==k for p in range(v))
    assert all(sum(p in L and q in L for L in lines)==lam for p in range(v) for q in range(p))
    NB=[1<<i for i in range(n)]
    cols=[]
    for p in range(v): cols.append([int(r==p) for r in range(v)]+[0])
    for i,L in enumerate(lines):
        cols.append([int(r in L) for r in range(v)]+[1])
        for p in L:
            NB[p]|=1<<(v+i)
            NB[v+i]|=1<<p
    prime=1000003
    assert all(prime%d for d in range(2,isqrt(prime)+1))
    assert (v+1)**(v+1)<prime**2
    def rank(u):
        basis={}
        for i,col in enumerate(cols):
            if not (u>>i&1): continue
            z=col.copy()
            for r in range(v+1):
                if not z[r]: continue
                if r in basis:
                    a=z[r]
                    z=[(x-a*y)%prime for x,y in zip(z,basis[r])]
                else:
                    a=pow(z[r],prime-2,prime)
                    basis[r]=[a*x%prime for x in z]
                    break
        return len(basis)
    F=[0]*(1<<n)
    R=[0]*(1<<n)
    bad=[]
    for u in range(1,1<<n):
        R[u]=rank(u)
        F[u]=1+min(max(F[u&~NB[j]] for j in range(n) if NB[i]>>j&1)
                   for i in range(n) if u>>i&1)
        assert F[u]<=R[u]
        if u.bit_count()>R[u] and F[u]==R[u]: bad.append(u)
    print(name,dict(v=v,k=k,lam=lam,s=k-lam,states=1<<n,full=F[-1],dependent_nonsaving=len(bad)))
    print('profiles',Counter((u.bit_count(),R[u],sum(u>>i&1 for i in range(v))) for u in bad))
    u=bad[0] if bad else 0
    print('first_exception',dict(mask=u,points=[p+1 for p in range(v) if u>>p&1],
                                lines=[i+1 for i in range(v) if u>>(v+i)&1],rank=R[u],value=F[u]))
    if u:
        for i in range(n):
            if not u>>i&1: continue
            js=[j for j in range(n) if NB[i]>>j&1 and F[u&~NB[j]]==F[u]-1]
            print('indicate',i,'maximizing_replies',js,'residuals',[u&~NB[j] for j in js])
    return NB,F,R,bad

fano=[{a-1,b-1,(a^b)-1} for a in range(1,8) for b in range(a+1,8)]
fano=sorted({tuple(sorted(L)) for L in fano})
assert len(fano)==7
comp=[set(range(7))-set(L) for L in fano]
NB,F,R,bad=audit('complementary Fano',7,comp)
circuits=set()
for i in range(7):
    for j in range(i):
        circuits.add((1<<(7+i)) | (1<<(7+j)) | sum(1<<p for p in comp[i]^comp[j]))
for p in range(7):
    for q in range(p):
        circuits.add((1<<p) | (1<<q) | sum(1<<(7+i) for i,L in enumerate(comp) if (p in L)!=(q in L)))
flags=set()
for L in fano:
    for p in L:
        removed=sum(1<<x for x in L) | sum(1<<(7+i) for i,M in enumerate(fano) if p in M)
        flags.add(((1<<14)-1)^removed)
assert len(circuits)==42 and len(flags)==21
assert set(bad)==circuits|flags
assert all(F[u]==R[u]==5 for u in circuits)
assert all(F[u]==R[u]==6 for u in flags)
print('complementary Fano complete 42+21-family equality PASS')
NB,F,R,bad=audit('crown4',4,[set(range(4))-{i} for i in range(4)])
matched={s|(s<<4) for s in range(1,15) if s.bit_count()>=2}
assert set(bad)==matched
print('crown4 proper matched-set classification PASS')
