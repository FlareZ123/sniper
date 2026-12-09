#!/usr/bin/env python3
"""Exact certificate for the complete directed terminal construction (stdlib only)."""
from collections import Counter
from fractions import Fraction
from math import comb
from itertools import product

H = (1438,365,827,119,109,1438,922,97,103,1092,545)
R, S = 1024, 922
N = len(H)
assert R and S and not (R&S)
assert all(not ((H[i]>>i)&1) and 0 <= H[i] < 2**N for i in range(N))
assert all((H[i]>>j)&1 == (H[j]>>i)&1 for i in range(N) for j in range(N))
reached=1
while True:
    nxt=reached
    for i in range(N):
        if reached>>i&1: nxt|=H[i]
    if reached==nxt: break
    reached=nxt
assert reached==(1<<N)-1

def adm(x,r,s):
    return all((H[i]&x).bit_count()+((r>>i)&1)+((s>>i)&1)!=1
               for i in range(N) if not (x>>i&1))

def subs(x):
    y=x
    while True:
        yield y
        if y==0:return
        y=(y-1)&x

weak=[adm(x,0,0) for x in range(1<<N)]
both=[adm(x,R,S) for x in range(1<<N)]
left=[adm(x,R,0) for x in range(1<<N)]
counts=Counter(); h=0
for x in range(1<<N):
    if not both[x] or any(y!=x and both[y] for y in subs(x)):continue
    sig=frozenset((min(2,(R&y).bit_count()),min(2,(S&y).bit_count()))
                  for y in subs(x) if y and weak[y])
    counts[sig]+=1
    if not sig and any(left[y] for y in subs(x)):h+=1
assert counts==Counter({frozenset():147,frozenset({(1,1)}):8,
    frozenset({(0,1)}):4,frozenset({(0,0),(0,2)}):5,frozenset({(0,0)}):3})
assert h==8
E,B,C=147,4,8
print('Seed:',E,'clean,',E-h,'blockers,',B,'head marks,',C,'pair edges PASS')

def count_forests(n):
    d=n-1;m=n*d;b=Fraction(B,E);c=Fraction(C,E)
    W=[0]+[(2*c)**(s-1)*(s**(s-2) if s>=2 else 1)*
           (1+((d-1)*s+1)*b) for s in range(1,n+1)]
    f=[Fraction(1)]+[Fraction(0)]*n
    for j in range(1,n+1):
        f[j]=sum(comb(j-1,s-1)*W[s]*f[j-s] for s in range(1,j+1))
    total=f[n]*E**m
    assert total.denominator==1
    return total.numerator

def brute(n):
    arcs=[(i,j) for i in range(n) for j in range(n) if i!=j]
    out=0
    for states in product(range(3),repeat=len(arcs)):
        p=list(range(n)); marks=[0]*n
        def find(x):
            while p[x]!=x:x=p[x]
            return x
        w=1
        for (u,v),z in zip(arcs,states):
            w*= (E,B,C)[z]
            if z==1: marks[v]+=1
            if z==2:
                x,y=find(u),find(v)
                if x==y:break
                p[x]=y
        else:
            totals=Counter()
            for i,a in enumerate(marks):totals[find(i)]+=a
            if max(totals.values(),default=0)<=1:out+=w
    return out
for n in range(1,4):assert count_forests(n)==brute(n)
print('Forest component recurrence vs literal arc-state enumeration n=1..3 PASS')

p=Fraction(h+B+C,E+B+C)
assert p<=Fraction(1,7)
n=25;m=n*(n-1);order=n+N*m
T=count_forests(n)
fail=sum(Fraction(comb(n,s),7**(s*(n-s))) for s in range(1,n))
assert 0<fail<Fraction(1,10**18)
L=T*(1-fail)
q=Fraction(39481,25000)
assert L>q**(order+1)
print(f'Complete directed terminal graph: {n} terminals, {m} arcs, order {order}, converted order {order+1}')
print('Exact strong-connectivity failure bound < 10^-18; lower growth base > 39481/25000 = 1.57924 PASS')
from math import exp,log
print('Certified lower bound approx',exp((log(L.numerator)-log(L.denominator))/(order+1)))
