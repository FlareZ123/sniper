#!/usr/bin/env python3
"""Independent exact A145 certificate check. Arguments: anchored histogram file.
Different tail counter: delete occupied endpoints and their neighbors, then
multiply Fibonacci counts of remaining residue-path runs.
"""
from fractions import Fraction as Q
from pathlib import Path
import sys
rows={}
for line in Path(sys.argv[1]).read_text().splitlines():
    n,*a=map(int,line.split())
    assert n not in rows and len(a)==(n-1 if n<=36 else 4)
    assert min(a)>=0 and sum(a)<=2**(n-2)
    if n<=36: assert sum(a)==2**(n-2)
    rows[n]=a
assert set(rows)==set(range(2,48))
fib=[0,1]
for _ in range(205):fib.append(sum(fib[-2:]))
def absent(n,d,anchor=False):
    if anchor and d==n-1:return Q(0)
    forced=({0,n-1,d,n-1-d} if anchor else set())
    count=1
    for a in range(d):
        run=0
        for i in range(a,n,d):
            if i in forced:
                count*=fib[run+2];run=0
            else:run+=1
        count*=fib[run+2]
    return Q(count,2**(n-2*anchor))
def tail(n,m,anchor=False):
    return sum((absent(n,d,anchor) for d in range(1,n-m)),Q(0))
def error(n):return tail(n,n//2)+4*Q(3,4)**(n//2+1)
def count(n,k):return n if k==n-1 else sum((t+1)*rows[n-t][k-t] for t in range(k+1))
# Direct brute independent set probability cross-check, every d, both models.
for n in range(2,13):
    for d in range(1,n):
        for anchor in (False,True):
            x=sum(1 for s in range(2**n) if (not anchor or s&1 and s>>(n-1)) and not(s&(s>>d)))
            assert absent(n,d,anchor)==Q(x,2**(n-2*anchor))
G=[Q(x,2**44) for x in (8592305829704,4442759682300,2367846591103)]
g0,g1,g2=G
baseline=g2/4-g0/16
lo=[Q(x,10**5) for x in (12165,18434,18713,15728,11801,8188,5355,3334,1981,1115,580)]
hi=[Q(x,10**5) for x in (12255,18614,18959,16019,12119,8523,5700,3685,2335,1471,937)]
other=max(hi[4:]+[1-sum(lo)])
gap=Q(2895,10**5)
assert other==Q(12119,10**5) and lo[2]-max(hi[0],other)>gap
margins=[]
for n in range(15,37):
    bins=[count(n,k) for k in range(n)]
    assert sum(bins)+1==2**n
    margins.append((Q(bins[2]-max([1]+bins[:2]+bins[3:]),2**n),n))
assert min(margins)==(Q(105,65536),16)
margins=[]
for n in range(37,48):
    p=[Q(count(n,k),2**n) for k in range(4)]
    margins.append((p[2]-max(Q(1,2**n),p[0],p[1],p[3],other+error(n)),n))
assert min(margins)==(Q(449149500937,140737488355328),47)
def D(e0,e1,e2):return baseline-(sum(G)*e0+(g0+g1)*e1)/4-3*g0*e2/16
ae={n:tail(n,23,True) for n in range(46,202)}
margins=[]
for n in range(48,202):
    e=error(n)
    assert 2*e<gap and lo[2]-e>Q(1,2**n)
    margins.append((D(ae[n],ae[n-1],ae[n-2]),n))
assert min(margins)==(Q(447354520709267216093941,4951760157141521099596496896),48)
r,s=Q(5,6),Q(3,4)
assert r*r>=r/2+Q(1,4) and r>=s and Q(202,200)*r<1
A=s**22+804*r**100
E=201*r**100+4*s**101
assert D(A,A,A)>0 and 2*E<gap and lo[2]-E>Q(1,2**202)
assert [n for n in range(3,15) if count(n,1)==count(n,2)]==[3,11,12,14]
print('PASS: independent Fibonacci-deletion tail counter, literal path regressions, all designated A145 rational margins and tie orders.')
