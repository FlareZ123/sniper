#!/usr/bin/env python3
"""Exact rational checker for reflected nonvertical segment primal certificates.
Standard library only. Reconstructs every weight and verifies both marginals.
This variant admits cap=1; feasibility at cap=1 is not strict feasibility.
"""
from fractions import Fraction as F
from collections import defaultdict
from math import gcd,lcm
import argparse,json
def eliminate(eqs,n):
    def primitive(d):
        d={j:v for j,v in d.items() if v}
        if not any(j!=n for j in d):
            assert not d,('inconsistent',d);return None
        g=gcd(*d.values());g=-g if d[min(d)]<0 else g
        return {j:v//g for j,v in d.items()}
    rows={};cols=defaultdict(set);keys={};seq=0
    def insert(d):
        nonlocal seq
        d=primitive(d)
        if d is None:return
        key=tuple(sorted(d.items()))
        if key in keys:return
        i=seq;seq+=1;rows[i]=d;keys[key]=i
        for j in d:
            if j!=n:cols[j].add(i)
    def remove(i):
        row=rows.pop(i);keys.pop(tuple(sorted(row.items())))
        for j in row:
            if j!=n:cols[j].remove(i)
        return row
    for d in eqs:
        l=lcm(*(v.denominator for v in d.values()))
        insert({j:int(v*l) for j,v in d.items()})
    piv=[];free=set(range(n))
    while rows:
        i,j=min(((i,j) for i,row in rows.items() for j in row if j!=n),key=lambda p:((len(rows[p[0]])-1)*(len(cols[p[1]])-1),len(rows[p[0]]),len(cols[p[1]]),p[1],p[0]))
        p=remove(i);v=p[j];free.remove(j);piv.append((j,p));affected=list(cols[j])
        for ii in affected:
            r=remove(ii);w=r[j];g=gcd(v,w);a=v//g;b=w//g
            rr={k:a*z for k,z in r.items() if k!=j}
            for k,z in p.items():
                if k!=j:rr[k]=rr.get(k,0)-b*z
            insert(rr)
    assert not free,('nonunique system',free)
    z={}
    for j,row in reversed(piv):z[j]=(F(row.get(n,0))-sum(v*z[k] for k,v in row.items() if k not in (j,n)))/row[j]
    return z



def rows(M,support):
    P=[defaultdict(F) for _ in range(M//2)]
    Q=[defaultdict(F) for _ in range(M//3+1)]
    for w,(k,a,b,h,v) in enumerate(support):
        assert all(type(x) is int for x in (k,a,b,h,v)) and 4<=k<=9 and h>0
        for aa,bb in ((a,b),(a+h,b+v)):
            assert 0<=bb<=aa and bb+(k-1)*aa<=M<=bb+k*aa
        for aa in range(a,a+h):Q[aa][w]=F(1)
        for j in range(k):
            l=b+j*a;r=l+v+j*h
            assert l!=r
            l,r=sorted((l,r))
            for x in range(l,r):
                P[min(x,M-1-x)][w]+=F(h,2*(r-l))
    return P,Q
def replay(data):
    M=data['M'];cap=F(data['cap']);support=[tuple(c) for c in data['support']]
    assert type(M) is int and M>0 and M%2==0 and 0<cap<=1 and len(set(support))==len(support)
    P,Q=rows(M,support);n=len(support)
    eq=[{**r,n:F(1)} for r in P]+[{**Q[i],n:cap} for i in data['active']]
    eq += [{j:F(1),n:F(v)} for j,v in data.get('free',[])]
    z=eliminate(eq,n)
    assert all(v>0 for v in z.values())
    assert all(sum(z[j]*v for j,v in r.items())==1 for r in P)
    load=max(sum(z[j]*v for j,v in r.items()) for r in Q)
    assert load<=cap
    mass=sum(c[3]*z[j]/M for j,c in enumerate(support) if c[0]==9)
    assert sum(c[0]*c[3]*z[j]/M for j,c in enumerate(support))==1
    if 'upper_bound' in data:assert mass<F(data['upper_bound'])
    return {'M':M,'segments':n,'cap':str(cap),'load':str(load),'mass':str(mass),'mass_float':float(mass),'minimum_weight':float(min(z.values())),'cap_is_strict':cap<1}

if __name__=="__main__":
    import sys
    if hasattr(sys,"set_int_max_str_digits"):sys.set_int_max_str_digits(0)
    for path in sys.argv[1:]:
        data=json.load(open(path));out=replay(data)
        out["mass_numerator_digits"]=len(out["mass"].split("/")[0]);out.pop("mass")
        out["certified_upper_bound"]=data.get("upper_bound")
        print(json.dumps(out))
