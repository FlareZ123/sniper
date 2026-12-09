#!/usr/bin/env python3
"""Exact local counterexample: neither of two specified rows can be fixed in
3 exchanges, nor can both be fixed in 6, even allowing nonmonotone exchanges.
Not a counterexample to the global 3(k-1) diameter conjecture.
"""
from functools import lru_cache
from itertools import combinations

def bits(x):
    while x:
        t=x&-x
        yield t
        x^=t

X=tuple(7<<(3*i) for i in range(7))
Y=(299008,577)
LINES=(49,73,7598,24578,33344,36865,1769477)
assert all((a&b).bit_count()<=1 for a,b in combinations(LINES,2))

def basis(t):
    return t.bit_count()==3 and not any(t&l==t for l in LINES)
assert all(map(basis,X+Y)) and not Y[0]&Y[1]

def lower(s,mode):
    if mode<2:return (Y[mode]&~s[mode]).bit_count()
    return sum((Y[i]&~s[i]).bit_count() for i in range(2))-min((Y[0]&s[1]).bit_count(),(Y[1]&s[0]).bit_count())

def check(mode,budget):
    @lru_cache(None)
    def path(s,left):
        d=lower(s,mode)
        if d==0:return True
        if d>left:return False
        for i,j in combinations(range(len(s)),2):
            if mode<2 and mode not in (i,j) and d==left:continue
            if mode==2 and i>=2 and d==left:continue
            for a in bits(s[i]):
                for b in bits(s[j]):
                    t=list(s);t[i]^=a|b;t[j]^=a|b
                    if basis(t[i]) and basis(t[j]) and lower(t,mode)<=left-1:
                        if path(tuple(t),left-1):return True
        return False
    ans=path(X,budget)
    print(mode,budget,'reachable',ans,'states',path.cache_info().currsize)
    assert not ans

if __name__=='__main__':
    check(0,3);check(1,3);check(2,6)
    print('PASS: local correction obstruction')
