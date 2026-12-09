#!/usr/bin/env python3
"""Exact certificates for Colmenarejo et al., JIS 27 (2024), Problem 47.
Run the companion C++ ternary DP, then pass its rows to this script.
No external dependencies. Coefficients in ascending degree order.
"""
from fractions import Fraction
from math import factorial, comb, prod
from collections import Counter, defaultdict
import sys

def trim(p):
    p=list(p)
    while p and not p[-1]: p.pop()
    return p

def derivative(p): return [i*p[i] for i in range(1,len(p))]

def remainder(a,b):
    a=trim(map(Fraction,a)); b=trim(map(Fraction,b))
    assert b
    while len(a)>=len(b):
        c=a[-1]/b[-1]; h=len(a)-len(b)
        for i,x in enumerate(b): a[h+i]-=c*x
        a=trim(a)
    return a

def sign(x): return (x>0)-(x<0)

def variations(s):
    t=[x for x in s if x]
    return sum(a!=b for a,b in zip(t,t[1:]))

def negative_roots(p):
    p=trim(p)
    if len(p)<=1: return 0
    sturm=[p,derivative(p)]
    while True:
        r=remainder(sturm[-2],sturm[-1])
        if not r: break
        sturm.append([-c for c in r])
    assert len(sturm[-1])==1, 'not squarefree'
    left=[sign(a[-1])*(-1)**(len(a)-1) for a in sturm]
    right=[sign(a[0]) for a in sturm]
    return variations(left)-variations(right)

def at(p,x):
    r=0
    for a in reversed(p): r=r*x+a
    return r

def literal_luck(w):
    occ=set(); k=0
    for x in w:
        k+=x not in occ
        while x in occ: x+=1
        occ.add(x)
    return k

def stirling(n):
    if not n:
        yield ()
    else:
        for w in stirling(n-1):
            for i in range(len(w)+1): yield w[:i]+(n,n)+w[i:]

def overflow_polys(max_n):
    # Independent state space, using the binary overflow rewrite.
    layer={"": [1]}
    for n in range(1,max_n+1):
        nxt=defaultdict(lambda:[0]*(n+1))
        for b,p in layer.items():
            j=b.find('1')
            if j<0: j=len(b)
            for i in range(len(b)+1):
                c=b[:i]+'11'+b[i:]; h=c.index('1')
                assert (h==i)==(i<=j)
                d=c[:h]+'0'+c[h+1:]
                for k,v in enumerate(p): nxt[d][k+(h==i)]+=v
        layer=nxt
        yield [sum(p[k] for p in layer.values()) for k in range(n+1)]

def main(path):
    rows={}
    for line in open(path):
        n,*p=map(int,line.split()); rows[n]=p
        assert len(p)==n+1 and p[0]==0
        assert sum(p)==prod(range(1,2*n,2))
        assert p[1]==factorial(n-1) and p[n]==comb(2*n,n)//(n+1)
        assert all(p[i]*p[i]>=p[i-1]*p[i+1] for i in range(1,n))
        roots=negative_roots(p[1:])
        assert roots==n-1-(2 if n==15 else 0)
        print(n, 'degree after removing q', n-1, 'negative real roots', roots)
    for n in range(1,8):
        c=Counter(map(literal_luck,stirling(n)))
        assert [c[k] for k in range(n+1)]==rows[n]
    for n,p in enumerate(overflow_polys(9),1): assert p==rows[n]
    p=rows[15]; a,b,c=at(p,-36),at(derivative(p),-36),at(derivative(derivative(p)),-36)
    assert (a,b,c)==(-3205757259126715213619198064,2270665646131844970806202648,-1790971355038220185350004974)
    assert b*b-a*c==-585496945778434891833218941350704566076989874648958432
    print('T(−36), T\'(−36), T\'\'(−36):',a,b,c)
    print('Laguerre witness:', b*b-a*c)
    print('PASS: exact recurrence totals, literal enumeration n<=7, independent overflow recurrence n<=9, Sturm counts and Laguerre certificate')

if __name__=='__main__': main(sys.argv[1])
