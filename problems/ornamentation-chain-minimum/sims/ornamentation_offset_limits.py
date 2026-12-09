"""Exact offset-branch minima for residues 1..15; standard library only."""
from collections import Counter
from functools import lru_cache
from fractions import Fraction
from math import factorial, prod

@lru_cache(None)
def size(t): return 1+sum(map(size,t))

@lru_cache(None)
def H(t): return sum(size(u)+H(u) for u in t)

@lru_cache(None)
def by_depth(d):
    if d==0: return ((),)
    items=sorted((H(u)+size(u),u) for t in range(d) for u in by_depth(t)
                 if H(u)+size(u)<=d)
    def rec(rem,i):
        if rem==0:
            yield (); return
        for j in range(i,len(items)):
            w,u=items[j]
            if w>rem: break
            for v in rec(rem-w,j): yield tuple(sorted((u,)+v))
    out=tuple(rec(d,0))
    assert len(out)==len(set(out)) and all(H(u)==d for u in out)
    return out

def state(t): return (0,tuple(sorted(map(state,t))))

@lru_cache(None)
def moves(st,h,pk):
    k,ch=st; out=Counter()
    if k<h and (k==h-1 or pk>k): out[(k+1,ch)]+=1
    for u,n in Counter(ch).items():
        i=ch.index(u)
        for v,c in moves(u,h+1,k):
            nxt=(k,tuple(sorted(ch[:i]+(v,)+ch[i+1:])))
            out[nxt]+=n*c
    return tuple(out.items())

def complete(st,h):
    return st[0]==h and all(complete(u,h+1) for u in st[1])

def count_offset(u,a):
    @lru_cache(None)
    def f(st):
        ms=moves(st,a+1,a+1)
        if not ms:
            assert complete(st,a+1)
            return 1
        return sum(c*f(v) for v,c in ms)
    ans=f(state(u)); f.cache_clear(); moves.cache_clear()
    return ans

def path(n): return () if n==1 else (path(n-1),)

def P(h): return prod(prod(range(j,2*j)) for j in range(1,h+1))

EXPECTED=((),(2,),(2,2),(3,),(2,3),(2,2,3),(4,),(2,4),(2,2,4),
          (3,4),(5,),(2,5),(2,2,5),(3,5),(2,3,5),(6,))
ITEMS=(0,2,2,4,3,6,7,9,11,17,19,29,37,48,65,90)

def run(D=15):
    best=[Fraction(1)]; winners=[{()}]
    for d in range(1,D+1):
        val=Fraction(2); win=set(); tot=0
        for v in range(d+1):
            for u in by_depth(v):
                s=size(u)
                if (d-v)%s: continue
                a=(d-v)//s; h=d+s
                c=Fraction(count_offset(u,a),factorial(h)); tot+=1
                cand=((a,u),)
                if c<val: val=c; win={cand}
                elif c==val: win.add(cand)
        for i in range(1,d):
            c=best[i]*best[d-i]
            if c<=val:
                w={tuple(sorted(x+y)) for x in winners[i] for y in winners[d-i]}
                if c<val: val=c; win=w
                else: win|=w
        best.append(val); winners.append(win)
        if d<=15:
            assert tot==ITEMS[d]
            assert val==Fraction(1,prod(P(h) for h in EXPECTED[d]))
            assert win=={tuple(sorted((0,path(h)) for h in EXPECTED[d]))}
        print(d,tot,val,len(win),[(a,size(u),H(u)) for a,u in next(iter(win))],flush=True)
    print('PASS')

if __name__=='__main__': run()
