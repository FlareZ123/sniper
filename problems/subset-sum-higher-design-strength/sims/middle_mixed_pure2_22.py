#!/usr/bin/env python3
"""Pure-2-primary direction, noncyclic Sylow-2, nontrivial odd factor.
Checks literal middle DP independently, audits finite_singleton22.cpp log.
Usage: python middle_mixed_pure2_22.py [singleton22_positive.log]
"""
from math import gcd, prod, comb
from functools import lru_cache
import sys

@lru_cache(None)
def divisors(n):
    return tuple(i for i in range(1,n+1) if n%i==0)

def groups(n,lo=1):
    if n==1:
        yield ()
    for d in divisors(n):
        if d>=2 and d%lo==0:
            for rest in groups(n//d,d):
                yield (d,)+rest

def table(ds):
    n=prod(ds);rad=[prod(ds[:i]) for i in range(len(ds))]
    coords=[tuple(x//r%d for r,d in zip(rad,ds)) for x in range(n)]
    def mul(x,m):return sum(r*((c*m)%d) for r,c,d in zip(rad,coords[x],ds))
    def add(x,y):return sum(r*((c+b)%d) for r,c,b,d in zip(rad,coords[x],coords[y],ds))
    return n,mul,add,{mul(x,2) for x in range(n)}

def dirs(ds):
    out=[0];i=0
    while i<len(ds):
        d=ds[i];j=i+1
        while j<len(ds) and ds[j]==d:j+=1
        rad=prod(ds[:i]);out=[a+(g*rad if g<d else 0) for a in out for g in divisors(d)];i=j
    return out

def split(n):
    P=n&-n;return P,n//P

def valid(ds):
    n=prod(ds);P,O=split(n)
    return P>=8 and O>1 and prod(gcd(d,2) for d in ds)>=4

def candidate(ds,a,x,mul):
    P,O=split(prod(ds))
    return mul(x,2) in {mul(a,t) for t in range(1,P,2)}

def literal_dp():
    profiles=positive=0
    for n in (24,40,48,56,72):
        for ds in groups(n):
            if not valid(ds):continue
            n,mul,add,H=table(ds);P,O=split(n);k=n//2-1
            plus=[[add(x,y) for y in range(n)] for x in range(n)]
            for a in H-{0}:
                if mul(a,P)!=0:continue
                U=[y for y in range(n) if y not in (0,a)]
                D=[[0]*n for _ in range(k+1)];D[0][0]=1
                for y in U:
                    for j in range(k,0,-1):
                        for x,c in enumerate(D[j-1]):
                            if c:D[j][plus[x][y]]+=c
                assert sum(D[k])==comb(n-2,k)
                for x in range(n):
                    def inc(y):
                        total=0;z=x;neg=mul(y,-1)
                        for j in range(1,k+1):
                            z=plus[z][neg];total+=(-1)**(j-1)*D[k-j][z]
                        return total
                    actual=D[k][x]>0 and all(2*inc(y)==D[k][x] for y in U)
                    pred=candidate(ds,a,x,mul)
                    assert actual==pred,(ds,a,x,actual,pred,D[k][x])
                    profiles+=1;positive+=actual
    print('independent DP PASS:',profiles,'profiles,',positive,'positives')

def audit(path):
    observed=set()
    for line in open(path):
        f=dict(w.split('=',1) for w in line.split()[1:]);ds=tuple(map(int,f['group'].strip(',').split(',')))
        if f['middle']!='1' or not valid(ds):continue
        n,mul,add,H=table(ds);P,O=split(n);a=int(f['a']);x=int(f['x'])
        if mul(a,P)==0:observed.add((ds,a,x))
    expected=set();profiles=0;direction_count=0;group_count=0
    for n in range(24,511,4):
        for ds in groups(n):
            if not valid(ds):continue
            n,mul,add,H=table(ds);P,O=split(n);group_count+=1
            for a in dirs(ds):
                if a==0 or a not in H or mul(a,P)!=0:continue
                direction_count+=1
                odd={mul(a,t) for t in range(1,P,2)}
                for x in range(n):
                    profiles+=1
                    if mul(x,2) in odd:expected.add((ds,a,x))
    assert observed==expected,(len(observed),len(expected),list(observed-expected)[:10],list(expected-observed)[:10])
    print('prior scan audit PASS:',group_count,'groups,',direction_count,'directions,',profiles,'profiles,',len(expected),'positives')

def inequalities():
    checked=0
    for L in range(2,202,2):
        A=comb(2*L-2,L-1);B=2*comb(L-2,L//2-1)
        assert A>=B*(L-1) and (L==2 or A>B*(L-1))
        checked+=1
    assert 12*(3*2**12+2*2**8+4*2**6+6*2**4+8*2**2)<comb(22,11)
    for n in range(32,1000,2):
        assert 2**(n//2-2)>n*(n-1)*(n//2)
    print('ratio and positivity corroboration PASS:',checked,'even ratios')

if __name__=='__main__':
    inequalities();literal_dp()
    if len(sys.argv)>1:audit(sys.argv[1])
