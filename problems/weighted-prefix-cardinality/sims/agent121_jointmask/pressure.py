#!/usr/bin/env python3
"""Finite-dictionary prefix pressure; exact positive-potential certificate.
Adaptation of A22 safe_axis_census22.py automaton/cert and A26 finite dictionary pressure.
"""
from collections import defaultdict
from functools import lru_cache
from fractions import Fraction as Q
from math import lcm
from refine import *

def automaton_dict(W,maxstates=30000):
    p=sorted({''}|{w[:i]for w in W for i in range(1,len(w))});idx={w:i for i,w in enumerate(p)}
    ends=set(W);moves=[]
    for c in 'ab':
        moves.append(tuple((1<<idx[w+c] if w+c in idx else 0)|(1<<idx[''] if w+c in ends else 0)for w in p))
    @lru_cache(None)
    def move(st,c):
        R=0
        for i in bits(st):R|=moves[c][i]
        return R
    start=1<<idx[''];states=[start];ix={start:0};edges=[]
    for st in states:
        seen={};row=[];g=0
        while st and st not in seen:
            seen[st]=g;v=move(st,1)
            if v:
                if v not in ix:
                    if len(states)>=maxstates:return None
                    ix[v]=len(states);states.append(v)
                row.append((g,ix[v]))
            st=move(st,0);g+=1
        T=g if not st else seen[st];P=0 if not st else g-T
        edges.append((T,P,row))
    return edges

def cert(edges,x,Y=10**11,iterations=35):
    a,b=x.numerator,x.denominator
    M=max((g for T,P,r in edges for g,j in r),default=0)
    cyc=lcm(*(b**P-a**P for T,P,r in edges if P),1);den=b**M*cyc
    rr=[]
    for T,P,r in edges:
        row=defaultdict(int)
        for g,j in r:
            v=a**g*b**(M-g)*cyc
            if P and g>=T:v=v*b**P//(b**P-a**P)
            row[j]+=v
        rr.append(tuple(row.items()))
    q=[10**11]*len(rr)
    for _ in range(iterations):
        v=[sum(w*q[j]for j,w in r)for r in rr];mx=max(v)
        if mx==0:return Q(1)
        q=[max(1,t*10**11//mx)for t in v]
    v=[sum(w*q[j]for j,w in r)for r in rr]
    yi=min(qi*den*Y//vi for qi,vi in zip(q,v)if vi)
    assert yi>0 and all(yi*vi<=Y*den*qi for qi,vi in zip(q,v))
    return Q(yi,Y)

def pressure_rows(F,V,k,xs=XS):
    edges=automaton_dict(F+V+['a'*k]);
    if edges is None:return [],None
    fs=[(w.count('a'),w.count('b'))for w in F];ts=[(w.count('a'),w.count('b'))for w in V]
    rows=[]
    for x in xs:
        y=cert(edges,x)
        if y<=1-x:continue
        weights={(a,b):x**a*y**b for a,b in set(ts)};rhs=1-x**k-sum((x**a*y**b for a,b in fs),Q(0))
        rows.append(({i:int(SCALE*weights[t])for i,t in enumerate(ts)},-(-SCALE*rhs//1)))
    return rows,len(edges)

def job3(t):
    i,f,r,k,bf,br,*_=t;prep,status=prepare(i,f,r,k,bf,br)
    if prep is None:return t,True,None,status
    F,V,rows,weights,target=prep
    PR,N=pressure_rows(F,V,k);rows+=PR
    ok,U,sol=row_bound(rows,weights,target)
    if ok:return t,True,U,('pressure',N,len(PR))
    ok,U,R=solve_pair(F,V,rows,weights,target,f,r,bf,br,sol)
    return t,ok,U,('pressure-'+R[0],N,len(PR),*R[1:])

if __name__=='__main__':
    data=json.load(open(sys.argv[1]));n=len(data);start=time.time();open3=[];H=Counter()
    with ProcessPoolExecutor(max_workers=4)as e:
        for j,(t,ok,U,R) in enumerate(e.map(job3,data,chunksize=1),1):
            print(j,t[:6],ok,U,R,'elapsed',round(time.time()-start,1),flush=True)
            H[str(R[0] if isinstance(R,tuple)else R)]+=1
            if not ok:open3.append(t[:6]+[U,R])
    json.dump(open3,open(sys.argv[1]+'.pressure.json','w'));print('OPEN',len(open3),H,flush=True)
