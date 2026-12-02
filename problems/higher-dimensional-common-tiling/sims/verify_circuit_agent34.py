from itertools import product
from math import gcd, prod
from functools import reduce

F = {0, 1, 3, 4}

def normalize(x):
    m = min(x)
    return tuple(t-m for t in x)

def figure(k):
    return {normalize(x) for x in product(sorted(F), repeat=k) if min(x) != max(x)}

def check_runs(ts, d):
    ts = set(ts)
    seen = 0
    for t in ts:
        if t-1 not in ts:
            j = t
            while j in ts:
                j += 1
            assert (j-t) % d == 0
            seen += j-t
    assert seen == len(ts)

def check_quotient(B, k):
    for i in range(k):
        fibers = {}
        for x in B:
            y = x[:i]+x[i+1:]
            m = min(y)
            fibers.setdefault(normalize(y), set()).add(x[i]-m)
        for ts in fibers.values():
            check_runs(ts, 2)

def check_lift(a):
    k = len(a)
    assert reduce(gcd,a)==1 and min(a)>0
    # v_i=a_k e_i (i<k); v_k=-(a_1,...,a_{k-1}).
    def image(x):
        return tuple(a[-1]*x[i]-a[i]*x[-1] for i in range(k-1))
    B = {image(tuple(ai*xi for ai,xi in zip(a,x))) for x in figure(k)}
    T = {image(t) for t in product(*(range(ai) for ai in a))}
    C = {tuple(x+y for x,y in zip(b,t)) for b in B for t in T}
    assert len(B)==4**k-2**(k+1)
    assert len(T)==prod(a) and len(C)==len(B)*len(T)
    for i in range(k):
        v = image(tuple(int(j==i) for j in range(k)))
        seen = 0
        for x in C:
            if tuple(u-w for u,w in zip(x,v)) in C:
                continue
            y=x; n=0
            while y in C:
                n += 1
                y=tuple(u+w for u,w in zip(y,v))
            assert n%(2*a[i])==0
            seen+=n
        assert seen==len(C)
    return len(C)

if __name__=='__main__':
    for k in range(2,8):
        B=figure(k)
        assert len(B)==4**k-2**(k+1)
        check_quotient(B,k)
        print(k,len(B))
    for a in [(1,2),(2,3),(1,1,1),(1,2,3),(2,3,4),(1,1,1,1),(1,2,2,3),(1,2,1,2,1)]:
        print(a,check_lift(a))
