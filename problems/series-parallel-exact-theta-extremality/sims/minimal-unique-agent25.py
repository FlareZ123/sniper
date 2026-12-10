"""Exact TTSP dynamic programming and Schur certificate, no floating point."""
from collections import defaultdict, Counter
from functools import lru_cache
from math import gcd
from functools import reduce

ZERO=(0,); ONE=(1,); F=(-1,3,-2,1)

def trim(p):
    p=list(p)
    while len(p)>1 and p[-1]==0:p.pop()
    return tuple(p)
def add(*ps):
    a=[0]*max(map(len,ps))
    for p in ps:
        for i,x in enumerate(p): a[i]+=x
    return trim(a)
@lru_cache(maxsize=None)
def mul(p,q):
    a=[0]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q):a[i+j]+=x*y
    return trim(a)
def y(p):return (0,)+p if p!=ZERO else ZERO

def series(a,b,c,d):
    bd=mul(b,d)
    return add(mul(a,c),y(bd)),add(mul(a,d),mul(b,c),y(bd),tuple(-x for x in bd))
def parallel(a,b,c,d):return mul(a,c),mul(b,d)

def monic_div(p,f):
    if len(p)<len(f):return ZERO,p
    r=list(p);q=[0]*(len(p)-len(f)+1)
    for i in reversed(range(len(q))):
        q[i]=r[i+len(f)-1]
        for j,c in enumerate(f):r[i+j]-=q[i]*c
    return trim(q),trim(r)
def strip(p):
    count=0
    while True:
        q,r=monic_div(p,F)
        if r!=ZERO:return p,count
        p=q;count+=1

def schur(p,num,den):
    n=len(p)-1
    p=[c*num**i*den**(n-i) for i,c in enumerate(p)]
    while len(p)>1:
        a,c=p[-1],p[0]
        if abs(a)<=abs(c):return False
        p=[a*p[i]-c*p[-1-i] for i in range(1,len(p))]
        g=reduce(gcd,p)
        p=[x//g for x in p]
    return p[0]!=0

def enumerate_states(N,M=None):
    if M is None: M=3*N//2
    D=[set() for _ in range(M+1)]
    D[1].add((2,1,1,True,ZERO,ONE))
    for m in range(2,M+1):
        dm=D[m]
        for i in range(1,m//2+1):
            j=m-i
            for n1,l1,r1,e1,a,b in D[i]:
                for n2,l2,r2,e2,c,d in D[j]:
                    n=n1+n2-1
                    if n<=N and r1+l2<=3:
                        A,B=series(a,b,c,d)
                        dm.add((n,l1,r2,False,A,B))
                        dm.add((n,r2,l1,False,A,B))
                    n-=1
                    if n<=N and l1+l2<=3 and r1+r2<=3 and not(e1 and e2):
                        A,B=parallel(a,b,c,d)
                        dm.add((n,l1+l2,r1+r2,e1 or e2,A,B))
    return D

def compositions(total,k):
    if k==1:
        yield (total,)
    else:
        for i in range(1,total-k+2):
            for tail in compositions(total-i,k-1):yield (i,)+tail

def s(p,q):return series(*p,*q)
def par(p,q):return parallel(*p,*q)
def chain(*ps):return reduce(s,ps)
def pol(p):return add(p[0],y(p[1]))
paths={1:(ZERO,ONE)}
for i in range(2,8):paths[i]=s(paths[i-1],paths[1])
# Target normalized chromatic polynomial from the 3 diamonds, 3 links.
TARGET=(0,1,-7,19,-27,27,-26,23,-17,10,-4,1)

# Ring core: pairs at (0,1), (3,4), (6,7), links at 2,5,8.
def ring(p):
    return par(par(p[0],p[1]),chain(p[8],par(p[6],p[7]),p[5],par(p[3],p[4]),p[2]))
# Nested theta core: three parallel branches between x,y: direct at 0;
# branch x-u-v-y has edges 1, pair 2,3, edge 4; branch x-s-t-y edges 5, pair 6,7, edge 8.
def nested(p):
    return par(p[0],par(chain(p[1],par(p[2],p[3]),p[4]),chain(p[5],par(p[6],p[7]),p[8])))


if __name__=='__main__':
    D=enumerate_states(12)
    assert [len(d) for d in D]==[0,1,1,2,5,13,28,55,109,212,403,747,1388,2433,2991,1682,281,5,0]
    allpol={add(a,y(b)) for d in D for n,l,r,e,a,b in d if e}
    small={add(a,y(b)) for d in D for n,l,r,e,a,b in d if e and n<=11}
    assert (len(allpol),len(small))==(323,182)
    # Compare every residual root with rho(K2,3) using f(1/R^2)>0.
    R=(381,250)
    a,b=R[1]**2,R[0]**2
    assert a**3-2*a*a*b+3*a*b*b-b**3>0
    assert all(schur(strip(p)[0],*R) for p in small)
    failures=[]
    for m,d in enumerate(D):
        ps={add(a,y(b)) for n,l,r,e,a,b in d if e and n==12}
        failures += [(m,p) for p in ps if not schur(strip(p)[0],*R)]
    assert failures==[(15,TARGET)]
    print('TTSP census PASS; unique exceptional polynomial at n=12, m=15')
    E=enumerate_states(16,15)
    assert [len(d) for d in E]==[0,1,1,2,5,13,28,55,109,212,403,747,1389,2539,4634,8396]
    edge_failures=[]
    for m,d in enumerate(E):
        ps={(n,add(a,y(b))) for n,l,r,e,a,b in d if e}
        edge_failures += [(m,n,p) for n,p in ps if not schur(strip(p)[0],*R)]
    assert edge_failures==[(15,12,TARGET)]
    print('Edge census PASS; unique exceptional polynomial for m<=15')
    for name,fn,pairs,expected,expected_count in [
        ('ring',ring,[(0,1),(3,4),(6,7)],[(2,2,1,2,2,1,2,2,1)],833),
        ('nested',nested,[(2,3),(6,7)],[],1365)]:
        checked=0; matches=[]
        for L in compositions(15,9):
            if any(L[i]==L[j]==1 for i,j in pairs):continue
            checked+=1
            if pol(fn([paths[l] for l in L]))==TARGET:matches.append(L)
        assert checked==expected_count and matches==expected
        print(name,checked,'matches',matches)
