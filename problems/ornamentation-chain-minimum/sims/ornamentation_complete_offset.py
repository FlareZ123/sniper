"""Complete fixed-residue limit classification; Python 3 standard library.
Run from sims/ beside ornamentation_offset_limits.py. All comparisons exact.
"""
from ornamentation_offset_limits import by_depth, size, H, count_offset, path
from functools import lru_cache
from fractions import Fraction
from math import factorial, prod

@lru_cache(None)
def depths(t):
    return (0,) + tuple(x+1 for u in t for x in depths(u))

@lru_cache(None)
def p(h): return prod(range(h, 2*h))

@lru_cache(None)
def P(h): return prod(p(j) for j in range(1, h+1))

@lru_cache(None)
def f(h): return factorial(h)

@lru_cache(None)
def rect(s,a):
    return Fraction(prod(f(a+s+i) for i in range(s)),prod(f(i) for i in range(s)))

def bound(u,a):
    """Upper bound on reciprocal normalized offset count, root improved."""
    b = f(a+1)*prod(p(a+1+x) for x in depths(u)[1:])
    return min(b,rect(size(u),a)) if a else b

# None signifies the single leaf attached at depth r, not a root leg.
EXPECTED=((),(2,),(2,2),(3,),(2,3),(2,2,3),(4,),(2,4),(2,2,4),
          (3,4),(5,),(2,5),(2,2,5),(3,5),(2,3,5),(6,),
          (2,6),(2,2,6),(3,6),(2,3,6),None,(7,),(2,7),None,None,None)

def exact_small():
    best=[Fraction(1)]; winners=[{()}]
    total_checked=total_skipped=0
    for d in range(1,26):
        val=Fraction(f(d+1)); win={((d,()),)}; checked=skips=0
        for i in range(1,d):
            c=best[i]*best[d-i]
            if c>=val:
                w={tuple(sorted(x+y)) for x in winners[i] for y in winners[d-i]}
                if c>val: val=c; win=w
                else: win|=w
        candidates=[]
        for e in range(d+1):
            for u in by_depth(e):
                s=size(u)
                if s==1 or (d-e)%s: continue
                a=(d-e)//s; b=bound(u,a)
                if b<val: skips+=1; continue
                candidates.append((b,a,u))
        for b,a,u in sorted(candidates,reverse=True):
            if b<val: skips+=1; continue
            checked+=1
            c=Fraction(f(d+size(u)),count_offset(u,a))
            assert c<=b
            if c>val: val=c; win={((a,u),)}
            elif c==val: win.add(((a,u),))
        ex=EXPECTED[d]
        if ex is None:
            assert val==f(d+1) and win=={((d,()),)}
        else:
            assert val==prod(P(h) for h in ex)
            assert win=={tuple(sorted((0,path(h)) for h in ex))}
        best.append(val); winners.append(win)
        total_checked+=checked; total_skipped+=skips
        print(d,val,checked,skips,flush=True)
    print('small classification PASS:',total_checked,'counted,',total_skipped,'strictly pruned')
    return best

def profile(d):
    """Every feasible (size,offset,height) is included, possibly impossible profiles too."""
    target=f(d+1); tested=rect_used=0
    for s in range(2,d+2):
        for a in range((d-s+1)//s+1):
            for h in range(a+2,a+s+1):
                k=h-a; used=(a+h-1)*k//2; rem=s-k; t=d-used
                if not rem*(a+1)<=t<=rem*(h-1): continue
                tested+=1
                if not rem or h==a+2: u=p(h)**rem
                else:
                    x,y=divmod(t-rem*(a+1),h-a-2)
                    u=p(h)**x*(p(a+2)**(rem-x) if not y else p(a+2)**(rem-x-1)*p(a+2+y))
                b=f(a+1)*(P(h)//P(a+1))*u
                if b<target: continue
                rect_used+=1
                assert rect(s,a)<target,(d,s,a,h)
    return tested,rect_used

def prove_tail(best):
    n=m=0
    for d in range(26,200):
        x,y=profile(d); n+=x; m+=y
    assert (n,m)==(265598,97)
    print('profiles PASS',n,m)
    for s in (2,3,4):
        for d in range(200,200+s):
            assert rect(s,d//s)<f(d+1)
    print('large rectangle base PASS')
    # The manuscript proves all larger single-item cases analytically.
    for d in range(26,46):
        assert all(best[i]*best[d-i]<f(d+1) for i in range(1,d))
        best.append(Fraction(f(d+1)))
    for i in range(1,23):
        assert best[i]*f(24)<f(24+i)
    print('split induction PASS')

if __name__=='__main__':
    prove_tail(exact_small())
    print('PASS: all fixed residues classified, with analytic large-d bound in manuscript')
