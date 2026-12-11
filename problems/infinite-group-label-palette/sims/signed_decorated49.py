#!/usr/bin/env python3
"""Exact all-length signed-hub interface, Agent49, 2026-12-11.
Run with assertions enabled: python3 signed_decorated49.py
A bit is a realizable lower state, not a graph-size sample.
"""
from functools import lru_cache
from itertools import product
from math import gcd

C = (-1, 0, 1)
M, MOD = 5, 30
KS = range(2*M+1+MOD)  # 0..10 literal; 11..40 saturated mod 30
P = list(product(range(M+1), range(M+1), range(MOD)))
I = list(product(C, P))
idx = {s:i for i,s in enumerate(I)}

def prof(w):
    return (w.count(-1), w.count(1), len(w)%MOD)

def hsafe(t,p):
    x,y,_ = p
    g = abs(y-x-t)
    parity = x%2 + 2*(y%2)
    target = {-1:1, 0:3, 1:2}[t]
    return g == 1 or (g in (2,4) and parity != target)

def local(p,q):
    x,y,r=p; a,b,s=q
    return (x!=a or y!=b) and gcd(gcd(abs(x-a),abs(y-b)), (r-s)%MOD)==1

@lru_cache(None)
def branch_ok(p,c):
    if not local(p,prof([c])):
        return False
    a,b = [z for z in C if z!=c]
    # >=4 children: make one active marker different by exactly one.
    for k in (1,2,3):
        if any(local(p,prof([c]+[a]*j+[b]*(k-j))) for j in range(k+1)):
            continue
        # Sole child edge may repeat c; its far endpoint then has c once.
        if k==1 and local(p,prof([c,c])):
            continue
        return False
    return True

def profiles(k,a,b):
    d=k+2
    for x,y in product(range(M+1),repeat=2):
        p=(x,y,d%MOD)
        rem=(x-(a==-1)-(b==-1),d-x-y-(a==0)-(b==0),y-(a==1)-(b==1))
        if min(rem)>=0 and all(n==0 or branch_ok(p,c) for n,c in zip(rem,C)):
            yield p

L={k:{(a,b):list(profiles(k,a,b)) for a,b in product(C,repeat=2)} for k in KS}

def old_eligible(t,u,a,b):
    return a!=b and any(hsafe(t,prof([a,c])) and hsafe(u,prof([b,c])) for c in C) and any(hsafe(t,prof([a,b,c])) and hsafe(u,prof([a,b,c])) for c in C)

def exceptional(t,u,a,b):
    # Analytic special midpoint for k=1 mod 4, d=k+2=3 mod 4.
    return (t==0)!=(u==0) and set((a,b))=={0,t or u}

mid=0
for k,t,u,a,b in product(range(1,len(KS)),C,C,C,C):
    if not old_eligible(t,u,a,b) or (k%2 and exceptional(t,u,a,b)):
        continue
    assert any(hsafe(t,p) and hsafe(u,p) for p in L[k][a,b]), (k,t,u,a,b)
    mid+=1
print('PASS bounded midpoint cases',mid,flush=True)

initial={(t,a,k):sum(1<<idx[b,p] for b in C for p in L[k][a,b] if hsafe(t,p)) for t,a,k in product(C,C,KS)}
accept={(u,b):sum(1<<idx[b,p] for p in P if hsafe(u,p)) for u,b in product(C,C)}
trans={k:[sum(1<<idx[b,q] for b in C for q in L[k][a,b] if local(p,q)) for a,p in I] for k in KS}

def step(s,k):
    z=0;rows=trans[k]
    while s:
        bit=s&-s;s-=bit;z|=rows[bit.bit_length()-1]
    return z

def insert(f,s):
    if any(x&s==x for x in f): return False
    f.difference_update(x for x in list(f) if x&s==s)
    f.add(s)
    return True

seed_count=closure_count=distinct_count=long_count=0
for t,a in product(C,C):
    F=set()
    seeds=[step(initial[t,a,k],l) for k,l in product(KS,repeat=2)]
    for s in seeds: insert(F,s)
    seen=set()
    while True:
        changed=False
        for s in sorted(F):
            if s in seen: continue
            seen.add(s)
            for k in KS: changed|=insert(F,step(s,k))
        if not changed: break
    # Fresh certificate checks, independent of discovery history.
    for s in seeds:
        assert any(x&s==x for x in F)
        seed_count+=1
    for s in F:
        for (u,b),mask in accept.items():
            if a!=b:
                assert s&mask,(t,a,u,b)
                distinct_count+=1
        for k in KS:
            z=step(s,k)
            assert any(x&z==x for x in F)
            closure_count+=1
            for mask in accept.values():
                assert z&mask
                long_count+=1
    print('PASS start',t,a,'minimal states',len(F),flush=True)
print('PASS all lengths; states',len(I),'labels',len(KS),'seed covers',seed_count,'closure checks',closure_count,'distinct terminal checks',distinct_count,'long terminal checks',long_count)
