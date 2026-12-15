"""Exact all-simplex certificate for the nine A37 unmarked Gaussian rows.
Standard library only. No floating point arithmetic in the checks.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import comb

SCALE = 10**9
CODE = """1
1000 1001
00001 00101 10100 10101 10110
001001 010001 010101
0000101 0010101 0101001
00101001 01000101 10100001 10101000 10110000 11000001 11001000""".split()

def choose(n, j):
    return comb(n, j) if 0 <= j <= n else 0

def check_stock():
    assert len(set(CODE)) == len(CODE) == 21
    for m in range(1, 10):
        for j in range(m+1):
            z = comb(m,j) - sum(choose(m-len(w),j-w.count('1'))
                                for w in CODE if len(w)<=m)
            if (m,j)==(8,3):
                assert z == -1
            else:
                assert 14*z >= choose(m-1,j)
    # Subsequent stock rows and the lower bound follow by Pascal addition.

@lru_cache(None)
def power_max(a,b,lo,hi):
    assert a>=0 and b>=0 and 0<=lo<=hi<=1
    if a+b==0:
        return F(1)
    t=min(hi,max(lo,F(a,a+b)))
    return t**a*(1-t)**b

@lru_cache(None)
def rootup(f,n):
    # Return ceil(SCALE * f**(1/n)), without numerical roots.
    num=f.numerator*SCALE**n
    den=f.denominator
    lo,hi=0,SCALE
    while hi**n*den<num:
        hi*=2
    while lo<hi:
        m=(lo+hi)//2
        if m**n*den>=num:
            hi=m
        else:
            lo=m+1
    assert lo**n*den>=num
    assert lo==0 or (lo-1)**n*den<num
    return lo

def terms(n):
    for i in range(6):
        for j in range(4):
            e=n-8-i-j
            if e not in (0,1):
                continue
            a,c,b,d=(5-i)*(n-1),i*(n-2),(3-j)*(n-1),j*(n-2)
            coef=49*comb(5,i)*comb(3,j)
            if e:
                yield coef,a,c+n-1,b,d
                yield coef,a,c,b,d+n-1
            else:
                yield coef,a,c,b,d

def verify(n,m):
    ts=list(terms(n))
    data=[]
    for coef,a,c,b,d in ts:
        assert a+c>=n
        x=rootup(power_max(a+c-n,b+d,F(0),F(1)),n)
        sr=[rootup(power_max(a,c,F(i,m),F(i+1,m)),n) for i in range(m)]
        rr=[rootup(power_max(b,d,F(i,m),F(i+1,m)),n) for i in range(m)]
        data.append((coef*x,sr,rr))
    best=max((sum(C*s[i]*r[j] for C,s,r in data),i,j)
             for i in range(m) for j in range(m))
    assert best[0]<SCALE**3
    return best,len(ts)

GRIDS = {8:8,9:8,10:8,11:32,12:16,13:16,14:16,15:16,16:64}

if __name__=="__main__":
    check_stock()
    for n,m in GRIDS.items():
        (best,i,j),nt=verify(n,m)
        print(f"N={n} grid={m} terms={nt} upper={best}/{SCALE**3} cell=({i},{j})")
    print("PASS: all nine unmarked two-stage Gaussian inequalities")
