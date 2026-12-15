#!/usr/bin/env python3
"""Independent exact rational check of HAMP 4.3; reads anchored histogram rows."""
from fractions import Fraction as Q
from pathlib import Path
from sys import argv
from math import prod
F=[0,1]
for _ in range(205): F.append(F[-1]+F[-2])

def absprob(n,d,anchor):
    # Path with L vertices has F[L+2] independent sets. One forced endpoint
    # leaves L-2 free vertices; two forced ends leave L-4, including L=2,3.
    r=(n-1)%d
    def count(j):
        L=(n-1-j)//d+1
        forced=int(anchor and j==0)+int(anchor and j==r)
        return F[L+2-2*forced]
    return Q(prod(count(j) for j in range(d)),2**(n-2*int(anchor)))

# Literal checks of the Fibonacci endpoint formula.
cases=0
for n in range(2,13):
    for d in range(1,n):
        for anchor in (False,True):
            good=sum(1 for mask in range(1<<n) if (not anchor or mask&1 and mask>>(n-1)&1) and not (mask&(mask>>d)))
            assert absprob(n,d,anchor)==Q(good,2**(n-2*int(anchor)))
            cases+=1
print('Fibonacci path formula:',cases,'literal cases')

def eps(n,m,anchor=False):return sum((absprob(n,d,anchor) for d in range(1,n-m)),Q(0))

def error(n):return eps(n,n//2)+4*Q(3,4)**(n//2+1)

g=[Q(x,2**44) for x in (8592305829704,4442759682300,2367846591103)]
lo=[12165,18434,18713,15728,11801,8188,5355,3334,1981,1115,580]
hi=[12255,18614,18959,16019,12119,8523,5700,3685,2335,1471,937]
assert sum(lo)==97394
other=Q(max(*hi[4:],100000-sum(lo)),100000)
gap=Q(2895,100000)
assert Q(lo[2]-hi[0],100000)>gap and Q(lo[2],100000)-other>gap

def margin(e0,e1,e2):
    return (g[2]-g[1]-sum(g)*e0)/4+(g[1]-g[0]-sum(g[:2])*e1)/4+3*g[0]*(1-e2)/16

rows={}
for line in Path(argv[1]).read_text().splitlines():
    n,*h=map(int,line.split());assert n not in rows;rows[n]=h
    assert len(h)==(n-1 if n<=36 else 4) and all(x>=0 for x in h)
    assert sum(h)<=2**(n-2) and (n>36 or sum(h)==2**(n-2))
assert set(rows)==set(range(2,48))

def span(n,k):return n if k==n-1 else sum((t+1)*rows[n-t][k-t] for t in range(k+1))

small=[]
for n in range(15,37):
    h=[span(n,k) for k in range(n)]
    assert sum(h)+1==2**n
    small.append((Q(h[2]-max([1]+h[:2]+h[3:]),2**n),n))
assert min(small)==(Q(105,65536),16)
print('all finite competitors n=15..36:',min(small))
mid=[]
for n in range(37,48):
    h=[span(n,k) for k in range(4)]
    mid.append((min(Q(h[2]-max(1,h[0],h[1],h[3]),2**n),Q(h[2],2**n)-other-error(n)),n))
assert min(mid)==(Q(449149500937,140737488355328),47)
print('exact low counts and all higher bounds n=37..47:',min(mid))
large=[]
for n in range(48,202):
    large.append((margin(*(eps(N,23,True) for N in (n,n-1,n-2))),n))
    assert 2*error(n)<gap and Q(lo[2],100000)-error(n)>Q(1,2**n)
assert min(large)==(Q(447354520709267216093941,4951760157141521099596496896),48)
print('Harris margins n=48..201:',min(large))
r=Q(5,6);s=Q(3,4)
assert r*r>=r/2+Q(1,4) and r>=s and Q(202,200)*r<1
A=s**22+804*r**100; E=201*r**100+4*s**101
assert margin(A,A,A)>0 and 2*E<gap and Q(lo[2],100000)-E>Q(1,2**202)
print('uniform margin n>=202:',float(margin(A,A,A)))
assert span(14,1)==span(14,2)
assert [n for n in range(3,15) if span(n,1)==span(n,2)]==[3,11,12,14]
print('PASS: all exact comparisons and sharpness')
