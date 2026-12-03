#!/usr/bin/env python3
"""Standard-library exact two-coordinate punctured-cover certificates."""
from collections import Counter
from itertools import product, combinations
from fractions import Fraction as F
from math import prod
import random

def expand(p):
    stars=[i for i,c in enumerate(p) if c=='*']
    for bits in product('01',repeat=len(stars)):
        w=list(p)
        for i,b in zip(stars,bits):w[i]=b
        yield ''.join(w)

def tile(n,d):
    for p in product('01',repeat=n-d):yield '*'*d+''.join(p)

def opposite_corner_lines(n):
    assert n%2==1
    cycle=[format(i^(i>>1),f'0{n}b') for i in range(2**n)]
    j=cycle.index('1'*n)
    assert j%2==1
    for path in (cycle[1:j],cycle[j+1:]):
        assert len(path)%2==0
        for a,b in zip(path[::2],path[1::2]):
            yield ''.join(x if x==y else '*' for x,y in zip(a,b))

def type_index(p):
    z=p.count('0')
    return 0 if z==len(p) else 1 if z>=2 else 2 if z==1 else 3

SUFFIX=(('*1*0','*1*1','*01*'),('*1*0',),('*1*0',),
        ('**11','*1*1','0**0','1*1*','11**'))
MIXED=(' *101 0*11 00*0 101*'.split())

def odd_cover(n):
    assert n>=3 and n%2
    if n==3:
        for i in range(n):yield '*'*i+'1'+'*'*(n-i-1)
        return
    if n==5:
        yield from ['**111','*0*10','*10*0','*111*','1**11',
                    '0*0*1','0*10*','11**1','10*0*','111**']
        return
    m=n-4
    for p in tile(m,2):yield p+'0001'
    for p in odd_cover(m):yield p+'1111'
    for p in opposite_corner_lines(m):
        for q in MIXED:yield p+q
    for p in tile(m,1):yield p+'100*'
    for bits in product('01',repeat=m):
        p=''.join(bits)
        for q in SUFFIX[type_index(p)]:yield p+q

def even_cover(n,pivot):
    assert n>=2 and n%2==0
    if n==2:
        yield '**'; return
    for a,c in ((odd_cover(n-1),'0'),(tile(n-1,2),'1')):
        for p in a:yield p[:pivot]+c+p[pivot:]

def verify_cover(n,pat,pivot=None):
    count=Counter(w for p in pat for w in expand(p))
    for bits in product('01',repeat=n):
        w=''.join(bits);z=w.count('0')
        if z==n:want=int(n==2)
        elif n%2:want=n if z==0 else 2 if z==1 else 1
        elif n==2:want=1
        else:want=1+(n-2 if z==1 and w[pivot]=='0' else int(z==2 and w[pivot]=='0'))
        assert count[w]==want,(n,w,count[w],want)

def verify_gadget(n):
    G={'U':(1,1,1,1),'T':(0,1,2,n),'P':(0,1,1,0)}
    zvals=[n,2,1,0]
    pat=[('U','0001'),('T','1111'),('U','100*')]+[('P',p) for p in MIXED]
    for t,z in enumerate(zvals):
        for bits in product('01',repeat=4):
            w=''.join(bits);zz=z+w.count('0')
            got=sum(G[g][t] for g,p in pat if w in expand(p))
            got+=sum(w in expand(p) for p in SUFFIX[t])
            want=0 if zz==n+4 else n+4 if zz==0 else 2 if zz==1 else 1
            assert got==want,(n,t,w,got,want)

def verify_dual(a,b):
    n=len(a);Q=a[0]+b[0];B=prod(b);r=[F(x,y) for x,y in zip(a,b)]
    assert all(x+y==Q and x>=2*y>0 for x,y in zip(a,b))
    if n%2:
        A=-1;coeff=[x+1 for x in r];pivot=None
        delta=B*(sum(coeff)-1)
    else:
        pivot=min(range(n),key=lambda j:r[j]);m=r[pivot]
        A=m*m+2*m;coeff=[-m*(x+1) for x in r]
        delta=B*m*(sum(r[i]+1 for i in range(n) if i!=pivot)-1)
    masses={}
    for bits in product('01',repeat=n):
        w=''.join(bits);z=w.count('0')
        N=prod(x if c=='0' else y for x,y,c in zip(a,b,w))
        correction=B*(-1)**z*(A+sum(coeff[i] for i,c in enumerate(w) if c=='0'))
        assert N+correction>=0
        if z<n:masses[w]=F(N+correction,Q**2)
    V=Q**n-prod(a)
    M=F(V+delta,Q**2)
    assert sum(masses.values())==M and M.denominator==1
    for ij in combinations(range(n),2):
        keep=[i for i in range(n) if i not in ij]
        for bits in product('01',repeat=n-2):
            p=['*']*n
            for i,c in zip(keep,bits):p[i]=c
            p=''.join(p)
            cost=prod(a[i] if p[i]=='0' else b[i] for i in keep)
            assert sum(masses.get(w,0) for w in expand(p))<=cost
    cover=odd_cover(n) if n%2 else even_cover(n,pivot)
    cost=sum(prod(a[i] if c=='0' else b[i] for i,c in enumerate(p) if c!='*') for p in cover)
    assert cost==M,(a,b,cost,M)
    return M

def main():
    for m in (3,5):verify_gadget(m)
    print('128 exact symbolic induction checks PASS')
    for n in range(2,14):
        pivot=n//2
        verify_cover(n,odd_cover(n) if n%2 else even_cover(n,pivot),pivot)
    print('literal incidence for n=2..13 PASS')
    rng=random.Random(2220261203);count=0
    for n in range(2,10):
        for _ in range(10):
            Q=rng.randint(3,20)
            b=[rng.randint(1,Q//3) for _ in range(n)]
            a=[Q-y for y in b]
            verify_dual(a,b);count+=1
    print(f'{count} exact variable-alphabet dual and cover checks PASS')

if __name__=='__main__':main()
