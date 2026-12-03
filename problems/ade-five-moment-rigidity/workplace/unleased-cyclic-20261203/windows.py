from coordinates import *
from pathlib import Path
T=types(100)
@lru_cache(None)
def power(t,r):
    c=coord(t,r)
    return tuple(sum(F(i**j)*v for i,v in enumerate(c,1)) for j in range(1,8))
for r in range(1,151): assert power('A',r)==tuple(r**j for j in range(1,8))
N=149
polys=[tuple(int(i==j) for i in range(1,8)) for j in range(2,8)]
for a in range(2,151,4):
    for j in range(1,7):
        polys.append(tuple((1 if i==j+1 else -a if i==j else 0) for i in range(1,8)))
    for j in range(1,6):
        polys.append(tuple((1 if i==j+2 else -2*a if i==j+1 else a*a if i==j else 0) for i in range(1,8)))
        polys.append(tuple((1 if i==j+2 else -(2*a+1) if i==j+1 else a*(a+1) if i==j else 0) for i in range(1,8)))
def bounds(c):
    f=[sum(a*r**j for j,a in enumerate(c,1)) for r in range(N+1)]
    lo=[0]*(N+1);hi=lo.copy()
    for s in range(1,N+1):
        lo[s]=min(f[r]+lo[s-r] for r in range(1,s+1))
        hi[s]=max(f[r]+hi[s-r] for r in range(1,s+1))
    return lo,hi
records=[]
for line in Path(__file__).with_name('ade_cyclic_100.pairs').read_text().splitlines():
    x,y=line.split('|');x=tuple(map(int,x.split()));y=tuple(map(int,y.split()))
    ra=sum(T[i][1] for i in x);rb=sum(T[i][1] for i in y)
    target=tuple(sum(power(*T[i])[j] for i in x)-sum(power(*T[i])[j] for i in y) for j in range(7))
    assert all(v.denominator==1 for v in target)
    records.append([ra,rb,tuple(map(int,target)),121])
assert len(records)==4959
for k,c in enumerate(polys):
    lo,hi=bounds(c)
    for rec in records:
        ra,rb,target,lower=rec
        if lower>149:continue
        val=sum(a*b for a,b in zip(c,target))
        def valid(n):
            sx=n-ra;sy=n-rb
            return lo[sy]-hi[sx]<=val<=hi[sy]-lo[sx]
        if valid(lower):continue
        if not valid(149):rec[3]=150;continue
        l,h=lower+1,149
        while l<h:
            m=(l+h)//2
            if valid(m):h=m
            else:l=m+1
        rec[3]=l
    if k in (5,len(polys)-1):
        print('polynomials',k+1,'remaining pairs',sum(rec[3]<=149 for rec in records),'remaining pair/rank combinations',sum(150-rec[3] for rec in records))
