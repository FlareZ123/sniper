#!/usr/bin/env python3
"""Four-colour LP strengthened by scalar projection conditional occupancy."""
from collections import defaultdict
from functools import lru_cache
import sys,time,json
import private2 as P
C=P.C
def projection(M,V,T,wt,mode=1):
    n=6; t=P.weight(wt,T);m=2 if wt==(1,0,0,0) else 1
    if t==0:return
    vals={j:sorted(set(P.weight(wt,w) for w in V[j])) for j in V}
    ds=vals[0]; D={}
    for k in range(n+1):
        keys=[(d,a) for d in ds for a in vals[k] if a>=d and (k>=m or a==d)]
        D[k]=keys;M.group(('proj',wt,k),keys)
    idx=lambda k,d,a:M.idx[(('proj',wt,k),(d,a))]
    for k in range(n+1):
        for a in vals[k]:
            d={idx(k,dd,aa):1 for dd,aa in D[k] if aa==a}
            d.update({M.idx[(('p',k),w)]:-1 for w in V[k] if P.weight(wt,w)==a});M.eq(d,tag='proj a marginal')
        if k:
            for dd in ds:
                d={idx(k,ddd,a):1 for ddd,a in D[k] if ddd==dd};d[idx(0,dd,dd)]=-1;M.eq(d,tag='proj d marginal')
    Q={}; QT={}
    for k in range(m+1,n):
        for j in range(m,k):
            if mode==1 and j!=k-1:continue
            keys=[(d,a,b) for d,a in D[k] for dd,b in D[j] if dd==d and b<=a]
            Q[k,j]=keys;M.group(('projQ',wt,k,j),keys)
            q=lambda d,a,b:M.idx[(('projQ',wt,k,j),(d,a,b))]
            byA=defaultdict(list);byB=defaultdict(list)
            for d,a,b in keys:
                byA[d,a].append((b,q(d,a,b)));byB[d,b].append(q(d,a,b))
            QT[k,j]=byA
            for d,a in D[k]:
                row={i:1 for b,i in byA[d,a]};row[idx(k,d,a)]=-1;M.eq(row,tag='proj joint a')
            for d,b in D[j]:
                row={i:1 for i in byB[d,b]};row[idx(j,d,b)]=-1;M.eq(row,tag='proj joint b')
            for d,a in D[k]:
                for u in range(1,a-d+1):
                    row={i:C(k,m)*C(b-d,u) for b,i in byA[d,a] if C(b-d,u)}
                    row[idx(k,d,a)]=-C(j,m)*C(a-d,u);M.row(row,tag='proj conditional moment')
                for s in range(d+1,a+1):
                    ub=min([C(k,j)]+[C(k-m,j-m)*C(a-d,u)//C(s-d,u) for u in range(1,s-d+1)])
                    if ub==C(k,j):continue
                    row={i:C(k,j) for b,i in byA[d,a] if b>=s};row[idx(k,d,a)]=-ub;M.row(row,tag='proj rounded tail')
    for d in ds:
        for s in range(m,n+1):
            for u in range(1,t-d+1):
                row={idx(j,dd,b):-(-1)**(s-j)*C(s,j)*C(b-d,u) for j in range(s+1) for dd,b in D[j] if dd==d and C(b-d,u)}
                M.row(row,tag='d-conditional full union')
    if mode>=2:
        for k in range(m+1,n):
            for d,a in D[k]:
                for s in range(m,k+1):
                    for u in range(1,a-d+1):
                        row=defaultdict(int)
                        for j in range(s+1):
                            coeff=-(-1)**(s-j)*C(s,j)
                            if j==k:row[idx(k,d,a)]+=coeff*C(a-d,u)
                            elif j>=m:
                                for b,i in QT[k,j][d,a]:row[i]+=coeff*C(b-d,u)
                        M.row(row,tag='d-conditional local union')
    mm=C(n,m);keys=[];by=defaultdict(list)
    for d in ds:
        cap=max(vals[m])-d
        if cap<0:continue
        for part in P.parts(t-d,mm,cap):
            key=(d,part);keys.append(key);by[d].append(part)
    M.group(('projocc',wt),keys)
    oi=lambda d,part:M.idx[(('projocc',wt),(d,part))]
    for d in ds:
        row={oi(d,part):1 for part in by[d]};row[idx(0,d,d)]=-1;M.eq(row,tag='proj occ d')
        for dd,a in D[m]:
            if dd!=d:continue
            c=a-d
            row={oi(d,part):(mm-len(part) if c==0 else part.count(c)) for part in by[d]};row[idx(m,d,a)]=-mm;M.eq(row,tag='proj occ hist')
WEIGHTS=((1,0,0,0),(1,1,1,1),(1,1,0,0),(1,0,1,0),(0,1,1,1),(0,1,0,0),(0,0,1,0),(0,0,0,1))
def build(T,mode=1,limit=8):
    M,V=P.build(18,T)
    for wt in WEIGHTS[:limit]:projection(M,V,T,wt,mode)
    return M,V
