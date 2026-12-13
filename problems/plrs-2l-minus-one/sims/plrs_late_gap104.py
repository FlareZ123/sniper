#!/usr/bin/env python3
"""Exact finite residual for A104 late-first-gap theorem.

No empirical order bound: the proof handles every k>=6 and d<=k analytically.
The remaining k=2..5 are exhausted under doubling and exact necessary
unwrapped gap inequalities. For k>=3 verify the endpoint polynomial itself;
for k=2 use the literal PLRS and a proven positive-window trigger.
"""
from functools import lru_cache
from math import comb

def coeff(w, p, q):
    """Integer coefficient of W^p; negative indices mean zero."""
    if q < 0:
        return 0
    @lru_cache(None)
    def f(r, j):
        if j < 0:
            return 0
        if r == 0:
            return int(j == 0)
        return sum(w[i] * f(r-1, j-i) for i in range(min(j, len(w)-1)+1))
    return f(p, q)

def raw_gate(k, d, delta):
    emax = 2**(d+2)-d-3
    wmax = tuple(2**(j+1)-1 for j in range(d+1))
    slope = 2**d * (2**(k-1)-d)
    lower = delta*slope - 2**d - 2*coeff(wmax, 3, 2*d-k-1) - int(d == k)
    return lower >= 2*(emax-delta)

def endpoint(k, w, delta):
    d = len(w)-1
    prev = w[-2]
    slope = 2**(k+d-1) - sum(w[j]*2**(d-1-j) for j in range(d-1)) - 2*prev
    crit = prev - w[-1]*(w[-1]-2*prev)
    crit += sum((-1)**i * comb(2,i)*coeff(tuple(w),3,2*d-k-i) for i in range(3))
    crit -= int(d == k)
    return crit + delta*slope

def profiles(k, d, delta):
    """Enumerate all profiles not excluded by necessary exact inequalities."""
    def extend(w, old_q):
        j = len(w)
        if j == d+1:
            if d == k and w[-1] == 0:
                return
            s = sum(w)-delta
            N = 2*(w[-1]+1)-delta
            if s > 0 and N >= 1:
                yield w, s, N
            return
        for a in range(2*w[-1]+2):
            q = 2*a + sum(w[i]*w[j-i] for i in range(1,j))
            if d < k:
                gap = delta*2**(k-d-1+j)-q+old_q
            else:
                gap = delta*2**(j-1)-q+old_q+int(j == k)
            # q increases by exactly two with a; later a also impossible
            if gap < 0:
                break
            yield from extend(w+[a], q)
    yield from extend([1], 1)

def literal(k, w, N, end):
    m = k+len(w)-1
    L = m+1
    r = [1]*k+[1+x for x in w]
    c = [0]+[2*r[i-1]-r[i] for i in range(1,L)]+[N]
    assert c[1] == 1 and c[-1] >= 1 and all(x >= 0 for x in c)
    h, b, T = [1], [0], 2
    for n in range(1,end+1):
        hn = int(n < L)+sum(c[i]*h[n-i] for i in range(1,min(n,L)+1))
        h.append(hn)
        b.append(T-hn)
        T += hn
    return c, h, b

def run():
    expected = {
        (2,1):(3,3,6), (2,2):(10,36,9),
        (3,1):(1,2,3), (3,2):(2,11,8), (3,3):(15,572,18),
        (4,3):(1,16,45), (4,4):(7,2017,94),
        (5,4):(1,80,211), (5,5):(4,5176,448)
    }
    out = {}
    for k in range(2,6):
        for d in range(1,k+1):
            m = k+d
            emax = 2**(d+2)-d-3
            ds = [delta for delta in range(1,emax)
                  if k == 2 or not raw_gate(k,d,delta)]
            if not ds:
                continue
            count, margin, max_trigger = 0, None, 0
            for delta in ds:
                for w,s,N in profiles(k,d,delta):
                    count += 1
                    g = endpoint(k,w,delta)
                    if k >= 3:
                        value = g-2*s
                        assert value >= 0, (k,d,delta,w,value)
                        margin = value if margin is None else min(margin,value)
                    else:
                        c,h,b = literal(k,w,N,2*m+1)
                        assert b[2*m] == g
                        if min(b[:2*m+1]) < 0:
                            continue
                        ell = next(i for i in range(2,m+2) if c[i] > 0)
                        if b[2*m] >= ell*s:
                            max_trigger = max(max_trigger,2*m)
                        else:
                            assert b[2*m+1] >= ell*s, (k,d,delta,w,b,s,ell)
                            max_trigger = max(max_trigger,2*m+1)
            row = (len(ds),count,max_trigger if k==2 else margin)
            out[k,d] = row
            print(k,d,ds,count,row[-1])
    assert out == expected, out
    print("PASS exact residual",sum(row[1] for row in out.values()),"admissible profiles")

if __name__ == "__main__":
    run()
