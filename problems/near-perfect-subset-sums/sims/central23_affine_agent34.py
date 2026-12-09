#!/usr/bin/env python3
"""Direct C16 incidence sieve for the exceptional C45 profile at r=23."""
from itertools import combinations
from math import comb, isqrt
from central_parity_driver_agent34 import DP, diag

n=[1]*45;n[0]=2
for x in (3,6,12,24):n[x]=0
for x in (21,33,39,42):n[x]=2
r=23;d=45;N=comb(46,23);K=N//d
assert sum(n)==46 and N%(16*d)==0 and N%(32*d)!=0
assert next(j for j in range(r+1) if comb(46-j,23-j)%2)==15
assert [b for b in range(r+1) if comb(b,15)%2]==[15]
I=[i for i in range(d) if n[i]]
P=DP(n,r);assert P[r]==[K]*d
D=[]
for x in I:
    E=[1]+[0]*(d-1)
    for k in range(1,r):E=[P[k][y]-E[(y-x)%d] for y in range(d)]
    D.append([E[(y-x)%d] for y in range(d)])
D=list(map(list,zip(*D)))
q=16;ds,R,C=diag(D,2,q)
assert ds==[1]*12+[2]*9+[8]*2
h=[K//16*sum(range(16))%q]*d
v=[sum(a*b for a,b in zip(row,h))%q for row in R]
assert all(v[i]%(ds[i] if i<len(ds) else q)==0 for i in range(d))
x=[v[i]//ds[i] if i<len(ds) else 0 for i in range(len(I))]
assert all((ds[i]*x[i] if i<len(ds) else 0)%q==v0 for i,v0 in enumerate(v))
base=sum((sum(a*b for a,b in zip(row,x))%2)<<i for i,row in enumerate(C))
basis=[sum((row[j]%2)<<i for i,row in enumerate(C)) for j in range(len(ds),len(I))]
A=[base]
for b in basis:A += [a^b for a in A]
assert len(A)==len(set(A))==2**18
B=15;doubles=sum(1<<i for i,x in enumerate(I) if n[x]==2)
roots=[]
for p,w in [(181,4),(271,24),(541,7)]:
    assert all(p%q for q in range(2,isqrt(p)+1))
    assert pow(w,90,p)==1 and all(pow(w,90//q,p)!=1 for q in (2,3,5))
    roots.append((p,[pow(w,x,p) for x in range(90)]))
def check(b,p,ws):
    f=[1]+[0]*r;t=0
    for i,x in enumerate(I):
        y=x+d*(x%2)
        for count,w in [(n[x]-b[i],ws[y]),(b[i],ws[(y+d)%90])]:
            for _ in range(count):
                t+=1
                for k in range(min(t,r),0,-1):f[k]=(f[k]+w*f[k-1])%p
    assert t==46
    return f[r]==0
supports=splits=0;surv=[0]*3
for a in A:
    t=B-a.bit_count()
    if t<0 or t%2:continue
    avail=[i for i in range(len(I)) if (doubles&~a)>>i&1]
    if t//2>len(avail):continue
    supports+=1
    for z in combinations(avail,t//2):
        b=[(a>>i)&1 for i in range(len(I))]
        for i in z:b[i]+=2
        assert sum(b)==15 and all(0<=c<=n[x] for c,x in zip(b,I))
        splits+=1
        for j,(p,ws) in enumerate(roots):
            if not check(b,p,ws):break
            surv[j]+=1
assert (supports,splits,surv)==(23656,40524,[228,1,0]),(supports,splits,surv)
print('PASS: C45 exceptional profile; C16 parity space dimension 18; supports',supports,'splits',splits,'C90 root survivors',surv)
