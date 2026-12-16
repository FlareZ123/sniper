#!/usr/bin/env python3
"""All mixed groups with noncyclic Sylow-2, a in 2G, odd middle.
Independent subset DP, optional audit of finite_singleton22.cpp 510 14 1.
"""
from math import gcd,prod,comb
from functools import lru_cache
import sys
from middle_mixed_pure2_22 import groups,dirs,table,split

def prime_power(m):
    for p in range(3,m+1,2):
        if m%p==0:
            t=m
            while t%p==0:t//=p
            return p if t==1 else 0
    return 0

def predset(ds,a,mul,add):
    n=prod(ds);N,m=split(n)
    odd={mul(a,t*m) for t in range(1,N,2)}
    primary={x for x in range(n) if mul(x,2*m) in odd and mul(add(mul(x,2),a),N)==0}
    p=prime_power(m) if N==4 and ds[-1]%m==0 else 0
    extra=set()
    if p:
        D=next(t for t in range(1,m+1) if mul(a,t)==0)
        extra={mul(a,s) for s in range(D) if (2*s+1)%(D//p)==0}
    return primary,extra

def valid(ds):
    return split(prod(ds))[1]>1 and prod(gcd(d,2) for d in ds)>=4

@lru_cache(None)
def tb(ds):return table(ds)

def independent():
    profiles=positive=extra_count=0;min12=None
    for n in (12,20,24,28,36,40,48,60,72):
        for ds in groups(n):
            if not valid(ds):continue
            n,mul,add,H=tb(ds);k=n//2-1
            plus=[[add(x,y) for y in range(n)] for x in range(n)]
            for a in H-{0}:
                U=[y for y in range(n) if y not in (0,a)]
                D=[[0]*n for _ in range(k+1)];D[0][0]=1
                for y in U:
                    for j in range(k,0,-1):
                        for x,c in enumerate(D[j-1]):
                            if c:D[j][plus[x][y]]+=c
                assert sum(D[k])==comb(n-2,k)
                primary,extra=predset(ds,a,mul,add)
                for x in range(n):
                    def inc(y):
                        total=0;z=x;neg=mul(y,-1)
                        for j in range(1,k+1):
                            z=plus[z][neg];total+=(-1)**(j-1)*D[k-j][z]
                        return total
                    actual=D[k][x]>0 and all(2*inc(y)==D[k][x] for y in U)
                    pred=x in primary or x in extra
                    assert actual==pred,(ds,a,x,actual,pred,D[k][x])
                    if n==12 and pred:min12=D[k][x] if min12 is None else min(min12,D[k][x])
                    profiles+=1;positive+=actual;extra_count+=actual and x not in primary
    print('independent DP PASS:',profiles,'profiles,',positive,'positives,',extra_count,'noncomplement exceptional profiles; n=12 minimum positive B:',min12)

def audit(path):
    observed=set()
    for line in open(path):
        f=dict(w.split('=',1) for w in line.split()[1:]);ds=tuple(map(int,f['group'].strip(',').split(',')))
        if f['middle']!='1' or not valid(ds):continue
        observed.add((ds,int(f['a']),int(f['x'])))
    expected=set();profiles=extra_count=ng=nd=0
    for n in range(16,511,4):
        for ds in groups(n):
            if not valid(ds):continue
            n,mul,add,H=tb(ds);ng+=1
            for a in dirs(ds):
                if a==0 or a not in H:continue
                nd+=1;primary,extra=predset(ds,a,mul,add);profiles+=n
                expected.update((ds,a,x) for x in primary|extra)
                extra_count+=len(extra-primary)
    assert observed==expected,(len(observed),len(expected),list(observed-expected)[:10],list(expected-observed)[:10])
    print('prior scan audit PASS:',ng,'groups,',nd,'directions,',profiles,'profiles,',len(expected),'positives,',extra_count,'noncomplement exceptional profiles')

def scalar_checks():
    assert 10*(3*2**10+4*2**4+12*2**2)<comb(18,9)
    assert 12*(7*2**12+2*2**8+14*2**4)<comb(22,11)
    assert 12*(3*2**12+2*2**8+4*2**6+6*2**4+8*2**2)<comb(22,11)
    assert 14*(3*2**14+6*2**4+18*2**2)<comb(26,13)
    cells=0
    for p in (3,5,7,11,13,17):
        for j in range(1,4):
            D=p**j;g=p**(j-1);s0=(D-g)//2;v=s0
            for s in range(D):
                if s and s%g==0:v-=g
                assert v==s0-g*(s//g)
                assert (v==0)==(s//g==(p-1)//2)
                cells+=1
    print('scalar checks PASS:',cells,'prime-power sawtooth values')

if __name__=='__main__':
    scalar_checks();independent()
    if len(sys.argv)>1:audit(sys.argv[1])
