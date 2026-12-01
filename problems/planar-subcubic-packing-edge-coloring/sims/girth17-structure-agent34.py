#!/usr/bin/env python3
"""Exact local reduction certificate for the weighted-core girth-17 frontier.
No external libraries. States: 3*label + selected port (arm, prev, next).
"""
import sys
emit = '--emit-rows' in sys.argv
from itertools import product, combinations_with_replacement
from functools import lru_cache

R = {L: {(x[0], x[-1], (L-sum(x)) % 2)
         for x in product(range(2), repeat=L)
         if not any(a*b for a,b in zip(x,x[1:]))} for L in range(1,5)}

@lru_cache(None)
def domain(lengths, ports):
    return {sum(1<<u for u in range(6)
                if all((int(u%3==p),e%2,(u//3)^(e//2)) in R[w]
                       for w,p,e in zip(lengths,ports,ext)))
            for ext in product(range(4),repeat=len(lengths))}

@lru_cache(None)
def support(L,p,q,m):
    return sum(1<<v for v in range(6)
               if any(m>>u&1 and (int(u%3==p),int(v%3==q),
                                  (u//3)^(v//3)) in R[L] for u in range(6)))

@lru_cache(None)
def vbad(w):
    return 0 in domain(w,(0,1,2))

@lru_cache(None)
def ebad(L,x,y):
    return any(not(support(L,0,0,d)&e)
               for d,e in product(domain(x,(1,2)),domain(y,(1,2))))

D={}
for L in R:
    for d in domain((L,),(0,)):
        D.setdefault(d,set()).add(L)
assert len(D)==9

def cycle_ok(w,d):
    for u in range(6):
        if d[0]>>u&1:
            m=1<<u
            for i in range(4):
                m=support(w[i],2,1,m)&d[i+1]
                if not m: break
            if support(w[-1],2,1,m)>>u&1: return True
    return False

def canon(w):
    return min(tuple(v[i:]+v[:i]) for v in [list(w),list(w)[::-1]] for i in range(len(w)))

def maxima(rows):
    return sorted(a for a in rows if not any(a!=b and all(x<=y for x,y in zip(a,b)) for b in rows))

def local(w,a):
    return all(vbad(tuple(sorted([w[i-1],w[i],a[i]]))) for i in range(5)) and all(
        ebad(w[i],tuple(sorted([w[i-1],a[i]])),tuple(sorted([w[(i+1)%5],a[(i+1)%5]])))
        for i in range(5))

V=list(combinations_with_replacement(range(1,5),3))
vgood=[w for w in V if not vbad(w)]
assert vgood==[(3,4,4),(4,4,4)]
assert all(1+sum(2*w-3 for w in x)>0 for x in vgood)
E=list(combinations_with_replacement(range(1,5),2))
ecounts=[]
for L in R:
    good=[(x,y) for x,y in combinations_with_replacement(E,2) if not ebad(L,x,y)]
    assert all(2+2*L-1+sum(2*w-3 for w in x+y)>0 for x,y in good)
    ecounts.append(len(good))
assert ecounts==[5,2,7,11]
if not emit: print('universal singleton/pair counts',len(vgood),ecounts)
expected=[(4374,192,24),(1948,140,40),(1518,106,42),(1460,88,32),
          (392,114,66),(216,89,65),(162,32,8),(20,22,14),(0,0,0),(0,0,0)]
W=sorted({canon(w) for w in product(range(1,5),repeat=5) if sum(w)>=17})
assert len(W)==len(expected)
for w,expect in zip(W,expected):
    bad=[d for d in product(D,repeat=5) if not cycle_ok(w,d)]
    arms=set()
    for d in bad: arms.update(product(*(D[m] for m in d)))
    survivors={a for a in arms if local(w,a)}
    assert (len(bad),len(arms),len(survivors))==expect
    assert all(max(12-w[i]-a[i]-a[(i+1)%5] for i in range(5))>=6 for a in survivors)
    if all(x>=2 for x in w):
        assert all(w==(2,4,4,4,4) and a==(2,2,2,2,2)
                   for a in survivors if min(a)>=2)
    if emit:
        for a in sorted(survivors): print(*w,*a)
    else: print(w,expect,'maximal',maxima(survivors))
if not emit: print('PASS')
