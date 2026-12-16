#!/usr/bin/env python3
"""Exact standard-library replay of the four-to-nine-hit anchor.
The LP that found the support is NOT part of the proof. Only this integer/rational
calculation is used. Usage: python verify240.py m240.pkl.cert.json
"""
from fractions import Fraction as F
from collections import defaultdict
from itertools import pairwise
from bisect import bisect_left,bisect_right
from math import gcd,lcm
import json,sys

def clip(poly,A,B,C):
    out=[]
    for p,q in zip(poly,poly[1:]+poly[:1]):
        fp=A*p[0]+B*p[1]-C; fq=A*q[0]+B*q[1]-C
        if fp<=0: out.append(p)
        if (fp<0<fq) or (fq<0<fp):
            v=fp/(fp-fq); out.append((p[0]+v*(q[0]-p[0]),p[1]+v*(q[1]-p[1])))
    return out

def polygon(M,k,a,b):
    assert 4<=k<=9 and 0<=b<=a and 0<=a<M
    p=[(F(a),F(b)),(F(a+1),F(b)),(F(a+1),F(b+1)),(F(a),F(b+1))]
    for A,B,C in [(-1,1,0),(k-1,1,M),(-k,-1,-M)]: p=clip(p,A,B,C)
    assert len(p)>=3 and sum(x*y2-y*x2 for (x,y),(x2,y2) in zip(p,p[1:]+p[:1]))>0
    return p

def segments(p,j=None):
    v=p if j is None else [(u+j*t,t) for t,u in p]
    xs=sorted(set(x for x,y in v))
    for l,r in pairwise(xs):
        mid=(l+r)/2; edges=[]
        for (x,y),(X,Y) in zip(v,v[1:]+v[:1]):
            if min(x,X)<mid<max(x,X):
                slope=(Y-y)/(X-x); edges.append((slope,y-slope*x))
        assert len(edges)==2
        edges.sort(key=lambda e:e[0]*mid+e[1])
        yield (l,r,edges[1][0]-edges[0][0],edges[1][1]-edges[0][1])

def constraints(M,support):
    point=[];mod=[]
    for k,a,b in support:
        p=polygon(M,k,a,b);point.append([s for j in range(k) for s in segments(p,j)]);mod.append(list(segments(p)))
    xp=sorted({F(0),F(M)}|{x for a in point for l,r,s,b in a for x in (l,r)})
    assert xp[0]==0 and xp[-1]==M
    kp=sorted([(2*l+r)/3 for l,r in pairwise(xp)]+[(l+2*r)/3 for l,r in pairwise(xp)])
    P=[defaultdict(F) for _ in kp]
    for c,ss in enumerate(point):
        for l,r,s,b in ss:
            for i in range(bisect_right(kp,l),bisect_left(kp,r)):
                P[i][c]+=s*kp[i]+b
    xm=sorted({x for a in mod for l,r,s,b in a for x in (l,r)})
    qm=[(x,side) for i,x in enumerate(xm) for side in (-1,1) if not ((i==0 and side==-1) or (i==len(xm)-1 and side==1))]
    Q=[defaultdict(F) for _ in qm]
    for c,ss in enumerate(mod):
        for l,r,s,b in ss:
            for i in range(bisect_left(qm,(l,1)),bisect_right(qm,(r,-1))):
                x,side=qm[i];v=s*x+b
                if v: Q[i][c]+=v
    return P,Q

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

def verify(cert):
    M=cert['M'];support=[tuple(c) for c in cert['support']];n=len(support)
    assert M==240 and cert['K']==4 and cert['H']==9 and len(set(support))==n==363
    free=cert['free'];den=cert['den'];assert len(free)==49 and den==10**12 and len(set(j for j,a in free))==len(free)
    P,Q=constraints(M,support)
    eqs=[{**r,n:F(1)} for r in P]+[{j:F(1),n:F(v,den)} for j,v in free]
    z=eliminate(eqs,n)
    assert all(v>0 for v in z.values())
    assert all(sum(z[j]*v for j,v in r.items())==1 for r in P)
    assert all(z[j]==F(v,den) for j,v in free)
    U=max(sum(z[j]*v for j,v in r.items()) for r in Q)
    assert U==F(cert['maxload']) and U<F(942754,1000000)
    print('PASS:',n,'positive cells;',len(P),'point equalities;',len(Q),'modulus limits; cap',float(U))
    return z,U
if __name__=='__main__':verify(json.load(open(sys.argv[1])))
