#!/usr/bin/env python3
"""Exact certificates for full-weight opposite-pair ternary cyclic codes."""
from math import isqrt, comb
from functools import reduce
def prime(n):
    return n >= 2 and all(n%d for d in range(2,isqrt(n)+1))
def order3(n):
    return next(f for f in range(1,n) if pow(3,f,n)==1)
def primitive(n):
    return next(g for g in range(2,n) if len({pow(g,i,n) for i in range(n-1)})==n-1)
def expand(n,h,s):
    gen=pow(primitive(n),(n-1)//h,n)
    x=[0]*n
    x[0]=s[0]
    j=1
    for a in range(1,n):
        if x[a]: continue
        for k in range(h):
            b=a*pow(gen,k,n)%n
            assert x[b]==0
            x[b]=s[j]
        j+=1
    assert j==len(s)
    return x
def expand_ordered(n,h,g,s):
    x=[0]*n
    x[0]=1
    for i,a in enumerate(s):
        for j in range(h):
            k=pow(g,i+12*j,n)
            assert not x[k]
            x[k]=a
    return x
W=[
(109,list(map(int,'1222212121122222111221111211112221222121212212111221211112122111212212121222122211112111122111222221121212222'))),
(181,expand(181,5,[1,2,2,2,1,2,1,1,2,2,1,2,1,2,1,2,2,2,2,2,1,2,2,1,2,2,1,1,2,1,1,2,1,1,1,1,1])),
(229,expand(229,38,[1,2,2,2,2,1,1])),
(229,expand_ordered(229,19,6,[2,2,2,1,2,1,2,2,2,1,2,1])),
(277,expand_ordered(277,23,111,[2,2,2,2,2,1,2,2,2,2,2,1])),
]
for n,x in W:
    assert prime(n) and n%12==1
    f=order3(n)
    assert f%2 and 4*f==n-1
    Q={k*k%n for k in range(1,n)}
    P=set(range(1,n))-Q
    assert len(x)==n and set(x)<={1,2}
    assert sum(x)%3==0
    assert all(sum(x[(k-i)%n] for i in Q)%3==0 for k in range(n))
    for k in range(n):
        assert sum((k-i)%n in Q for i in Q)%3==2*int(k in Q)
        assert sum((k-i)%n in P for i in P)%3==2*int(k in P)
        assert sum((k-i)%n in P for i in Q)%3==0
    assert len(Q)==len(P)==2*f and all((-i)%n in Q for i in Q)
    print(n,f,'full-weight word:', ''.join(map(str,x)), 'exact count',3**2, 'predicted',sum(comb(4,j) for j in range(3)))
def poly(s):return list(map(int,s))
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]=(c[i+j]+x*y)%3
    return c
f0,f1,f2,f3,f4=map(poly,('21','2210020000211010012012121121','2220110212021200001101101101','2122121201200202210000100211','2022022022000012101210220111'))
g=poly('21121200001012020220220202000010101101101012020000121221')
q=poly('200221022222012201100001001012121022022202001110210212')
x=poly('1222211221121222122112112221111111112111111121211111111111111112121111111211111111122211211221222121122112222')
assert reduce(mul,(f0,f1,f2,f3,f4))==[2]+[0]*108+[1]
assert all(len(p)==28 and p[-1]==1 for p in (f1,f2,f3,f4))
assert f3==[2*a%3 for a in f1[::-1]] and f4==[2*a%3 for a in f2[::-1]]
assert g==reduce(mul,(f0,f1,f3)) and x==mul(g,q) and len(x)==109 and all(x)
small=[(n,order3(n)) for n in range(5,109) if prime(n) and order3(n)%2]
assert small==[(11,5),(13,3),(23,11),(47,23),(59,29),(71,35),(83,41),(107,53)]
fs=list(map(poly,('21','2201','2221','2011','2111')))
assert reduce(mul,fs)==[2]+[0]*12+[1]
assert mul(fs[0],fs[3])==poly('12201') and mul(poly('12201'),poly('100200211'))==poly('1222212111111')
B={1,3,9,4,10,12}
assert {(i,j) for i in B for j in B if (i+j)%13==1}=={(4,10),(10,4)}
print('A10 literal factor certificates and all smaller eligible primes: PASS')
