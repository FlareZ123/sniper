#!/usr/bin/env python3
"""Exact diagnostics of the all-margin dominated-extra-ray family.
The density theorem is analytic; this is a finite integer test, not a proof.
"""
from itertools import combinations
from math import gcd
from random import Random
import argparse
from collections import Counter


def weight(p):
    return sum(max(0,x) for x in p)


def eval_ray(rows,a,b):
    return tuple(a*x+b*y for x,y in rows)


def saturated(rows):
    d=0
    for (a,b),(c,e) in combinations(rows,2):
        d=gcd(d,a*e-b*c)
    return d==1


def active_rays(rows,h):
    (a,b),(c,d)=max(combinations(rows,2),key=lambda p:abs(p[0][0]*p[1][1]-p[0][1]*p[1][0]))
    det=abs(a*d-b*c)
    assert det
    A=h*(abs(b)+abs(d))//det
    B=h*(abs(a)+abs(c))//det
    out=[]
    for i in range(-A,A+1):
        for j in range(0,B+1):
            if j==0 and i<=0:continue
            if gcd(i,j)!=1:continue
            z=eval_ray(rows,i,j)
            if weight(z)<=h:out.append(((i,j),z))
    return out


def generic(ar):
    return all(all(col) and len({abs(x) for x in col})==len(col) for col in zip(*(p for _,p in ar)))


def corners(ar,i):
    cs={r:tuple(max(0,-x if p[i]>0 else x) for x in p) for r,p in ar}
    return {r for r,c in cs.items() if not any(r!=s and all(x<=y for x,y in zip(d,c)) for s,d in cs.items())}


def small_e(a,b,m):
    P,N=a-1,b-1
    assert P>=0 and N>=0 and P+N>=m
    for j in range(m+1):
        n=m-j
        if (j==0)!=(P==0) or (n==0)!=(N==0):continue
        if j>P or n>N:continue
        e=([1]*(j-1)+[P-j+1] if j else [])+([-1]*(n-1)+[-(N-n+1)] if n else [])
        assert len(e)==m and sum(e)==a-b and all(e)
        idx=next(i for i,x in enumerate(e) if abs(x)==1)
        e[0],e[idx]=e[idx],e[0]
        return e
    raise AssertionError((a,b,m))


def family(k,h,a,b,rng,small=False):
    m=k-2;r=m-1;s=h-a;t=h-b;g=h-a-b
    assert 1<=b<=a and a+b>=k and g>=3 and s>=h//10
    den=1000*k
    if small:
        c=d=1;e=small_e(a,b,m)
    else:
        c=rng.randint(1,max(1,min(a,g)//den));d=rng.randint(1,max(1,min(b,g)//den))
        if gcd(c,d)!=1:return None
        E=a-b-c+d;rad=max(1,a//den)
        e=[E//m+rng.randint(-rad,rad) for _ in range(r)]
        e.append(E-sum(e))
        # Avoid rounding violations at very small integer margins by a direct check.
        if sum(max(0,x) for x in e)>a-c or sum(max(0,-x) for x in e)>b-d:return None
    A=[(s-d)//m+rng.randint(-max(1,h//den),max(1,h//den)) for _ in range(r)]
    A.append(s-d-sum(A))
    B=[x+y for x,y in zip(A,e)]
    assert min(A+B)>0
    return [(s,c),(-d,-t)]+[(-x,y) for x,y in zip(A,B)]


def check(rows,h,a,b):
    k=len(rows);s=h-a;t=h-b;g=h-a-b
    u=eval_ray(rows,1,0);v=eval_ray(rows,0,1)
    assert sum(u)==sum(v)==0
    assert weight(u)==s and weight(v)==t
    assert weight(eval_ray(rows,1,1))<=h and weight(eval_ray(rows,-1,1))>h
    assert weight(eval_ray(rows,1,1))>t
    if not saturated(rows):return False
    ar=active_rays(rows,h)
    assert all(weight(z)>=s for _,z in ar)
    assert all(weight(z)>=t for r,z in ar if r!=(1,0))
    if not generic(ar):return False
    assert len(ar)>=3
    assert a+b>=k and b>=1 and g>=3
    for i in range(k):
        assert corners(ar,i)=={(1,0),(0,1)},(rows,h,a,b,i,ar)
        p,q=[tuple(max(0,-x if z[i]>0 else x) for x in z) for z in (u,v)]
        assert sum(max(x,y) for x,y in zip(p,q))>h
    return True


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--trials',type=int,default=2000);parser.add_argument('--seed',type=int,default=89);args=parser.parse_args();rng=Random(args.seed)
    counts=Counter()
    for k in range(5,13):
        for a in range(1,3*k+1):
            for b in range(1,a+1):
                if a+b<k:continue
                for _ in range(20):
                    h=rng.randint(30000,50000)
                    rows=family(k,h,a,b,rng,small=True)
                    if check(rows,h,a,b):
                        counts['small-offset pairs realized']+=1
                        if a+b==k:counts['exact a+b=k boundary']+=1
                        break
                else:raise AssertionError(('small family failed',k,a,b))
        for _ in range(args.trials):
            h=rng.randint(100000,1000000)
            mode=rng.randrange(4)
            if mode==0:
                g=rng.choice([3,4,5,rng.randint(3,h//10)])
                a=rng.randint((h-g+1)//2,9*h//10);b=h-g-a
            elif mode==1:
                a=rng.randint(k,h//10);b=rng.randint(1,a)
            elif mode==2:
                a=rng.randint(k,9*h//10);b=rng.choice([1,2,3,rng.randint(1,min(a,h-a-3))])
            else:
                a=rng.randint(k,9*h//10);b=rng.randint(1,min(a,h-a-3))
            if not (1<=b<=a and a+b>=k and h-a-b>=3):continue
            counts['valid random margins']+=1
            rows=family(k,h,a,b,rng,small=(a<1000*k))
            if rows is None:continue
            counts['constructed random matrices']+=1
            if check(rows,h,a,b):
                counts['generic saturated random matrices']+=1
                counts['mode '+str(mode)]+=1
                if h-a-b==3:counts['gap g=3']+=1
                if b==1:counts['offset b=1']+=1
                if a<=h//10:counts['near-full a<=h/10']+=1
    assert counts['exact a+b=k boundary'] and counts['gap g=3'] and counts['offset b=1']
    for key in sorted(counts):print(key+':',counts[key])
if __name__=='__main__':main()
