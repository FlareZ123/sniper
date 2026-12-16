"""Independent small-degree replay, integer primitive Sturm chains.
Uses independent.py for basic binomial and exact KK arithmetic.
"""
from independent import kk,lower
from math import comb,gcd
from fractions import Fraction as Q
from functools import reduce,lru_cache
import sys

def primitive(p):
    p=list(p)
    while p and not p[0]:p.pop(0)
    if not p:return ()
    g=reduce(gcd,p,0)
    return tuple(x//g for x in p)

def remainder(a,b):
    a=tuple(a)
    while a and len(a)>=len(b):
        n=abs(b[0]);c=a[0]*(1 if b[0]>0 else -1)
        a=primitive([n*v-c*(b[j] if j<len(b) else 0) for j,v in enumerate(a)])
    return a

def sign(x):return 1 if x>0 else -1

def variations(s):return sum(x!=y for x,y in zip(s,s[1:]))

@lru_cache(maxsize=100000)
def all_distinct_real(p):
    p=primitive(p);d=len(p)-1
    if d<=1:return True
    q=primitive([p[j]*(d-j) for j in range(d)])
    chain=[p,q]
    while len(chain[-1])>1:
        r=remainder(chain[-2],chain[-1])
        if not r:return False
        chain.append(tuple(-v for v in r))
    plus=[sign(v[0]) for v in chain]
    minus=[sign(v[0])*(-1)**(len(v)-1) for v in chain]
    return variations(minus)-variations(plus)==d

def scan(d):
    B=[comb(d,j) for j in range(d+1)]
    T=17719*d//10000+1 if d>=5 else d
    mins=[1]+[lower(d,j,B[j],T) for j in range(1,d)]+[1]
    stats=[0,0,0,0]
    def derivative(j,tail):return tuple(comb(j+r,j)*tail[r] for r in range(len(tail)-1,-1,-1))
    def back(j,tail):
        stats[2]+=1
        if j==0:
            stats[3]+=1;print('BAD',tail,flush=True);return True
        x,y=tail[:2]
        hi=x*x*B[j-1]*B[j+1]//(y*B[j]**2)
        if j==1:hi=min(hi,1)
        for v in range(mins[j-1],hi+1):
            c=(v,)+tail
            if all_distinct_real(derivative(j-1,c)) and back(j-1,c):return True
        return False
    def forward(i,j,tail):
        if j==d:
            if tail[-1]==1 and tail[-2]<T:return False
            if all_distinct_real(derivative(i,tail)):
                stats[1]+=1;return back(i,tail)
            return False
        x,y=tail[-2:]
        hi=y*y*B[j-1]*B[j+1]//(x*B[j]**2)
        for v in range(mins[j+1],hi+1):
            if v**(d-j)*B[j]**(d-j-1) < y**(d-j-1)*B[j+1]**(d-j):continue
            if forward(i,j+1,tail+(v,)):return True
        return False
    for i in range(2,d):
        k=d-i;q=Q(k,i)*sum((Q(1,k+j) for j in range(1,i+1)),Q(0));t=1-q
        cap=(2*t.denominator-1)//t.numerator
        for m in range(d,d+cap):
            for a in range(max(mins[i],comb(m,i)),comb(m+1,i)):
                b=max(kk(a,i)+1,mins[i+1]);A=Q(a,B[i]);r=Q((i+1)*b,k*a)
                while r**i<=A and r**(i-1)<=A*Q(d,T):
                    stats[0]+=1
                    if forward(i,i+1,(a,b)):return stats
                    b+=1;r=Q((i+1)*b,k*a)
    return stats

if __name__=='__main__':
    for d in range(int(sys.argv[1]),int(sys.argv[2])+1):
        stats=scan(d);print(d,stats,flush=True)
        if stats[-1]:raise SystemExit(1)
