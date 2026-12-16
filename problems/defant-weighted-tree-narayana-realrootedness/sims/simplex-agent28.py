from functools import lru_cache
from math import comb, factorial, prod, gcd
from fractions import Fraction

def qpoly(d):
    return [comb(d,2*j)*comb(2*j,j)//(j+1) for j in range(d//2+1)]

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

@lru_cache(None)
def direct(r,D,c):
    if D<0 or c<0 or c>r or D<c: return ()
    if r==0: return (1,) if D==0 else ()
    out=[0]*(D//2+1)
    low=int(c>0)
    for k in range(low,D-(c-low)+1):
        for j,x in enumerate(mul(qpoly(k),direct(r-1,D-k,c-low))): out[j]+=x
    return tuple(out)

def formula(r,D,c,j):
    if D==0: return int(c==j==0)
    if c==0: return Fraction(r*factorial(D+r-1),factorial(j)*factorial(D-2*j)*factorial(r+j))
    return Fraction(prod(D-j-1-i for i in range(c-1))*(r*D-(r-c)*j)*factorial(D+r-c-1),factorial(j)*factorial(D-2*j)*factorial(r+j))

def normalized(r,D,j):
    if j<0 or 2*j>D: return Fraction(0)
    return Fraction(factorial(D)*factorial(r),factorial(j)*factorial(D-2*j)*factorial(r+j))

def trim(a):
    a=list(a)
    while a and not a[-1]: a.pop()
    return a

def primitive(a):
    a=trim(a)
    if not a:return []
    g=gcd(*a)
    return [x//g for x in a]

def sturm(a):
    a=primitive(a);b=primitive([i*a[i] for i in range(1,len(a))]);seq=[a]
    while b:
        seq.append(b);r=a[:]
        while len(r)>=len(b):
            i=len(r)-len(b);lead=r[-1];lc=b[-1];r=[abs(lc)*x for x in r]
            for k,x in enumerate(b):r[i+k]-=lead*(1 if lc>0 else -1)*x
            r=primitive(r)
        a,b=b,[-x for x in r]
    return seq

def variations(s):
    s=[(x>0)-(x<0) for x in s if x];return sum(x!=y for x,y in zip(s,s[1:]))

if __name__=='__main__':
    cases=coeffs=recurrences=0
    for r in range(1,9):
        for D in range(0,41):
            for c in range(min(r,D)+1):
                g=direct(r,D,c)
                for j,v in enumerate(g):
                    assert v==formula(r,D,c,j),(r,D,c,j,v,formula(r,D,c,j))
                    coeffs+=1
                p=trim(g);s=sturm(p)
                vm=variations([x[-1]*(-1)**(len(x)-1) for x in s]);v0=variations([x[0] for x in s]);assert vm-v0==len(p)-1,(r,D,c,vm-v0,len(p)-1)
                cases+=1
            if D:
                for j in range((D+1)//2+1):
                    assert (D+2*r+1)*normalized(r,D+1,j)==(2*D+2*r+1)*normalized(r,D,j)-D*normalized(r,D-1,j)+4*D*normalized(r,D-1,j-1)
                    recurrences+=1
    print(f'PASS: {cases} literal composition DP cases, {coeffs} exact coefficients, {cases} exact negative-root counts, {recurrences} recurrence identities')
