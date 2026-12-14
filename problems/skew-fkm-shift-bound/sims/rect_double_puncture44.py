#!/usr/bin/env python3
"""All-order double-extremal-puncture certificate constructor.

Only Python's standard library. The threshold seeds and all small
exceptions are finite proof obligations; the larger grid is diagnostic.
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations_with_replacement
from math import comb, factorial, prod
from rect_puncture44 import poly, word_sum


def extensions(a, b):
    n = a*b
    e, rem = divmod(factorial(n), prod(i+j+1 for i in range(a) for j in range(b)))
    assert rem == 0
    return e


def residual(a,b):
    n = a*b
    hi = tuple(range(b-2,b+a-2))
    hip = tuple(x+1 for x in hi)
    lo = tuple(range(-1,a-1))
    lom = tuple(x-1 for x in lo)
    common = tuple(i+j for i in range(a) for j in range(b-2))
    for r,w in enumerate((hi+hip,hi+lo,lo+lom)):
        assert Counter(common)+Counter(w) == Counter(i+j-r for i in range(a) for j in range(b))
    p = [x-2*y+z for x,y,z in zip(poly(hi+hip),poly(hi+lo),poly(lo+lom))]
    assert p[-2:] == [0,0]
    e = extensions(a,b)
    f = [Fraction(x*e,n*(n-1)) for x in p[:-2]]
    assert all(x.denominator==1 for x in f)
    return common, [int(x) for x in f], p[:-2]


def positive_words(a,b):
    """Positive unnormalized residual for a>=3, avoiding both outer shifts."""
    assert 3<=a<=b
    k = a+b-4
    hi = tuple(range(b-2,b+a-2)); lo = tuple(range(-1,a-1))
    first = [hi[:j]+lo[j+1:] for j in range(a)]
    # (H-L)^2; each first word has coefficient b-1.
    words = [((b-1)**2,w+z) for w in first for z in first]
    # HX-LY, group repeated roots. Singleton between the extreme squares.
    hs = [(b-1+i,)*2 for i in range(a-1)]
    ls = [(-1+i,)*2 for i in range(a-1)]
    hs.insert(1,(b-2,));ls.insert(1,(a-2,))
    for j,(h,l) in enumerate(zip(hs,ls)):
        other = tuple(x for g in hs[:j]+ls[j+1:] for x in g)
        if len(h)==1:
            if b>a:words.append((a*(b-a),other))
        else:
            if j==0: shifts=(0,b-2)
            elif j==len(hs)-1:shifts=(k,a-2)
            else:shifts=(h[0],l[0])
            words.extend((a*b,other+(s,)) for s in shifts)
    assert all(0<=x<=k for m,w in words for x in w)
    assert all(1<=x<=k-1 for x in first[1])
    return words


def endpoint_coeffs(f,k):
    d=len(f)-1
    p=list(map(Fraction,f)); L=[]
    for j in range(d+1):
        x=p[j]/k**(d-j);L.append(x)
        for l in range(j,d+1):p[l]-=x*comb(d-j,l-j)*k**(d-l)
    assert p==[0]*(d+1)
    return L


def greedy(f,k):
    """Exact degree-preserving integer rounding in endpoint coordinates."""
    d=len(f)-1
    if k==0:
        assert all(x==0 for x in f[:-1]) and f[-1]>=0
        return [(f[-1],(0,)*d)]
    L=endpoint_coeffs(f,k); words=[]
    for j in range(d+1):
        x=L[j];s=k**(d-j)
        assert x>=0 and (x*s).denominator==1
        h=x.numerator//x.denominator;m=int((x-h)*s)
        if h:words.append((h,(0,)*j+(k,)*(d-j)))
        if m:words.append((m,(0,)*j+(1,)*(d-j)))
        for l in range(j,d+1):L[l]-=m*Fraction(comb(d-j,l-j)*(k-1)**(l-j),s)
        L[j]-=h
        assert L[j]==0
    assert word_sum(words,d)==f
    return words


def carry(f,k):
    """A104 three-shift radix identity / A60 endpoint conductor."""
    d=len(f)-1
    if k<=1:return greedy(f,k)
    digits=Counter({(j,d-j):int(x) for j,x in enumerate(endpoint_coeffs(f,1))})
    for b in range(d,0,-1):
        for a in range(d-b+1):
            q,r=divmod(digits[a,b],k)
            digits[a,b]=r
            digits[a+1,b-1]+=q*(k-1)
            digits[a,b-1]+=q
    words=[(m,(0,)*a+(1,)*b+(k,)*(d-a-b)) for (a,b),m in digits.items() if m]
    assert all(m>=0 for m,w in words)
    assert word_sum(words,d)==f
    return words


def construct(a,b,check_positive=True):
    assert 2<=a<=b
    common,f,p=residual(a,b);k=a+b-4;d=2*a-2
    if a>=3 and check_positive:
        assert word_sum(positive_words(a,b),d)==p
    if a==2 and k:
        e=extensions(a,b)
        c=Fraction(e*k*(k+1)**2,2*(2*k+3))
        assert f==[c,e*k,e]
        l=endpoint_coeffs(f,k)
        assert min(l)>=Fraction(e,5)
    w=carry(f,k) if k>=2 and min(endpoint_coeffs(f,k))>=(k-1)*d else greedy(f,k)
    assert len(common)+d==a*b-2
    assert all(0<=s<=k for s in common)
    assert all(m>=0 and len(z)==d and all(0<=s<=k for s in z) for m,z in w)
    assert sum(m for m,z in w)==extensions(a,b)
    return common,w


def weak_fillings(a,b,t):
    """Independent row-by-row weak maps after deleting NW and SE."""
    rows=list(combinations_with_replacement(range(1,t+1),b))
    short=list(combinations_with_replacement(range(1,t+1),b-1))
    counts={r:1 for r in short}
    if a==2:
        return sum(all(x<=y for x,y in zip(s[:-1],r[1:])) for s in short for r in short)
    counts={r:sum(v for s,v in counts.items() if all(x<=y for x,y in zip(s,r[1:]))) for r in rows}
    for _ in range(2,a-1):
        counts={r:sum(v for s,v in counts.items() if all(x<=y for x,y in zip(s,r))) for r in rows}
    return sum(v for s,v in counts.items() for r in short if all(x<=y for x,y in zip(s[:-1],r)))


def threshold(a,b):
    d=2*a-2;k=a+b-4
    return 4*a*a*d*k**(d+1)


def main():
    seeds=[(3,7),(4,6),(5,6),(6,6)]
    assert extensions(2,4)>=10*(4-3)
    for a,b in seeds:assert extensions(a,b)>=threshold(a,b)
    exceptions=[(2,2),(2,3)]+[(a,b) for a,c in seeds for b in range(a,c)]
    for a,b in exceptions:construct(a,b)
    print('PASS 5 exact analytic-threshold seeds and',len(exceptions),'exact finite exceptional constructions')
    cases=fills=0
    for a in range(2,25):
        for b in range(a,61):
            common,words=construct(a,b,check_positive=(a<=12 and b<=30))
            cases+=1
            if a<=5 and b<=6:
                for t in range(1,5):
                    value=prod(t+s for s in common)*sum(m*prod(t+s for s in w) for m,w in words)
                    assert value==factorial(a*b-2)*weak_fillings(a,b,t),(a,b,t,value)
                    fills+=1
    print('PASS',cases,'exact integer constructions and',fills,'independent weak-filling evaluations')
    for a,b in [(2,2),(2,3),(3,3),(4,4),(5,5),(8,8),(20,40)]:
        c,w=construct(a,b)
        print(f'{a}x{b}: cap={a+b-4}, common={len(c)}, residual degree={2*a-2}, word types={len(w)}')

if __name__=='__main__':main()
