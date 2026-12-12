#!/usr/bin/env python3
"""Exact checks for the two-coefficient ribbon orientation theorem (Agent 37)."""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import product
from math import comb, factorial, gcd


def rank_coeffs(w):
    """Independent greedy-rank transfer, truncated modulo t^3."""
    v = [(0, 1, 0)]
    for sign in w:
        k = len(v)
        out = [[0, 0, 0] for _ in range(k + 1)]
        for r, f in enumerate(v, 1):
            target = range(r + 1, k + 2) if sign == '+' else range(1, r + 1)
            for j in target:
                c = (r if sign == '+' and j == r + 1 else
                     k + 1 - r if sign == '-' and j == r else 0)
                for i in range(3):
                    out[j - 1][i] += c * f[i] + (f[i - 1] if i else 0)
        v = out
    return tuple(sum(f[i] for f in v) for i in (1, 2))


def beta(a,b):
    """Integral of x^a(1-x)^b on [0,1]."""
    return Q(factorial(a)*factorial(b),factorial(a+b+1))


def second_integral(w):
    p, q = w.count('+'), w.count('-')
    a = b = 0
    z = Q(0)
    for sign in w:
        c, d = p-a-(sign=='+'), q-b-(sign=='-')
        if sign == '+':
            # Expand (1-x)^b and integrate 0 <= x <= y.
            z += sum(Q((-1)**j*comb(b,j),a+j+1)*beta(a+j+c+1,d)
                     for j in range(b+1))
            a += 1
        else:
            # Reflect x,y -> 1-x,1-y to use the same formula.
            z += sum(Q((-1)**j*comb(a,j),b+j+1)*beta(b+j+d+1,c)
                     for j in range(a+1))
            b += 1
    return z*factorial(len(w)+1)


def curl(p,q,a,b):
    c,d=p-a-1,q-b-1
    return (beta(a+1,b)*beta(c,d)-beta(a,b)*beta(c+1,d))*factorial(p+q+1)


def min_word(w):
    p,q=w.count('+'),w.count('-')
    a=b=0
    for s in w:
        if s=='+':
            r=(q+1)*(a+1)
            if not (b*(p+1)<=r<=(b+1)*(p+1)):
                return False
            a+=1
        else:
            b+=1
    return True


def max_formula(p,q):
    z=sum((Q(1,j) for j in range(1,p+1)),Q(0))
    for j in range(1,q+1):
        z+=(beta(p,q-j)/beta(p,q)-1)/j
    return z*factorial(p)*factorial(q)


def run(max_n=13):
    words=swaps=groups=0
    for N in range(1,max_n):
        by=defaultdict(list)
        table={}
        for w in map(''.join,product('+-',repeat=N)):
            p,q=w.count('+'),w.count('-')
            b1,b2=rank_coeffs(w)
            assert b1==factorial(p)*factorial(q)
            assert b2==second_integral(w)
            assert b2 >= b1*sum((Q(1,j) for k in (p,q) for j in range(1,k+1)),Q(0))
            if p and q:
                assert 2*b1<b2 and N*b1<max(p,q)*b2
            table[w]=b2
            by[p].append((w,b2));words+=1
        for w,v in table.items():
            a=b=0
            for i,s in enumerate(w):
                if w[i:i+2]=='+-':
                    alt=w[:i]+'-+'+w[i+2:]
                    assert v-table[alt]==curl(w.count('+'),w.count('-'),a,b)
                    swaps+=1
                a+=s=='+';b+=s=='-'
        for p,items in by.items():
            q=N-p; lo=min(v for _,v in items);hi=max(v for _,v in items)
            minima={w for w,v in items if v==lo};maxima={w for w,v in items if v==hi}
            assert minima=={w for w,_ in items if min_word(w)}
            assert len(minima)==2**(gcd(p+1,q+1)-1)
            assert maxima=={'+'*p+'-'*q,'-'*q+'+'*p}
            assert hi==max_formula(p,q)
            groups+=1
    print('PASS',words,'words;',swaps,'adjacent swaps;',groups,'fixed-content groups')

if __name__=='__main__':
    import sys
    run(int(sys.argv[1]) if len(sys.argv)>1 else 13)
