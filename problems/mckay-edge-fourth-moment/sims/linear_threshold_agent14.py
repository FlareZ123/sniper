#!/usr/bin/env python3
"""Exact combinatorial and rational checks for the linear McKay threshold."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations
from math import comb, factorial
from random import Random

def partitions(n):
    def extend(a, top):
        if len(a) == n:
            yield tuple(a)
            return
        for x in range(top+2):
            yield from extend(a+[x], max(top, x))
    yield from extend([0], 0)

def partition_counts():
    all_valid = Counter()
    distinct = Counter()
    profiles = Counter()
    for a in partitions(8):
        es = [tuple(sorted(a[i:i+2])) for i in range(0,8,2)]
        if any(u == v for u,v in es):
            continue
        v = max(a)+1
        all_valid[v] += 1
        if len(set(es)) != 4:
            continue
        distinct[v] += 1
        ds = Counter(x for e in es for x in e)
        profiles[v, tuple(sorted(ds.values(), reverse=True))] += 1
    assert [all_valid[v] for v in range(2,9)] == [8,208,652,576,188,24,1]
    assert [distinct[v] for v in range(4,9)] == [240,432,176,24,1]
    assert profiles == Counter({
        (4,(2,2,2,2)):48, (4,(3,2,2,1)):192,
        (5,(4,1,1,1,1)):16, (5,(3,2,1,1,1)):192,
        (5,(2,2,2,1,1)):224,
        (6,(3,1,1,1,1,1)):32, (6,(2,2,1,1,1,1)):144,
        (7,(2,1,1,1,1,1,1)):24,
        (8,(1,1,1,1,1,1,1,1)):1})
    return all_valid, distinct

def constants():
    d,a = partition_counts()
    c = [[0]*9 for _ in range(9)]
    c[0][0]=1
    for n in range(1,9):
        for j in range(1,n+1):
            c[n][j]=c[n-1][j-1]+(n-1)*c[n-1][j]
        assert sum(c[n])==factorial(n)
    t=F(1,16); p=t*t
    g=[0,0,2,4*t,6*p,6*p,8*p,4*p*p,16*p*p]
    coll = sum(a[v]*sum(c[v][j]*p**(v-j)*g[j] for j in range(2,v)) for v in range(4,9))/(16*p)
    main=1+64*t+130*p
    KJ=main+coll
    KQ=sum(d[v]*sum(c[v][j]*p**(v-j)*g[j] for j in range(2,v+1)) for v in range(2,9))/16
    assert KJ<42 and KQ<8
    linear=1+4*t+14*p+12*p*t+24*p*p+8*p*p*t+9*p**3
    assert linear<2
    assert 4+10*p<5 and 4+12*p<5
    assert 1+4*p<3 and 2+4*p<3
    assert 2*F(3,2)+6*F(3,2)*p+4*F(3,2)*p*t+3*F(3,2)+3*F(3,2)*t<8
    assert F(49,10)**2>24 and F(7,4)**2>3
    assert 3*(F(49,10)+F(7,4))<20
    assert 3*(12+F(3,2))<41
    assert (15+3*F(7,4)+2)*t<2
    assert 4*71*F(7,4)*t<32
    assert 2*(1+3*p)**2+F(9,4)<5
    assert (1+3*p)**2/2+F(9,4)+18*p+9*p*p<3
    assert 42*5+33==243 and 42*3+32+33==191
    assert 1-247*p==F(9,256)
    print('endpoint partitions: 4140; exact coefficient/constant bounds PASS')
    print('KJ < 42; KQ < 8; final margin 9/256')

def e4_ordered(values):
    s=[0]+[sum(x**j for x in values) for j in range(1,5)]
    return s[1]**4-6*s[1]**2*s[2]+3*s[2]**2+8*s[1]*s[3]-6*s[4]

def e3_ordered(values):
    a=sum(values); b=sum(x*x for x in values); c=sum(x**3 for x in values)
    return a**3-3*a*b+2*c

def binom(n,k):
    return comb(n,k) if 0<=k<=n else 0

def identities():
    rng=Random(506044)
    ncases=0; ecases=0
    for n in range(5,10):
        es=list(combinations(range(n),2))
        for rep in range(3):
            x={e:rng.randrange(-3,4) for e in es}
            S=sum(t*t for t in x.values()); P=sum(t**4 for t in x.values()); L=sum(x.values())
            rows=[sum(x[e] for e in es if i in e) for i in range(n)]
            R=sum(t*t for t in rows)
            for k in range(3,n-1):
                N=comb(n-2,k-2); p=F(k-2,n-2); s=p*F(k-3,n-3)
                A0=(p-s)*R+s*L*L-(2*p-s)*S
                D=S*S-P
                U=sum(x[e]**2*sum((rows[i]-(x[e] if i in e else 0))**2 for i in range(n)) for e in es)
                V=sum(x[e]**2*(L-x[e])**2 for e in es)
                F2=Q4=J=R22=R211=0
                for W in combinations(range(n),k):
                    we=list(combinations(W,2)); vals=[x[e] for e in we]; f=sum(vals)
                    F2+=f*f; Q4+=f**4; J+=e4_ordered(vals)
                    R22+=6*sum(x[e]**2*x[g]**2 for e,g in combinations(we,2))
                    R211+=6*sum(x[e]**2*((f-x[e])**2-sum(x[g]**2 for g in we if g!=e)) for e in we)
                assert F(F2,N)==S+A0
                assert F(F2,N)**2-F(Q4,N)==A0*A0+(1-4*p+2*s)*D+2*(p-s)*U+2*s*V-F(R22+R211+J,N)
                J2=0
                for ee in combinations(es,4):
                    v=len(set().union(*ee))
                    prod=1
                    for e in ee:prod*=x[e]
                    J2+=24*binom(n-v,k-v)*prod
                assert J==J2
                a=max(es,key=lambda e:abs(x[e])); av=x[a]
                y=dict(x);y[a]=0
                Jy=0; cross=0
                for W in combinations(range(n),k):
                    we=list(combinations(W,2)); vals=[y[e] for e in we]
                    Jy+=e4_ordered(vals)
                    if not set(a)<=set(W):continue
                    ep=[y[e] for e in we if set(a)&set(e) and e!=a]
                    quad=[y[e] for e in we if not set(a)&set(e)]
                    la=sum(ep);ba=sum(quad)
                    t0=e3_ordered(ep)
                    t1=3*ba*(la*la-sum(z*z for z in ep))
                    t2=3*la*(ba*ba-sum(z*z for z in quad))
                    t3=e3_ordered(quad)
                    assert t0+t1+t2+t3==e3_ordered(vals)
                    cross+=t0+t1+t2+t3
                    ecases+=1
                assert J==Jy+4*av*cross
                ncases+=1
    print('exact signed gap/support expansion cases',ncases,'conditional triple split cases',ecases,'PASS')

if __name__=='__main__':
    constants()
    identities()
