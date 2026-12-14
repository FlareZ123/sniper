#!/usr/bin/env python3
"""Agent82 exact segment-supported continuum primal: uniform positive-slope segments plus reflection."""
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



def candidates(M,slopes=(1,)):
    ans=[]
    for k in range(4,10):
        for a in range(M//(k+1),(M+k-2)//(k-1)):
            for s in slopes:
                low=max(0,M-k*a)
                high=min(a,a+1-s,M-(k-1)*a-(k-1+s))
                for b in range(low,high+1):ans.append((k,a,b,s))
    return ans
def rows(M,support):
    P=[defaultdict(F) for _ in range(M//2)]
    Q=[defaultdict(F) for _ in range(M//3+1)]
    for v,(k,a,b,s) in enumerate(support):
        assert all(type(x) is int for x in (k,a,b,s)) and 4<=k<=9 and s>0 and b>=0 and b<=a and b+s<=a+1 and b+k*a>=M and b+s+(k-1)*(a+1)<=M
        Q[a][v]=F(1)
        for j in range(k):
            l=b+j*a;r=l+s+j
            for x in range(l,r):
                P[min(x,M-1-x)][v]+=F(1,2*(s+j))
    return P,Q
def mat(rows,n):
    import numpy as np
    from scipy.sparse import coo_array
    ii=[];jj=[];dd=[]
    for i,r in enumerate(rows):
        for j,v in r.items():
            if v:ii.append(i);jj.append(j);dd.append(float(v))
    return coo_array((dd,(ii,jj)),shape=(len(rows),n)).tocsr()
def replay(data):
    M=data['M'];cap=F(data['cap']);support=[tuple(c) for c in data['support']]
    assert type(M) is int and M>0 and M%2==0 and 0<cap<1 and len(set(support))==len(support)
    P,Q=rows(M,support);n=len(support)
    eq=[{**r,n:F(1)} for r in P]+[{**Q[i],n:cap} for i in data['active']]
    eq += [{j:F(1),n:F(v)} for j,v in data.get('free',[])]
    z=eliminate(eq,n)
    assert all(v>0 for v in z.values())
    assert all(sum(z[j]*v for j,v in r.items())==1 for r in P)
    load=max(sum(z[j]*v for j,v in r.items()) for r in Q)
    assert load<=cap
    mass=sum(z[j]/M for j,c in enumerate(support) if c[0]==9)
    assert sum(c[0]*z[j]/M for j,c in enumerate(support))==1
    if 'upper_bound' in data:assert mass<F(data['upper_bound'])
    return {'M':M,'segments':n,'cap':str(cap),'load':str(load),'mass':str(mass),'mass_float':float(mass)}
def discover(M,cap,slopes=(1,)):
    import numpy as np
    from scipy.optimize import linprog
    support=candidates(M,slopes)
    for it in range(6):
        P,Q=rows(M,support);n=len(support)
        c=np.array([1/M if v[0]==9 else 0 for v in support])
        r=linprog(c,A_eq=mat(P,n),b_eq=np.ones(len(P)),A_ub=mat(Q,n),b_ub=np.full(len(Q),float(cap)),bounds=(0,None),method='highs',options={'dual_feasibility_tolerance':1e-8,'primal_feasibility_tolerance':1e-8})
        assert r.success,r.message
        keep=[j for j,v in enumerate(r.x) if v>1e-9]
        if len(keep)==n:break
        support=[support[j] for j in keep]
    else:raise AssertionError('support reduction')
    active=[i for i,row in enumerate(Q) if abs(sum(r.x[j]*float(v) for j,v in row.items())-float(cap))<1e-7]
    data={'M':M,'cap':str(cap),'support':support,'active':active,'free':[]}
    try:out=replay(data)
    except AssertionError as e:
        if e.args and isinstance(e.args[0],tuple) and e.args[0][0]=='nonunique system':
            data['free']=[(j,str(F(round(r.x[j]*10**12),10**12))) for j in sorted(e.args[0][1])]
            out=replay(data)
        else:raise
    return data,out
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--M',type=int,default=360);p.add_argument('--cap',default='99999/100000');p.add_argument('--slopes',default='1');p.add_argument('--replay')
    a=p.parse_args()
    if a.replay:print(json.dumps(replay(json.load(open(a.replay))),indent=2))
    else:
        d,r=discover(a.M,F(a.cap),tuple(map(int,a.slopes.split(','))))
        print(json.dumps({'certificate':d,'receipt':r},indent=2))
